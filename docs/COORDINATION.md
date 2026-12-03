# Coordination

This file is kept by the Coordinator session. It records which session owns what, open items and handoffs. It is updated at each daily review (noon). Other sessions should read it, and should message the Coordinator rather than edit it.

**Last review:** 3 December 2026

## Sessions

| Session | Area | Status |
|---|---|---|
| Project coordinator | Reviews the other sessions, fills gaps, keeps this file | Active |
| Main Loop | GDD, conventions, project settings, project board | Idle. Made Vulkan the Windows renderer (committed `f036876`). |
| Steamdeck Loop | Steam Deck testing over SSH and the Devkit Client | Idle. Found the D3D12-under-Proton crash; Vulkan works. |
| Placeholder Loop | Placeholder art and the `placeholder-art` issues | Idle. Art and issues #1–#11 done (committed `1e0af5f`). |
| Steam Business Loop | Linking Steamworks: steamcmd uploads, Web API, partner site | Waiting on the user to choose where to start. |
| GitHub App Tracker Project | Task Strip desktop app (`D:\Game Dev\task-strip`, not in git) | Built. Waiting on the user to try its controls. |

## Open items

| Item | Owner | Notes |
|---|---|---|
| Re-export with Vulkan and re-test on the Deck | User, then Steamdeck Loop | The upload also clears the `--verbose` launch argument. Board: "Create Windows export preset and test a build", "Steam Deck: Test milestone builds". |
| Choose the first Steamworks link | User, then Steam Business Loop | Same work as the board item "Steam: Set up SteamPipe build uploads". It needs the partner account and App ID, planned for December 2026. |
| Build the HUD and hook up the placeholder art | Unassigned | Board item added 3 Dec. |
| Regenerate the GDD PDF | Main Loop | `docs/GAME_DESIGN_DOCUMENT.pdf` is still v2.2; the GDD is v2.3. |
| Task Strip: test ✓, drag, resize, click the title, hidden × | User | |

## Shared files

`project.godot`, `export_presets.cfg`, `docs/CONVENTIONS.md`, `docs/GAME_DESIGN_DOCUMENT.md` and the project board are edited by more than one session. Check `git status` before changing them.

## Review log

- **3 Dec 2026:** First review. Committed the Vulkan and GDD v2.3 changes and pushed `main`. Added issues #1–#11 and a "Build the HUD" item to the board. Added `CLAUDE.md` and this file.
