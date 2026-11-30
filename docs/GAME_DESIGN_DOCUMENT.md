# Bite Sized – Game Design Document

| | |
|---|---|
| **Status** | Draft: concept stage |
| **Version** | 0.1 |
| **Last updated** | 29 November 2026 |
| **Owner** | Zach |
| **Related docs** | [CONVENTIONS.md](CONVENTIONS.md) (technical rules and performance budget) · [RELEASE_PLAN.md](RELEASE_PLAN.md) (Steam timeline) |

> **How to use this document**
> - This is a **living document**. Update it whenever a prototype or playtest changes the design, and log the change in the [Change log](#22-change-log).
> - **Fill in [Section 1: One-page summary](#1-one-page-summary) first.** It is the game concept. Most people never read past the first page, so it must stand on its own.
> - Sections marked **✅ Decided** are already settled (taken from the other docs). Everything marked **TBD** is open.
> - Lines starting with *Guide:* explain what a section is for. Delete them once a section is filled in.
> - Keep it short. If a section isn't useful for this game, delete it instead of padding it.

---

## Contents

1. [One-page summary](#1-one-page-summary)
2. [Vision](#2-vision)
3. [Target audience and market](#3-target-audience-and-market)
4. [Gameplay overview](#4-gameplay-overview)
5. [Player character](#5-player-character)
6. [Abilities](#6-abilities)
7. [Mechanics and systems](#7-mechanics-and-systems)
8. [Enemies, obstacles and challenges](#8-enemies-obstacles-and-challenges)
9. [Progression, rewards and economy](#9-progression-rewards-and-economy)
10. [Controls](#10-controls)
11. [World and level design](#11-world-and-level-design)
12. [Story and narrative](#12-story-and-narrative)
13. [Art direction](#13-art-direction)
14. [Audio](#14-audio)
15. [User interface and UX](#15-user-interface-and-ux)
16. [Accessibility](#16-accessibility)
17. [Technical design](#17-technical-design)
18. [Business, Steam and marketing](#18-business-steam-and-marketing)
19. [Scope and production](#19-scope-and-production)
20. [Playtesting and success metrics](#20-playtesting-and-success-metrics)
21. [Open questions and decision log](#21-open-questions-and-decision-log)
22. [Change log](#22-change-log)
23. [Appendix: glossary and references](#23-appendix-glossary-and-references)

---

## 1. One-page summary

*Guide: if someone reads only this section, they should understand the game, who it's for and why it's worth making. Fill it in first, and keep it to one screen.*

| Field | Answer |
|---|---|
| **Title** | Bite Sized (working title) |
| **Elevator pitch** (one sentence) | TBD |
| **"X meets Y"** | TBD, e.g. *"[Game A]'s movement meets [Game B]'s structure"* |
| **Genre / sub-genre** | TBD |
| **Camera / perspective** | TBD (third-person, first-person, top-down, isometric, side-on 2.5D…) |
| **Player count** | TBD (single-player, local co-op, online…) |
| **Core loop** (one line) | TBD |
| **Design pillars** | 1. TBD · 2. TBD · 3. TBD |
| **Unique selling points** | TBD |
| **Target audience** | TBD |
| **Session length** | TBD (how long one typical sitting lasts) |
| **Total game length** | TBD (hours to finish, and to 100%) |
| **Tone / mood** | TBD |
| **Art style** | ✅ 3D, hi-res / smooth. Specific look TBD. |
| **Platform** | ✅ Windows PC on Steam, **Steam Deck Verified** target |
| **Engine** | ✅ Godot 4.7, Forward+, Jolt Physics |
| **Performance** | ✅ 60 FPS on Steam Deck at 1280×800 |
| **Business model** | ✅ Premium, full 1.0 release. Price TBD. |
| **Release** | ✅ Week of 8 November 2027, demo in Steam Next Fest October 2027 |

### Elevator pitch (long form)

*Guide: 3–5 sentences: who you play, what you do, where, why it's fun, and what makes it different. This becomes the base for the Steam short description.*

TBD

---

## 2. Vision

### 2.1 High concept

*Guide: one paragraph describing the fantasy and the feeling of the game. What does the player get to be or do that they can't elsewhere?*

TBD

### 2.2 Design pillars

*Guide: 3–5 short phrases that define what the game is at its core. Every feature must support at least one pillar; if it supports none, cut it. Write what each pillar does and doesn't mean, so it can settle arguments.*

| Pillar | This means… | This does NOT mean… |
|---|---|---|
| 1. TBD | | |
| 2. TBD | | |
| 3. TBD | | |

### 2.3 Player experience goals

*Guide: the emotions and experiences the game should create, written from the player's side. These are the "aesthetics" in the MDA framework (Mechanics → Dynamics → Aesthetics). Decide these first, then design the mechanics to produce them. Rank the most important ones.*

| Experience (MDA aesthetic) | Wanted? | How the game delivers it |
|---|---|---|
| **Sensation**: game as sense-pleasure (feel, juice, visuals, sound) | TBD | |
| **Fantasy**: game as make-believe | TBD | |
| **Narrative**: game as drama | TBD | |
| **Challenge**: game as obstacle course / mastery | TBD | |
| **Fellowship**: game as social framework | TBD | |
| **Discovery**: game as uncharted territory | TBD | |
| **Expression**: game as self-discovery / creativity | TBD | |
| **Submission**: game as relaxing pastime | TBD | |

**One-sentence player experience goal:** *"The player should feel ______ when ______."* TBD

### 2.4 Unique selling points

*Guide: 2–4 points that are genuinely different from comparable games. "You fight monsters" or "your character gets stronger" are not USPs, because nearly every game has them. A good test: could this point sell the game in a 5-second gif?*

1. TBD
2. TBD
3. TBD

### 2.5 What this game is NOT

*Guide: anti-goals. Listing what's out of scope protects the schedule.*

- TBD (e.g. "Not an open world", "No multiplayer", "No crafting system")

---

## 3. Target audience and market

### 3.1 Player profile

| Field | Answer |
|---|---|
| Primary audience | TBD (e.g. "PC and Deck players who like short, skill-based 3D action games") |
| Secondary audience | TBD |
| Age rating target | TBD (guides the Steam content survey) |
| Experience level | TBD (genre newcomers, genre veterans, both) |
| Play context | TBD (short handheld sessions on Deck? long desk sessions?) |
| Player motivations | TBD (mastery, completion, story, relaxation, creativity, competition) |

### 3.2 Comparable games

*Guide: 4–6 games on Steam your players already love. Look at their price, review count and tags: they show what the market expects, and give a rough idea of sales potential.*

| Game | Year | Price | Steam reviews | What we take from it | How we differ |
|---|---|---|---|---|---|
| TBD | | | | | |
| TBD | | | | | |
| TBD | | | | | |

### 3.3 Market positioning

*Guide: one paragraph on where Bite Sized fits: what gap it fills, and why players of the comparable games would wishlist it.*

TBD

### 3.4 Draft Steam tags

*Guide: Steam allows up to 20 tags; the first few matter most for discovery. Copy tags from the comparable games that fit.*

TBD

---

## 4. Gameplay overview

### 4.1 Player verbs

*Guide: the main actions the player performs, as single verbs (run, jump, dash, shoot, grab, build, talk, sneak…). These become the Input Map actions and drive almost every other system.*

| Verb | Frequency (constant / often / rare) | Notes |
|---|---|---|
| TBD | | |

### 4.2 Core loop (seconds)

*Guide: the sequence the player repeats most of the time. It must be fun on its own, with placeholder art, before anything else gets built. Test: is the 30-second loop of action → feedback → reward → repeat enjoyable?*

```mermaid
flowchart LR
    A[Action: TBD] --> B[Feedback: TBD]
    B --> C[Reward: TBD]
    C --> A
```

TBD: describe the loop in words.

### 4.3 Session loop (minutes)

*Guide: what a single level, run, mission or sitting looks like from start to finish.*

```mermaid
flowchart LR
    S[Start: TBD] --> P[Play: core loop repeated] --> E[End: TBD] --> R[Result / reward: TBD] --> S
```

TBD

### 4.4 Meta loop (hours)

*Guide: what keeps players coming back across sessions: unlocks, story, upgrades, new areas, mastery, collectibles.*

TBD

### 4.5 Goals and objectives

| Layer | Goal |
|---|---|
| Moment-to-moment | TBD |
| Per level / session | TBD |
| Whole game | TBD |
| Optional / completionist | TBD (feeds the achievements list) |

### 4.6 Win, lose and failure states

*Guide: how does the player fail, what does failure cost them, and how fast do they get back into play? Fast retries suit skill-based games.*

| Situation | What happens | Cost to player | Time to retry |
|---|---|---|---|
| TBD | | | |

### 4.7 Game modes

| Mode | Description | In demo? | At launch? |
|---|---|---|---|
| Main game | TBD | TBD | ✅ |
| TBD | | | |

### 4.8 Difficulty

| Field | Answer |
|---|---|
| Difficulty philosophy | TBD (fixed, selectable, adaptive, assist options) |
| Difficulty curve | TBD (how it ramps across the game) |
| Difficulty options | TBD (see [Accessibility](#16-accessibility)) |

---

## 5. Player character

| Field | Answer |
|---|---|
| Name / identity | TBD |
| Fantasy / role | TBD |
| Personality | TBD |
| Visual description | TBD |
| Size and scale | TBD (sets level metrics: jump height, corridor width, camera distance) |

### 5.1 Movement

*Guide: write down the real numbers once they're tuned in the prototype, since levels are built around them.*

| Property | Value |
|---|---|
| Walk / run speed | TBD m/s |
| Acceleration / deceleration | TBD |
| Jump height / distance | TBD m |
| Air control | TBD |
| Other movement (dash, climb, swim, glide…) | TBD |

### 5.2 Camera

| Property | Value |
|---|---|
| Camera type | TBD (follow, fixed, free-look, lock-on) |
| Distance / field of view | TBD (FOV slider? see Accessibility) |
| Collision handling | TBD (how the camera avoids walls) |
| Player control | TBD (right stick / mouse, sensitivity, invert options) |

### 5.3 Health, stats and states

| Stat / state | Range / values | Notes |
|---|---|---|
| TBD | | |

---

## 6. Abilities

*Guide: every ability the player (or enemies) can use. Each one should support a pillar and have a clear counter or limit. The "Data" column names the `resources/` file that will hold its tuning values, so balance lives in data rather than code.*

| Ability | Unlocked when | Input action | Effect | Limits (cooldown / cost / charges) | Supports pillar | Data |
|---|---|---|---|---|---|---|
| TBD | | | | | | `resources/abilities/….tres` |

### 6.1 Ability interactions

*Guide: how abilities combine with each other and with the world. Combinations are often where the depth and the gif-worthy moments come from.*

TBD

---

## 7. Mechanics and systems

*Guide: one sub-section per system. For each, give its rules, the main tuning values, and which pillar it supports. Only document systems that actually exist in this game; delete the rest.*

### 7.1 System list

| System | Description | Pillar | Priority (Must / Should / Could) |
|---|---|---|---|
| Movement | TBD | | Must |
| TBD | | | |

### 7.2 Combat (if any)

TBD: attacks, damage model, hit feedback, invulnerability frames, targeting.

### 7.3 Physics interactions

*Guide: what the player can push, break, carry or throw. Jolt physics is cheap, but every active body counts against the 3 ms physics budget.*

TBD

### 7.4 AI

TBD: enemy behaviour states (idle, patrol, chase, attack, flee), perception, and difficulty scaling.

### 7.5 Items, pickups and collectibles

| Item | Effect | Where found | Notes |
|---|---|---|---|
| TBD | | | |

### 7.6 Save system

| Field | Answer |
|---|---|
| Save type | TBD (checkpoints, manual save, autosave, save slots) |
| What is saved | TBD |
| Location | ✅ `user://` only, synced with Steam Cloud (Auto-Cloud) |
| Suspend / resume | Must survive the Steam Deck being put to sleep mid-play |

---

## 8. Enemies, obstacles and challenges

| Name | Type (enemy / hazard / puzzle) | Behaviour | Threat | Counter / weakness | First appears |
|---|---|---|---|---|---|
| TBD | | | | | |

### 8.1 Bosses / set pieces (if any)

| Name | Phases | Mechanic it tests | Location |
|---|---|---|---|
| TBD | | | |

---

## 9. Progression, rewards and economy

### 9.1 Progression

*Guide: how the player and the game change over time: new abilities, stats, areas, story, or just the player's own skill.*

| Type | How it works |
|---|---|
| Ability / skill unlocks | TBD |
| Character stats / upgrades | TBD |
| World / level unlocks | TBD |
| Player skill (mastery) | TBD |

### 9.2 Rewards

| Reward | Earned by | Why it feels good |
|---|---|---|
| TBD | | |

### 9.3 Economy (if any)

*Guide: currencies and resources: how they're earned (sources), how they're spent (sinks), and how they're balanced.*

| Resource | Sources | Sinks | Notes |
|---|---|---|---|
| TBD | | | |

### 9.4 Achievements (draft)

*Guide: ✅ Steam achievements are a launch feature. Mix progress achievements (finish chapter 1), skill achievements (no-damage boss) and discovery achievements (find the secret). Aim for most players to unlock some, and few to unlock all.*

| Achievement | Condition | Type (progress / skill / discovery / fun) |
|---|---|---|
| TBD | | |

---

## 10. Controls

*Guide: ✅ every action must work on a gamepad and on the Steam Deck (a Verified requirement). Names in the **Action** column become the Input Map action names (`snake_case` verbs). Keep all bindings remappable.*

| Action | Input Map name | Keyboard / mouse | Gamepad (Xbox layout) | Steam Deck notes |
|---|---|---|---|---|
| Move | `move_forward` / `move_back` / `move_left` / `move_right` | WASD | Left stick | |
| Camera | `look_*` | Mouse | Right stick | Gyro aiming option via Steam Input? |
| TBD | | | | |
| Pause | `pause` | Esc | Start / Menu | |
| Debug overlay (dev only) | ✅ `toggle_debug_overlay` | F3 | View / Back | Debug builds only |

### 10.1 Control principles

- ✅ Every action is reachable on a gamepad alone. No mouse-only interactions.
- ✅ On-screen prompts switch between keyboard and gamepad icons to match the last input used (Steam Input glyphs).
- TBD: hold vs toggle options, aim assist, vibration.

---

## 11. World and level design

### 11.1 Setting

| Field | Answer |
|---|---|
| Where and when | TBD |
| World rules | TBD (anything unusual about physics, magic, technology…) |
| Mood | TBD |

### 11.2 World structure

*Guide: linear levels, hub with levels, interconnected world, procedural runs, open areas… The structure drives scope, loading and save design.*

TBD

### 11.3 Level list

*Guide: plan the vertical slice level first, then the demo levels. Content counts here feed the scope estimate in Section 19.*

| # | Level / area | Theme | New mechanic introduced | Est. play time | In demo? | Notes |
|---|---|---|---|---|---|---|
| 1 | TBD | | | | | |
| VS | **Vertical slice level** (due 31 May 2027) | | | | | Store page screenshots and trailer source |

### 11.4 Level design principles

*Guide: rules every level follows, e.g. "teach a mechanic safely, test it, then twist it", sight lines, landmarks for navigation, pacing between action and calm.*

- TBD

### 11.5 Level metrics

*Guide: standard sizes that come from the character and camera (Section 5). Using fixed metrics keeps levels consistent and speeds up building them.*

| Metric | Value |
|---|---|
| Max jump height / gap | TBD |
| Standard corridor / door width | TBD |
| Standard wall / ledge heights | TBD |
| Checkpoint spacing | TBD |

### 11.6 Pacing

*Guide: sketch the intensity curve across the game (tension, release, new ideas, peaks). A rough list is fine.*

TBD

---

## 12. Story and narrative

*Guide: how much story the game needs depends on the pillars. Delete sub-sections that don't apply.*

| Field | Answer |
|---|---|
| Premise | TBD |
| Narrative importance | TBD (none / light / central) |
| Structure | TBD (acts, chapters, environmental storytelling only…) |
| Delivery | TBD (cutscenes, dialogue, text, environment, item descriptions) |
| Ending(s) | TBD |

### 12.1 Characters

| Character | Role | Personality | Arc |
|---|---|---|---|
| TBD | | | |

### 12.2 Tone and writing style

TBD

---

## 13. Art direction

| Field | Answer |
|---|---|
| Visual style | ✅ 3D, hi-res / smooth. Specific style TBD (stylised, realistic, low-poly smooth, toon-shaded…) |
| Reference games / art | TBD (collect a moodboard in `docs/art/`) |
| Colour palette | TBD |
| Lighting style | ✅ Baked lighting (LightmapGI) by default, per the performance budget |
| Character style | TBD |
| Environment style | TBD |
| Animation style | TBD (snappy and exaggerated vs grounded) |
| VFX style | TBD |
| Readability rules | TBD (e.g. player and enemies always stand out from the background, hazards share one colour) |

### 13.1 Technical art constraints (✅ from the performance budget)

| Asset | Budget |
|---|---|
| Textures | 2048×2048 max for hero assets, 1024×1024 for props, VRAM-compressed with mipmaps |
| Scene per frame | Under 1,500 draw calls and 1M visible triangles on Steam Deck |
| Meshes | Automatic LOD; visibility ranges for small props |
| Post-processing | SSAO / SSIL / SSR off or Low on Deck; no SDFGI, VoxelGI or volumetric fog by default |
| Shadows | 1 directional + up to 4 shadow-casting lights in view, max 2 cascades on Deck |
| Formats | Meshes as `.glb` in `assets/models/`, textures in `assets/textures/` |

### 13.2 Art asset list

| Category | Count (est.) | Notes |
|---|---|---|
| Characters | TBD | |
| Enemies | TBD | |
| Environment sets / kits | TBD | |
| Props | TBD | |
| VFX | TBD | |
| UI art | TBD | |
| Steam store art | ✅ 8 capsule / library images, 5+ screenshots, trailer | See the Steam store art task on the board |

---

## 14. Audio

| Field | Answer |
|---|---|
| Music style | TBD |
| Music behaviour | TBD (looping per level, adaptive to action, silence as a tool) |
| Sound effect style | TBD (realistic, cartoony, synthetic) |
| Voice | TBD (none, barks / grunts, full voice acting) |
| Audio feedback rules | TBD (every player action and hit has a sound; important events are audible without visuals) |
| Buses | Master, Music, SFX, UI (see the audio bus layout task) |
| Formats | ✅ Streamed OGG for music, WAV for short sound effects |

### 14.1 Audio asset list

| Category | Count (est.) | Notes |
|---|---|---|
| Music tracks | TBD | |
| Player SFX | TBD | |
| Enemy / world SFX | TBD | |
| UI SFX | TBD | |
| Ambience | TBD | |

---

## 15. User interface and UX

### 15.1 Screen flow

*Guide: every screen and how the player moves between them. Update the diagram as screens are added.*

```mermaid
flowchart TD
    Boot[Boot / logos] --> Title[Title screen]
    Title --> Main[Main menu]
    Main --> Play[Gameplay]
    Main --> Options[Options]
    Main --> Quit[Quit]
    Play --> Pause[Pause menu]
    Pause --> Play
    Pause --> Options
    Pause --> Main
    Play --> Results[Level complete / results: TBD]
    Results --> Play
```

### 15.2 HUD

| Element | Shows | Always visible? | Notes |
|---|---|---|---|
| TBD | | | |

### 15.3 Menus

| Menu | Contents |
|---|---|
| Main menu | Continue, New game, Options, Quit (TBD) |
| Pause | Resume, Options, Restart (TBD), Quit to menu |
| Options | Video, Audio (per bus volume), Controls (remapping), Accessibility, Language |

### 15.4 Onboarding and tutorial

*Guide: how the game teaches each verb and mechanic. Teaching through level design usually beats text pop-ups.*

TBD

### 15.5 UI rules (✅ from Steam Deck Verified)

- Smallest text 18 px at the 1920×1080 base resolution (12 px on the Deck), never below 14 px.
- Every menu is fully navigable with a gamepad, with a default focused button on every screen.
- Button prompts match the active input device.
- No player-facing text hard-coded in scripts: use translation keys.

---

## 16. Accessibility

*Guide: many accessibility options are cheap if planned early and expensive to add late. Mark what's in scope for launch.*

| Area | Option | At launch? |
|---|---|---|
| Controls | Full remapping (keyboard and gamepad) | TBD |
| Controls | Hold-to-toggle alternatives | TBD |
| Controls | Adjustable camera sensitivity, invert axes | TBD |
| Vision | Subtitles / captions with size options | TBD |
| Vision | Colour-blind-safe palette or filters | TBD |
| Vision | UI / text scaling | TBD |
| Motion | Camera shake toggle, motion blur off, FOV slider | TBD |
| Difficulty | Assist options (e.g. slower game speed, extra health) | TBD |
| Audio | Separate volume per bus, visual cues for key sounds | TBD |

---

## 17. Technical design

*Guide: most of this is already decided. See [CONVENTIONS.md](CONVENTIONS.md) for full details.*

| Field | Answer |
|---|---|
| Engine | ✅ Godot 4.7 (GDScript, statically typed) |
| Renderer | ✅ Forward+ (Direct3D 12 on Windows) |
| Physics | ✅ Jolt Physics, 60 ticks/s |
| Platforms | ✅ Windows 64-bit on Steam; Steam Deck Verified. Native Linux build TBD. |
| Minimum spec | ✅ Steam Deck (Zen 2 4c/8t, RDNA 2 8 CU, 16 GB shared, 1280×800) |
| Performance budget | ✅ 60 FPS / 16.6 ms; worst frame under 33 ms; RAM under 4 GB; VRAM under 3 GB; loads under 10 s; install under 10 GB |
| Resolution | ✅ 1920×1080 base, scales to any screen; exported builds start fullscreen |
| Steam features | ✅ Achievements, Steam Cloud, Steam Input, Rich Presence (GodotSteam) |
| Saves | ✅ `user://` only (Steam Auto-Cloud) |
| Localization | TBD: launch languages decided by 30 April 2027 |
| Global systems (autoloads) | ✅ `DebugOverlay`. Planned: `GameManager`, `AudioManager`, `SceneLoader` |
| Data-driven design | Tuning values (abilities, enemies, items) in `.tres` resources under `resources/` |
| Version control | ✅ Git + GitHub (`zdbelcher/bite-sized`); Git LFS for binary assets (planned) |
| Technical risks | TBD (e.g. a feature that might not fit the Deck budget) |

---

## 18. Business, Steam and marketing

*Guide: see [RELEASE_PLAN.md](RELEASE_PLAN.md) for the full Steam timeline.*

| Field | Answer |
|---|---|
| Business model | ✅ Premium, full 1.0 release (no Early Access) |
| Price | TBD (compare with Section 3.2; decided by 25 October 2027) |
| Launch discount | TBD |
| Demo | ✅ Free demo in Steam Next Fest, October 2027. Demo content decided by 30 June 2027. |
| Store page live | ✅ Mid-June 2027 ("Coming Soon") |
| Launch | ✅ Week of 8 November 2027 |
| Post-launch plans | TBD (patches, free updates, DLC, none) |

### 18.1 Demo scope

*Guide: the demo should show the core loop and the best USP within about 20–40 minutes, then end on a hook that drives wishlists.*

| Field | Answer |
|---|---|
| Content | TBD (which levels / features) |
| Length | TBD |
| Ending hook | TBD |

### 18.2 Marketing hooks

| Field | Answer |
|---|---|
| Steam short description (draft) | TBD (under about 300 characters) |
| Key art concept | TBD (the one image that sells the game: becomes the main capsule) |
| Gif-able moments | TBD (5-second clips that show a USP: these drive social posts) |
| Trailer beats | TBD (gameplay within the first 5 seconds, then the hook, then features, then the call to wishlist) |

---

## 19. Scope and production

### 19.1 Feature list by priority (MoSCoW)

*Guide: Must = the game doesn't work without it. Should = expected, cut only in an emergency. Could = nice to have if time allows. Won't = explicitly out of scope for launch. Be honest: this list is what protects the November 2027 launch.*

| Feature | Priority | Pillar | Milestone needed by |
|---|---|---|---|
| Core movement and camera | Must | | Vertical slice |
| Gamepad + Steam Deck support | Must | | Vertical slice |
| TBD | | | |

### 19.2 Content scope

| Content | Count at launch | In demo |
|---|---|---|
| Levels / areas | TBD | TBD |
| Abilities | TBD | TBD |
| Enemy types | TBD | TBD |
| Bosses | TBD | TBD |
| Music tracks | TBD | TBD |

### 19.3 Milestones (✅ from the release plan)

| Date | Milestone | Definition of done |
|---|---|---|
| 15 Dec 2026 | Game concept | **Section 1 of this document filled in** |
| 31 Jan 2027 | Pre-production complete | Core loop prototype playable with placeholder art; pipeline and tools set up |
| 31 May 2027 | Vertical slice | One level at final quality, within the performance budget on the Deck |
| 15 Jun 2027 | Store page live | Coming Soon page with art, screenshots and trailer |
| 3 Sep 2027 | Demo submitted | Demo build passes Valve review |
| Mid-Oct 2027 | Next Fest | Demo live |
| 25 Oct 2027 | Release build submitted | Content complete, bug-fixed, Deck review requested |
| Week of 8 Nov 2027 | **Launch** | 1.0 on Steam |

### 19.4 Prototype plan

*Guide: the riskiest or least certain ideas get prototyped first, cheaply, with placeholder art. Write down the question each prototype must answer.*

| Prototype | Question it answers | Done by |
|---|---|---|
| Core loop | Is the 30-second loop fun with grey boxes? | TBD |
| TBD | | |

### 19.5 Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| 60 FPS on the Deck limits visuals | Medium | High | Profile the baseline scene on the Deck in January; follow the rendering defaults |
| About 8 months of production is tight for 3D | High | High | Keep scope small; if the vertical slice slips past May, move the launch rather than cutting quality |
| TBD | | | |

### 19.6 Team and tools

| Role | Who | Notes |
|---|---|---|
| Design, programming, production | Zach | With Claude Code |
| Art | TBD | (self, contractor, asset store?) |
| Audio / music | TBD | |
| Playtesters | TBD | |

| Tool | Use |
|---|---|
| Godot 4.7 | Engine |
| GitHub + GitHub Projects | Code and task tracking ([Bite Sized board](https://github.com/users/zdbelcher/projects/1)) |
| TBD | 3D modelling, texturing, audio… |

---

## 20. Playtesting and success metrics

### 20.1 Playtest plan

| When | Who | Questions to answer |
|---|---|---|
| Core loop prototype | Yourself + 2–3 friends | Is the core loop fun? Are the controls clear? |
| Vertical slice | 5–10 genre fans | Do they understand the USP? Would they wishlist it? |
| Demo (pre-Next Fest) | Wider group | Where do players get stuck or quit? Does the ending hook work? |

### 20.2 What to watch during playtests

- Where players get confused, stuck or bored.
- Which moments make them react (laugh, lean in, say "whoa").
- Whether they describe the game the way the elevator pitch does.

### 20.3 Success metrics

| Metric | Target |
|---|---|
| Wishlists before launch | TBD |
| Steam review score | TBD (e.g. 80%+ positive, "Very Positive") |
| Median play time | TBD |
| Demo completion rate | TBD |
| Steam Deck status | ✅ Verified |

---

## 21. Open questions and decision log

### 21.1 Open questions

| # | Question | Needed by | Owner |
|---|---|---|---|
| 1 | What is the genre, camera and core loop? | 15 Dec 2026 | Zach |
| 2 | Native Linux build, or Windows build through Proton only? | Before the first Deck test (Jan 2027) | Zach |
| 3 | Launch languages? | 30 Apr 2027 | Zach |

### 21.2 Decision log

*Guide: record important decisions and the reason for them, so they don't get re-argued months later.*

| Date | Decision | Reason |
|---|---|---|
| 29 Nov 2026 | 3D, Godot 4.7, Forward+, hi-res art | Chosen at project setup |
| 29 Nov 2026 | Steam on Windows, with the Steam Deck as minimum spec, aiming for Deck Verified | Reach handheld players; Deck shapes performance and UI from the start |
| 29 Nov 2026 | 60 FPS on the Deck; 4 GB RAM + 3 GB VRAM; loads under 10 s; install under 10 GB | Performance budget review |
| 29 Nov 2026 | Full 1.0 launch week of 8 Nov 2027 with an October 2027 Next Fest demo | Release timeline review |
| 29 Nov 2026 | Launch Steam features: achievements, Cloud, Steam Input, Rich Presence | Steam features review |

---

## 22. Change log

| Version | Date | Change |
|---|---|---|
| 0.1 | 29 Nov 2026 | Document created from common GDD structures; decided items pre-filled from CONVENTIONS.md and RELEASE_PLAN.md |

---

## 23. Appendix: glossary and references

### Glossary

| Term | Meaning |
|---|---|
| **Core loop** | The short sequence of actions the player repeats most of the time |
| **Design pillar** | A core principle every feature must support |
| **MDA** | Mechanics (rules) → Dynamics (how they play out) → Aesthetics (what the player feels) |
| **USP** | Unique selling point: something genuinely different from comparable games |
| **Vertical slice** | One small piece of the game built at final quality, to prove the whole thing works |
| **MoSCoW** | Must / Should / Could / Won't: a way to prioritise features |
| **Deck Verified** | Valve's top Steam Deck compatibility rating |

### References

- Hunicke, LeBlanc and Zubek, *MDA: A Formal Approach to Game Design and Game Research* (2004): [PDF](https://users.cs.northwestern.edu/~hunicke/MDA.pdf)
- Stone Librande, *One-Page Designs* (GDC 2010): [Game Developer write-up](https://gamedeveloper.com/design/video-one-page-designs)
- *A GDD template for the indie developer*: [Game Developer](https://gamedeveloper.com/design/a-gdd-template-for-the-indie-developer)
- *GDD structure and formatting guidelines*: [Game Design Skills](https://gamedesignskills.com/game-design/gdd-structure-formatting-guidelines/)
- Unity Learn, *Create a Game Design Document*: [Unity Learn](https://learn.unity.com/pathway/game-development/unit/planning-a-game/tutorial/game-dev-create-a-game-design-document)
- *Game design document*: [Wikipedia](https://en.wikipedia.org/wiki/Game_design_document)
