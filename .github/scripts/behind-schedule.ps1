# Moves board tasks that missed their start date into the Behind Schedule column.
#
# Rules (Status field of project 1, owner zdbelcher):
# - Todo with a Start date before today        -> Behind Schedule
# - Behind Schedule with a Start date of today or later, or no Start date -> Todo
# In Progress and Done are never touched.
#
# Runs daily from .github/workflows/behind-schedule.yml. Needs gh logged in, or GH_TOKEN set
# to a classic token with only the project scope. It calls the GraphQL API through
# gh api, because the gh project commands also demand read:org and read:discussion.
# Use -DryRun to only print what would change. Works in Windows PowerShell 5.1 and PowerShell 7.

param(
    [switch]$DryRun,
    [string]$Owner = 'zdbelcher',
    [int]$Number = 1,
    [string]$Today = (Get-Date).ToString('yyyy-MM-dd')
)

$ErrorActionPreference = 'Stop'

# Queries avoid double quotes: Windows PowerShell 5.1 mangles them when passing arguments to gh.
$itemsQuery = @'
query($login: String!, $number: Int!, $statusField: String!, $startField: String!, $cursor: String) {
  user(login: $login) {
    projectV2(number: $number) {
      id
      field(name: $statusField) { ... on ProjectV2SingleSelectField { id options { id name } } }
      items(first: 100, after: $cursor) {
        pageInfo { hasNextPage endCursor }
        nodes {
          id
          content { ... on DraftIssue { title } ... on Issue { title } ... on PullRequest { title } }
          status: fieldValueByName(name: $statusField) { ... on ProjectV2ItemFieldSingleSelectValue { name } }
          start: fieldValueByName(name: $startField) { ... on ProjectV2ItemFieldDateValue { date } }
        }
      }
    }
  }
}
'@

$moveMutation = @'
mutation($project: ID!, $item: ID!, $field: ID!, $option: String!) {
  updateProjectV2ItemFieldValue(input: { projectId: $project, itemId: $item, fieldId: $field, value: { singleSelectOptionId: $option } }) {
    projectV2Item { id }
  }
}
'@

function Invoke-GraphQL([string]$Query, [string[]]$Variables) {
    $ghArgs = @('api', 'graphql', '-f', "query=$Query")
    foreach ($v in $Variables) { $ghArgs += $v }
    $out = & gh @ghArgs
    if ($LASTEXITCODE -ne 0) { throw "gh api graphql failed with exit code $LASTEXITCODE" }
    return ($out -join "`n") | ConvertFrom-Json
}

$items = @()
$cursor = $null
do {
    $vars = @('-f', "login=$Owner", '-F', "number=$Number", '-f', 'statusField=Status', '-f', 'startField=Start date')
    if ($cursor) { $vars += @('-f', "cursor=$cursor") }
    $project = (Invoke-GraphQL $itemsQuery $vars).data.user.projectV2
    $items += $project.items.nodes
    $cursor = $project.items.pageInfo.endCursor
} while ($project.items.pageInfo.hasNextPage)

$statusField = $project.field
$todoId = ($statusField.options | Where-Object { $_.name -eq 'Todo' }).id
$behindId = ($statusField.options | Where-Object { $_.name -eq 'Behind Schedule' }).id
if (-not $todoId -or -not $behindId) { throw 'The Status field needs both a Todo and a Behind Schedule option.' }

$moved = 0
foreach ($item in $items) {
    $status = $item.status.name
    $start = $item.start.date
    $target = $null
    if ($status -eq 'Todo' -and $start -and $start -lt $Today) {
        $target = 'Behind Schedule'; $optionId = $behindId
    } elseif ($status -eq 'Behind Schedule' -and (-not $start -or $start -ge $Today)) {
        $target = 'Todo'; $optionId = $todoId
    }
    if (-not $target) { continue }

    Write-Output "$status -> $target : $($item.content.title) (start $start)"
    if (-not $DryRun) {
        $null = Invoke-GraphQL $moveMutation @('-f', "project=$($project.id)", '-f', "item=$($item.id)", '-f', "field=$($statusField.id)", '-f', "option=$optionId")
    }
    $moved++
}

$verb = if ($DryRun) { 'would move' } else { 'moved' }
Write-Output "Checked $($items.Count) items on $Today; $verb $moved."
