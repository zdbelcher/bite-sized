# Moves board tasks that missed their start date into the Behind Schedule column.
#
# Rules (Status field of project 1, owner zdbelcher):
# - Todo with a Start date before today        -> Behind Schedule
# - Behind Schedule with a Start date of today or later, or no Start date -> Todo
# In Progress and Done are never touched.
#
# Runs daily from .github/workflows/behind-schedule.yml. Needs gh logged in, or GH_TOKEN set
# to a token with the project scope. Use -DryRun to only print what would change.
# Works in Windows PowerShell 5.1 and PowerShell 7.

param(
    [switch]$DryRun,
    [string]$Owner = 'zdbelcher',
    [int]$Number = 1,
    [string]$Today = (Get-Date).ToString('yyyy-MM-dd')
)

$ErrorActionPreference = 'Stop'

function Invoke-Gh {
    $out = & gh @args
    if ($LASTEXITCODE -ne 0) { throw "gh $($args -join ' ') failed with exit code $LASTEXITCODE" }
    return $out
}

$projectId = (Invoke-Gh project view $Number --owner $Owner --format json | ConvertFrom-Json).id
$fields = (Invoke-Gh project field-list $Number --owner $Owner --format json --limit 100 | ConvertFrom-Json).fields
$status = $fields | Where-Object { $_.name -eq 'Status' }
$todoId = ($status.options | Where-Object { $_.name -eq 'Todo' }).id
$behindId = ($status.options | Where-Object { $_.name -eq 'Behind Schedule' }).id
if (-not $todoId -or -not $behindId) { throw 'The Status field needs both a Todo and a Behind Schedule option.' }

$items = (Invoke-Gh project item-list $Number --owner $Owner --format json --limit 1000 | ConvertFrom-Json).items

$moved = 0
foreach ($item in $items) {
    $start = $item.'start date'
    $target = $null
    if ($item.status -eq 'Todo' -and $start -and $start -lt $Today) {
        $target = 'Behind Schedule'; $optionId = $behindId
    } elseif ($item.status -eq 'Behind Schedule' -and (-not $start -or $start -ge $Today)) {
        $target = 'Todo'; $optionId = $todoId
    }
    if (-not $target) { continue }

    Write-Output "$($item.status) -> $target : $($item.title) (start $start)"
    if (-not $DryRun) {
        Invoke-Gh project item-edit --project-id $projectId --id $item.id --field-id $status.id --single-select-option-id $optionId | Out-Null
    }
    $moved++
}

$verb = if ($DryRun) { 'would move' } else { 'moved' }
Write-Output "Checked $($items.Count) items on $Today; $verb $moved."
