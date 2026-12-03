# Bite Sized: notes for Claude sessions

Bite Sized is a first-person co-op game made in Godot 4.7 by Cinder Moth. The design lives in [docs/GAME_DESIGN_DOCUMENT.md](docs/GAME_DESIGN_DOCUMENT.md), the project rules in [docs/CONVENTIONS.md](docs/CONVENTIONS.md) and the schedule in [docs/RELEASE_PLAN.md](docs/RELEASE_PLAN.md). Tasks are tracked on the GitHub project board "Bite Sized" (owner `zdbelcher`, project 1).

## Several sessions work on this project at once

Each session has its own area (Main Loop, Steamdeck Loop, Placeholder Loop, Steam Business Loop, GitHub App Tracker Project and so on). A **Coordinator** session reviews all of them every day at noon. It looks for work that fell between sessions or that two sessions are both doing, and records the result in [docs/COORDINATION.md](docs/COORDINATION.md).

What this means for every session:

- **Read [docs/COORDINATION.md](docs/COORDINATION.md) before you start new work.** It lists who owns what, open items and anything handed to your session.
- **Check before editing shared files.** These are `project.godot`, `export_presets.cfg`, `docs/CONVENTIONS.md`, `docs/GAME_DESIGN_DOCUMENT.md` and the project board. Look at `git status` and `git diff` first, and don't overwrite another session's uncommitted changes. The Godot editor can also save over `project.godot` and `export_presets.cfg`, so check those after the editor has been open.
- **End each piece of work with a clear summary:** what changed, what is committed or not, and what is left undone or untested. The Coordinator reads these summaries.
- **Tell the Coordinator about cross-session work.** If you finish something another session depends on, or find work outside your area, message the session titled "Project coordinator" (id `local_82ec62f7-27e8-4bb7-aa5b-795828636d74`) rather than doing the other session's work yourself.
- **Don't commit or push unless the user asks.** The Coordinator may commit finished, reviewed work when the user approves it.
