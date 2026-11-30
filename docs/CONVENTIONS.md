# Bite Sized – Project Conventions

## Technical targets

| Decision | Choice |
|---|---|
| Game type | 3D |
| Engine | Godot 4.7 |
| Platform | Windows PC, plus Steam Deck |
| Storefront | Steam (aiming for Steam Deck Verified) |
| Steam integration | GodotSteam (planned) |
| Renderer | Forward+ (Direct3D 12 on Windows) |
| Physics | Jolt Physics |
| Art style | Hi-res / smooth |
| Base resolution | 1920×1080, `canvas_items` stretch, `expand` aspect (also fits the Deck's 1280×800, 16:10) |
| Window | Exported builds start fullscreen at native resolution. Runs from the editor use a 1280×720 window (`.editor_runtime` overrides in `project.godot`). |
| Target frame rate | 60 FPS (16.6 ms per frame) on minimum-spec hardware |

## Minimum spec: Steam Deck

The Steam Deck is the weakest hardware Bite Sized must run well on.

| Part | Steam Deck |
|---|---|
| CPU | AMD Zen 2, 4 cores / 8 threads, 2.4–3.5 GHz |
| GPU | AMD RDNA 2, 8 compute units, 1.0–1.6 GHz (about 1.6 TFLOPS) |
| Memory | 16 GB LPDDR5, **shared between CPU and GPU** |
| Screen | 1280×800 (16:10), 7–7.4 inch |
| OS | SteamOS (Linux). Windows builds run through Proton. |
| Input | Built-in gamepad controls and touchscreen. No keyboard by default. |

What this means for development:
- **Profile at 1280×800.** Performance on a desktop at 1080p doesn't predict Deck performance.
- **RAM and VRAM come from the same 16 GB**, so budget them together.
- **Every action must work on a gamepad**, and UI text must be readable on a 7-inch screen.
- **Linux build:** Godot can export a native Linux build, which avoids running the Windows build through Proton. Decide this when setting up exports.

## Steam Deck Verified

Bite Sized aims for **Steam Deck Verified**. Valve tests four areas:

| Area | What it requires | Rule for this project |
|---|---|---|
| Input | Everything playable with the Deck's controls; no mouse, keyboard or touchscreen needed | Every action gets a gamepad binding in the Input Map. Menus are fully navigable with a gamepad (set focus neighbours). |
| Input prompts | On-screen button prompts match the controller, not the keyboard | When a gamepad is in use, show gamepad button icons. Switch back to keyboard icons on keyboard input. |
| Text entry | Text entry brings up an on-screen keyboard | Avoid text entry where possible. If needed (e.g. save names), open Steam's on-screen keyboard through GodotSteam. |
| Display | Runs at 1280×800 or 1280×720 by default, with readable text | **Smallest UI text: 18 px at the 1920×1080 base resolution.** That scales to 12 px on the Deck, Valve's recommended size. Never below 14 px (9 px on the Deck, Valve's hard minimum). |
| Seamlessness | No launcher, or one that works with a gamepad; no warnings about unsupported hardware | Boot straight into the game. Launch fullscreen at the screen's native resolution by default. |
| System support | Runs on SteamOS (Proton or a native Linux build); no unsupported anti-cheat or middleware | Test every milestone build on a Deck or with Proton. |

Valve can change these criteria, so check the current Steamworks "Steam Deck compatibility review" docs before submitting.

**Steam store "Minimum" requirements (Windows PC roughly equal to a Deck, check before publishing):** Windows 10 64-bit, 4-core / 8-thread CPU (Ryzen 3 3100 or Core i3-10100), 8 GB RAM, GTX 1050 Ti / RX 570 (4 GB VRAM).

**Proposed performance budget (not confirmed yet):** under 16.6 ms frame time at 1280×800 on Steam Deck, under 6 GB combined RAM + VRAM, level loads under 10 seconds.

## Folder structure

```
assets/        Raw imported content
  models/      .glb / .gltf meshes
  textures/    Image files
  materials/   .tres materials
  shaders/     .gdshader files
  audio/music/ Streamed OGG music
  audio/sfx/   Short WAV sound effects
  fonts/
scenes/        .tscn scenes
  levels/      Playable levels / maps
  characters/  Player, enemies, NPCs
  props/       Reusable world objects
  ui/          Menus, HUD
scripts/       Shared .gd scripts
  autoload/    Global singletons (GameManager, etc.)
  components/  Reusable behaviour scripts
resources/     Custom data resources (.tres) such as stats and ability definitions
docs/          Project documentation
addons/        Third-party plugins (created when a plugin is installed)
```

A scene's own script sits next to it (`scenes/characters/player.tscn` + `player.gd`). `scripts/` is only for code shared between many scenes.

## Naming

| Thing | Style | Example |
|---|---|---|
| Files and folders | `snake_case` | `player_controller.gd`, `level_01.tscn` |
| Node names | `PascalCase` | `Player`, `HealthBar` |
| Classes (`class_name`) | `PascalCase` | `class_name Player` |
| Functions and variables | `snake_case` | `func take_damage(amount: int)` |
| Constants and enum values | `CONSTANT_CASE` | `const MAX_SPEED := 10.0` |
| Signals | past-tense `snake_case` | `signal health_changed` |
| Input actions | `snake_case` verbs | `move_forward`, `jump` |

## Code

- Use static typing everywhere (`var speed: float = 5.0`, `func foo() -> void`). Typed GDScript runs faster and catches errors earlier.
- Never hard-code keys. Read input through Input Map actions.
- Keep autoloads small and focused.
- Write saves and settings only under `user://` so Steam Cloud can sync them. Never write into the install folder.
- Keep player-facing text out of scripts (use translation keys) so the game can be localized for Steam regions later.
