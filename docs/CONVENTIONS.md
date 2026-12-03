# Bite Sized – Project Conventions

## Technical targets

| Decision | Choice |
|---|---|
| Game type | 3D |
| Engine | Godot 4.7 |
| Platform | Windows PC, plus Steam Deck |
| Storefront | Steam (aiming for Steam Deck Verified) |
| Steam integration | GodotSteam 4.24 GDExtension (Steamworks SDK 1.65) in `addons/godotsteam`, started by the `SteamManager` autoload. Launch features: achievements, Steam Cloud saves, Steam Input, Rich Presence. See [Steam integration](#steam-integration). |
| Test hardware | Own Steam Deck: every milestone build is tested on it |
| Renderer | Forward+ (Vulkan on Windows; Direct3D 12 crashes under Proton on the Steam Deck) |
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
- **Linux build:** ✅ decided 30 Nov 2026: no native Linux build. The Steam Deck runs the Windows build through Proton. First Deck test (2 Dec 2026): Direct3D 12 crashed under Proton while compiling a built-in shader (SdfgiIntegrateShaderRD), and Vulkan ran, so Windows builds use the Vulkan driver.

## Steam Deck Verified

Bite Sized aims for **Steam Deck Verified**. Valve tests four areas:

| Area | What it requires | Rule for this project |
|---|---|---|
| Input | Everything playable with the Deck's controls; no mouse, keyboard or touchscreen needed | Every action gets a gamepad binding in the Input Map. Menus are fully navigable with a gamepad (set focus neighbours). |
| Input prompts | On-screen button prompts match the controller, not the keyboard | When a gamepad is in use, show gamepad button icons. Switch back to keyboard icons on keyboard input. |
| Text entry | Text entry brings up an on-screen keyboard | Avoid text entry where possible. If needed (e.g. save names), open Steam's on-screen keyboard through GodotSteam. |
| Display | Runs at 1280×800 or 1280×720 by default, with readable text | **Smallest UI text: 18 px at the 1920×1080 base resolution.** That scales to 12 px on the Deck, Valve's recommended size. Never below 14 px (9 px on the Deck, Valve's hard minimum). |
| Seamlessness | No launcher, or one that works with a gamepad; no warnings about unsupported hardware | Boot straight into the game. Launch fullscreen at the screen's native resolution by default. |
| System support | Runs on SteamOS through Proton (no native Linux build); no unsupported anti-cheat or middleware | Test every milestone build on a Deck or with Proton. |

Valve can change these criteria, so check the current Steamworks "Steam Deck compatibility review" docs before submitting.

**Steam store "Minimum" requirements (Windows PC roughly equal to a Deck, check before publishing):** Windows 10 64-bit, 4-core / 8-thread CPU (Ryzen 3 3100 or Core i3-10100), 8 GB RAM, GTX 1050 Ti / RX 570 (4 GB VRAM).

## Performance budget

Every target is measured **on a Steam Deck at 1280×800, default settings**. A PC at the store's minimum spec must hit the same targets at 1920×1080.

### Top-level targets

| Target | Budget |
|---|---|
| Frame rate | **60 FPS**: 16.6 ms per frame, average |
| Worst frame | Under 33 ms. No hitch longer than two frames during normal play. |
| RAM | Under 4 GB |
| VRAM | Under 3 GB |
| Loading | Under 10 s from launch to main menu, and between levels |
| Install size | Under 10 GB |

### Frame time split (16.6 ms)

The CPU and GPU work in parallel, so each gets its own 16.6 ms. Plan each to about 13 ms, keeping roughly 20% spare for spikes, background work and the OS.

| CPU work | Budget | Overlay line |
|---|---|---|
| Game scripts (`_process`) | 4 ms | Profiler only |
| Physics (Jolt, 60 ticks/s) | 3 ms | Physics |
| Rendering setup (culling, draw call submission) | 4 ms | Profiler only |
| Audio, navigation, other | 2 ms | Profiler only |
| **Spare** | **3.6 ms** | |

| GPU work (1280×800) | Budget |
|---|---|
| Whole frame (geometry, lighting, shadows, post-processing, UI) | 13 ms |
| **Spare** | **3.6 ms** |

### Per-frame rendering limits (Steam Deck, 1280×800)

| Metric | Limit | Overlay line |
|---|---|---|
| Draw calls | 1,500 | Draw calls |
| Visible primitives (triangles) | 1,000,000 | Primitives |
| Shadow-casting lights in view | 1 directional + up to 4 omni/spot | – |
| Active nodes in scene | 10,000 | Nodes |

