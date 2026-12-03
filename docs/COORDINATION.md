# Coordination

This file is kept by the Coordinator session. It records which session owns what, open items and handoffs. It is updated at each daily review (noon). Other sessions should read it, and should message the Coordinator rather than edit it.

**Last review:** 3 December 2026

## Sessions

| Session | Area | Status |
|---|---|---|
| Project coordinator | Reviews the other sessions, fills gaps, keeps this file | Active |
| Main Loop | GDD, conventions, project settings (Input Map, layer names, renderer), movement prototype (`4ee0675`), project board | Idle. Made Vulkan the Windows renderer (`f036876`). |
| Steamdeck Loop | Steam Deck testing over SSH and the Devkit Client | Idle. Found the D3D12-under-Proton crash; Vulkan works. Owns the re-test. |
| Placeholder Loop | Placeholder art and the `placeholder-art` issues | Idle. Art and issues #1–#11 done (`1e0af5f`). |
| Steam Business Loop | Linking Steamworks: steamcmd uploads, Web API, partner site | Waiting on the user to choose where to start. |
| GitHub App Tracker Project | Task Strip desktop app (`D:\Game Dev\task-strip`, not in git) | Built. Waiting on the user to try its controls. Session archived on 3 Dec, so the daily review skips it. |

## Open items

| Item | Owner | Notes |
|---|---|---|
| Playtest and tune the movement prototype | User, then Main Loop | Board: "Prototype first-person movement" (In Progress). Test by hand on mouse/keyboard and gamepad. Main Loop then writes the tuned values into GDD 5.1, and it gets tested on the Deck. |
| Re-export with Vulkan and re-test on the Deck | User, then Steamdeck Loop | Board: "Steam Deck: Test milestone builds". Steamdeck Loop checks that the upload resets the Deck's launch arguments (`--verbose`, `--rendering-driver vulkan`), and removes its `bitesized-argv.json.bak` backup on the Deck. |
| Release check of the Windows export | User, then Main Loop | Board: "Create Windows export preset and test a build" (In Progress). Confirm the release build launches fullscreen at native resolution with no console window. Do it with the Vulkan re-export. |
| Choose the first Steamworks link | User, then Steam Business Loop | If steamcmd: use the board item "Steam: Set up SteamPipe build uploads". |
| Steamworks account plan | User, Steam Business Loop | Sign up as an individual on 15 Dec 2026. Move the account to Cinder Moth LLC by 31 Jan 2027, before the store page goes live on 15 Jun 2027. `RELEASE_PLAN.md` only says "Dec 2026" and doesn't mention the move. The board has "Steam: Move the Steamworks account to Cinder Moth"; it depends on the LLC, EIN and bank account items. |
| Create a build-only Steam account for steamcmd | User | Valve recommends a separate account with upload permission only. The SteamPipe item depends on it. Board: "Steam: Create a build-only Steam account for steamcmd". |
| Replace test app ID 480 | Steam Business Loop | `SteamManager.APP_ID` is still Valve's test ID 480. Swap it once the real App ID exists. Board: "Steam: Replace test app ID 480 with the real App ID". |
| Build the HUD and hook up the placeholder art | Unassigned | See the HUD notes below. |
| Native Linux export for the Deck | Unassigned (Main Loop or user) | The long-term fix that skips Proton. Needs the Godot 4.7 Linux export templates. The GDD currently says no native Linux build, so this is a decision for the user. Board: "Steam Deck: Decide on a native Linux export". |
| Steam store art (capsules, library images) | Steam Business Loop | Not covered by placeholder art. Board: "Steam: Create store page art". |
| Regenerate the GDD PDF | Main Loop | `docs/GAME_DESIGN_DOCUMENT.pdf` is still v2.2; the GDD is v2.3. When the user asks. |
| Studio web domain and handle in board notes | User | Main Loop offered to add cindermoth.com and the CinderMoth handle to the board notes; no answer yet. |
| Task Strip: test ✓, drag, resize, click the title, hidden × | User | ✓ really sets the shown task to Done on the board. Test it on a throwaway item. |
| Add the `PROJECT_TOKEN` repo secret | User | The Behind Schedule workflow fails until it exists: a classic personal access token with the `project` scope only. Still missing at the 3 Dec daily review, and the workflow hasn't run yet. Main Loop is waiting to trigger a test run. |
| Partner account start date doesn't match the plan | User, then Main Loop | The board item "Steam: Create Steamworks partner account and pay the app fee" starts 3 Dec 2026, but the plan is to sign up on 15 Dec. The Behind Schedule check will flag it tomorrow unless it's re-dated or moved to In Progress. "Studio: Check that the Cinder Moth name is free" also starts 3 Dec. Both still unchanged at the 3 Dec daily review. |

## Notes for whoever picks up the HUD

- None of the placeholder art is in a scene yet. The crosshair is still a debug ColorRect: `DebugHud/Crosshair` in `scenes/characters/player.tscn`.
- The chase indicator SVG points up, so code must rotate it. The candle (#8) probably needs splitting into parts to burn down.
- Change designs in `assets/placeholder/generate_placeholder_art.gd` and rerun it; don't edit the SVGs by hand, or the next run overwrites them.

## Shared files and resources

- `project.godot`, `export_presets.cfg`, `docs/CONVENTIONS.md`, `docs/GAME_DESIGN_DOCUMENT.md` and the project board are edited by more than one session. Check `git status` before changing them.
- `export_presets.cfg` must keep its icon, `product_name` "Bite Sized", `company_name` "Cinder Moth" and `file_description`. Check after the Godot editor has been open.
- The Task Strip reads board fields by name: Status options "In Progress" and "Done", and Priority High/Medium/Low. Don't rename them without updating `task-strip/src-tauri/src/lib.rs`.
- **Board schedule (added 3 Dec by Main Loop, `e89fc5d`):** every open task has a Start date and a Target date, taken from `RELEASE_PLAN.md`. The workflow `.github/workflows/behind-schedule.yml` runs daily at 11:00 UTC. It moves Todo tasks whose Start date has passed to the new Status "Behind Schedule", and moves them back to Todo when they're re-dated. It never touches In Progress or Done. **When you start a board task, set it to In Progress**; when you add a board item, give it both dates.
- All sessions share one GitHub API budget. The Task Strip uses about 360 of the 5,000 GraphQL points an hour.
- Toolchains: Rust in `D:\DevTools\cargo` and `D:\DevTools\rustup`, MSVC Build Tools in `D:\DevTools\VSBuildTools`. `RUSTUP_HOME`, `CARGO_HOME` and the user PATH point there.

## Review log

- **3 Dec 2026:** First review. Committed the Vulkan and GDD v2.3 changes and pushed `main`. Added issues #1–#11 and a "Build the HUD" item to the board. Added `CLAUDE.md` and this file. Every session confirmed and reported missing items, which are now added above.
- **3 Dec 2026 (later):** Added three board items (build-only Steam account, replace app ID 480, native Linux decision). Recorded Main Loop's board dates and Behind Schedule workflow.
- **3 Dec 2026 (daily review):** No new work since the last review. Repo is clean and matches `origin/main`. No new sessions or issues. `PROJECT_TOKEN` is still missing and the two 3 Dec board dates are still unchanged.
