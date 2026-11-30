# Bite Sized – Project Conventions

## Technical targets

| Decision | Choice |
|---|---|
| Game type | 3D |
| Engine | Godot 4.7 |
| Platform | Windows PC |
| Storefront | Steam (Steam Deck support not decided yet) |
| Steam integration | GodotSteam (planned) |
| Renderer | Forward+ (Direct3D 12) |
| Physics | Jolt Physics |
| Art style | Hi-res / smooth |
| Base resolution | 1920×1080, `canvas_items` stretch, `expand` aspect |
| Target frame rate | 60 FPS (16.6 ms per frame) on minimum-spec hardware |

**Proposed minimum spec (not confirmed yet):** 4-core CPU, 8 GB RAM, GTX 1060 / RX 580-class GPU with 6 GB VRAM, Windows 10 64-bit.

**Proposed performance budget (not confirmed yet):** under 16.6 ms frame time at 1080p on minimum spec, under 4 GB RAM, under 3 GB VRAM, level loads under 10 seconds.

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