These are starting estimates for Forward+ on the Deck's GPU. Adjust them once the baseline test scene has been profiled on a real Deck.

### Rendering defaults needed to hit 60 FPS on the Deck

- **Lighting:** use baked lighting (LightmapGI) for static scenes. SDFGI, VoxelGI and volumetric fog are off by default, and offered only as High settings on desktop.
- **Post-processing:** SSAO, SSIL and SSR are off or Low by default on the Deck.
- **Shadows:** directional shadow distance kept short, at most 2 cascades on the Deck, and a small shadow atlas.
- **Resolution scaling:** render at native 1280×800. FSR upscaling (3D render scale about 0.75) is the fallback if a scene goes over budget, not the default.
- **Textures:** 2048×2048 maximum for hero assets, 1024×1024 for props, VRAM-compressed with mipmaps.
- **Meshes:** use automatic mesh LOD. Set visibility ranges for small props.
- **Shader stutter:** test first-time effects (new materials, particles) for compile hitches. They count against the 33 ms worst-frame limit.

### Applied in `project.godot`

| Setting | Value | Why |
|---|---|---|
| Directional shadow map size | 2048 (default 4096) | Smaller shadow atlas for the Deck |
| Omni/spot shadow atlas size | 2048 (default 4096) | Same |
| SSAO and SSIL quality | Low (default Medium) | Used only if an Environment turns them on |
| Occlusion culling | On | Takes effect in scenes with a baked OccluderInstance3D |
| Physics interpolation | On, physics jitter fix 0 (Godot's recommended pairing) | Smooth motion on 60 Hz, 90 Hz and 120 Hz screens with physics at 60 ticks/s |

Set per scene, not in project settings:
- **Shadow cascades:** at most 2, on each DirectionalLight3D.
- **SSAO, SSIL, SSR, SDFGI, glow, fog:** in each WorldEnvironment's Environment. They're all off unless a scene turns them on.
- **Mesh LOD and visibility ranges:** on each mesh or MeshInstance3D.

### How to measure

- **F3 overlay:** FPS, frame time, physics, RAM, VRAM, draw calls, primitives and nodes, each colored against these budgets (green under 80%, yellow close, red over).
- **Script time:** Debugger > Profiler in the editor. Godot's "Process" monitor includes the wait for vsync, so the overlay shows it for information only.
- **RAM:** the overlay only counts Godot's own memory. Check the whole process in Task Manager, or in the Deck's performance overlay.
- **GPU time:** Debugger > Visual Profiler in the editor.
- **Loading:** time it on the Deck itself. The 64 GB Deck uses slower eMMC storage, so test on that model if possible.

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
  abilities/   Ability data classes (MovementStats, SlideStats, …); their .tres files live in resources/abilities/
  autoload/    Global singletons (GameManager, etc.)
  components/  Reusable behaviour scripts
resources/     Custom data resources (.tres) such as stats and ability definitions
docs/          Project documentation
addons/        Third-party plugins (created when a plugin is installed)
```

A scene's own script sits next to it (`scenes/characters/player.tscn` + `player.gd`). `scripts/` is only for code shared between many scenes.

## Assets

### Import defaults (set in `project.godot`)

| Asset | Default for new files | Change it when |
|---|---|---|
| Textures | VRAM Compressed, mipmaps on, size limit 2048 | **UI images, icons and fonts-as-images:** set them to Lossless with no mipmaps (Import dock > preset "2D"). **Props:** set the size limit to 1024. |
| Sound effects (`.wav`) | Quite OK Audio compression (Godot's default) | Leave as is. Short and cheap to decode. |
| Music (`.ogg`) | Streamed, **loop on** | Turn loop off for one-shot stingers. |

### Placeholder art

Temporary art lives **only** in `assets/placeholder/`, so nothing in that folder may ship.
- Every placeholder file has an open GitHub issue labelled `placeholder-art`, to replace and then delete it before release. Check the label is empty before the demo and the release build.
- Add a new placeholder there, with its own `placeholder-art` issue, never in `assets/textures/` or elsewhere.
- The SVGs, the app icon (`icon.svg`, `icon.png`, `icon.ico`) and the boot splash are made by `assets/placeholder/generate_placeholder_art.gd`. Edit a design there and rerun it with the command at the top of the file.
- The app icon and boot splash are set in `project.godot` (`config/icon`, `config/windows_native_icon`, `boot_splash/image`) and in the Windows export preset (`application/icon`). Point them at the final art when it replaces the placeholders.

### Audio buses (`default_bus_layout.tres`)

| Bus | Use |
|---|---|
| Master | Everything goes through here |
| Music | Background music |
| SFX | Gameplay sounds |
| UI | Menu and HUD sounds |

Every AudioStreamPlayer sets its `bus` to Music, SFX or UI, never Master, so each has its own volume slider in the settings menu.

### Git LFS

Binary assets (models, images, audio, fonts, video) are stored with Git LFS. The patterns are in `.gitattributes`. Text files such as `.tscn`, `.tres`, `.gd`, `.import` and `.svg` stay in normal Git.
- Anyone cloning the repo needs Git LFS installed (`git lfs install`), or the asset files come down as small pointer files.
- GitHub limits free LFS storage and bandwidth. Check the repo's usage under Settings > Billing as assets grow.
- Add a pattern to `.gitattributes` **before** committing a new kind of binary file. Files committed before the pattern existed stay in normal Git.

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

## Physics and render layers

Named in Project Settings > Layer Names. Use these; don't reuse a layer for something else.

| 3D physics layer | Name | Used by |
|---|---|---|
| 1 | `world` | Floors, walls, furniture, static level geometry |
| 2 | `player` | The cooks |
| 3 | `food` | Ingredients, including giant food used as terrain. Light ones are in the `light_food` group so the grapple yanks them. |
| 4 | `contraption` | Levers, guillotine, hearth, catapult |
| 5 | `giant` | Giant bodies (grapple-able, never fought) |
| 6 | `giant_grab` | Areas for a giant's grab during a chase |

| 3D render layer | Name | Used by |
|---|---|---|
| 1 | `world` | Everything by default |
| 2 | `view_model` | The cook's own first-person hands and hook |
| 3 | `player_body` | A cook's full body, hidden from that cook's own camera and shown to others |

## Steam integration

- **Plugin:** GodotSteam GDExtension 4.24, from the official releases at codeberg.org/godotsteam/godotsteam. Only the Windows 64-bit and Linux 64-bit libraries are installed (`godotsteam.gdextension` was trimmed to match). The `.dll`/`.so` files are stored in Git LFS.
- **Startup:** the `SteamManager` autoload (`scripts/autoload/steam_manager.gd`) starts Steam. If Steam isn't running, it prints a message and the game carries on with Steam features off. Code that needs Steam checks `SteamManager.is_available`.
- **App ID:** `SteamManager.APP_ID` is **480** (Valve's public "Spacewar" test app) until Bite Sized has its own app ID. Change it in one place when the Steamworks app is created. While on 480, your Steam profile shows "Spacewar" while the game runs.
- **Steam must be running** on the PC for Steam features to work, including when running from the editor.
- **Release builds** started outside Steam relaunch through Steam (`restartAppIfNecessary`). This is off for debug builds and the test ID.
- **Use the wrappers**, not `Steam.*` calls scattered around the code: `unlock_achievement()`, `set_rich_presence()`, `clear_rich_presence()`, and the `overlay_toggled` signal, which the game should pause on.
- **Steam Deck:** `SteamManager.is_on_steam_deck` (read from the `SteamDeck` environment variable that Steam sets) can pick Deck-friendly default settings.
- **Updating GodotSteam:** download the new GDExtension zip, replace the `win64`/`linux64` folders and re-check `godotsteam.gdextension`. Open the editor once so it registers the extension. Leave the plugin's optional "Updater" editor plugin off, so updates stay a deliberate, committed change.

## Code

- Use static typing everywhere (`var speed: float = 5.0`, `func foo() -> void`). Typed GDScript runs faster and catches errors earlier. The editor warns on untyped declarations and unsafe property access, method calls, casts and arguments. Fix the warnings rather than ignoring them. `:=` type inference is allowed.
- Move physics bodies and anything they carry in `_physics_process`, so physics interpolation can smooth them. When teleporting a node (respawn, level start), call `reset_physics_interpolation()` on it afterwards, or it visibly slides to the new spot. A camera that follows the player updates in `_process`, reading the player's `get_global_transform_interpolated()`.
- Never hard-code keys. Read input through Input Map actions.
- Keep autoloads small and focused.
- Write saves and settings only under `user://` so Steam Cloud can sync them. Never write into the install folder.
- Keep player-facing text out of scripts (use translation keys) so the game can be localized for Steam regions later.
