# Bite Sized – Game Design Document

| | |
|---|---|
| **Status** | All sections approved (30 Nov 2026); one open question left (co-op netcode, 21.1) |
| **Version** | 2.3 |
| **Last updated** | 3 December 2026 |
| **Studio** | Cinder Moth |
| **Creator** | Zachary |
| **Owners** | Zachary and Breanna |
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

✅ = decided by Zach. Every field approved 30 Nov 2026.

| Field | Answer |
|---|---|
| **Title** | Bite Sized (working title) |
| **Elevator pitch** (one sentence) | ✅ A frantic, storybook cooking game where you play an ordinary-sized human running a kitchen for colossal giants, and if they run out of food, you're on the menu. |
| **"X meets Y"** | ✅ *Overcooked*'s kitchen chaos meets *Little Nightmares*' giant-scale dark fairy tale, in first person |
| **Genre / sub-genre** | ✅ Co-op cooking / time-management game, with physics-based handling of giant ingredients |
| **Camera / perspective** | ✅ First person, with the cook's hands visible |
| **Player count** | ✅ Single-player, plus **online co-op** (2–4 players, planned via Steam lobbies and invites) |
| **Premise** | ✅ The human cook works at the inn for **the Golden Goose** to **pay off a debt** to her. Every coin earned either pays down the debt or buys an upgrade from the Goose. Paying the last coin wins the cook their freedom. |
| **Setting** | ✅ A giant-scale inn with a restaurant inside it. Each chapter opens a new area of the inn (kitchen, cellar, restaurant, guest floors, rooftop smokehouse). |
| **Structure** | ✅ Level-based shifts: handcrafted areas of the inn played as short timed shifts, scored with stars |
| **Core loop** (one line) | ✅ Read a giant's order → haul giant ingredients → slice, cook and assemble at oversized stations → serve before the giant's hunger runs out → earn pay and stars → pay down the debt to the Golden Goose (which opens new areas of the inn) or buy her upgrades |
| **Movement** | ✅ Fast, fluid, Titanfall-style first-person movement: sprint, slide, wall-run, double jump and a freely usable grappling hook, built for crossing a giant-scale inn |
| **Design pillars** | ✅ 1. **Scale as an Obstacle** · 2. **Simple Cooking, Physical Comedy** · 3. **The Pressure is On** · 4. **Movement is the Joy** (defined in [2.2](#22-design-pillars)) |
| **Unique selling points** | ✅ Ingredients bigger than you, handled physically in first person · Hungry giants as the timer and the threat · Team-lifting feast-sized food in online co-op · Titanfall-style movement through a giant's inn |
| **Target audience** | ✅ Friend groups who play co-op chaos games (*Overcooked*, *PlateUp!*, *Lethal Company*), co-op streamers, and solo players who like cooking and time-management games. Ages 13+. |
| **Session length** | ✅ One shift is 4–6 minutes; a typical sitting is 30–60 minutes |
| **Total game length** | ✅ About 5–7 hours to finish the campaign; 12–15 hours for every star |
| **Tone / mood** | ✅ Dark fairy tale: Grimm-style menace, eerie giants and real dread, played with gallows humour. Bloodless. |
| **Art style** | ✅ 3D, hi-res / smooth. Storybook look: painterly textures, exaggerated proportions, candle- and fire-lit stone kitchens. |
| **Platform** | ✅ Windows PC on Steam, **Steam Deck Verified** target |
| **Engine** | ✅ Godot 4.7, Forward+, Jolt Physics |
| **Performance** | ✅ 60 FPS on Steam Deck at 1280×800 |
| **Business model** | ✅ Premium, full 1.0 release. Planned price $14.99 (confirmed by 25 Oct 2027). |
| **Release** | ✅ Week of 8 November 2027, demo in Steam Next Fest October 2027 |

### Elevator pitch (long form)

✅ (Zach's pitch)

Bite Sized is a frantic, storybook cooking game where you play as an ordinary-sized human running a kitchen for colossal giants. Race against the clock to prepare feast-sized orders, heaving boulder-sized tomatoes into a guillotine slicer and dragging car-sized slices of sourdough into a roaring hearth. Keep the orders flying and your mistakes low, because if these hungry giants run out of food, you're on the menu.

✅ Co-op line for the store page: *Cook alone, or bring up to three friends online to haul, slice and serve together, because some ingredients take more than one pair of hands.*

**Steam short description** (300 characters max, ✅): *Cook for colossal giants in a frantic first-person kitchen. Heave boulder-sized tomatoes, drag car-sized bread into the hearth and keep the feast coming, alone or with friends online. If the giants go hungry, you're on the menu.*

### Concept risks to know now

- **Online co-op is the biggest scope item.** Syncing physics-driven giant ingredients across the network is one of the hardest things in multiplayer games. Prototype it in pre-production (by end of January 2027), before the rest of the game depends on it. See [19.5 Risks](#195-risks).
- **Fast first-person movement** (sliding, wall-running, grappling) raises the motion-sickness risk. Comfort options are needed from the first prototype: field-of-view slider, head-bob, camera-shake and motion-blur toggles. These also count for the Steam Deck.
- **Movement has to be great, not just good.** It's now a pillar, and Titanfall's movement is the benchmark players will compare against. Prototype it first and keep tuning it all through production.
- **Dark fairy tale** likely means a teen rating (around PEGI 12 / ESRB T). Keep threat and fail animations bloodless, and answer the Steam content survey to match.

---

## 2. Vision

### 2.1 High concept

*Guide: one paragraph describing the fantasy and the feeling of the game. What does the player get to be or do that they can't elsewhere?*

✅ You are the smallest thing in the room, and the giants' dinner depends on you. Deep in a storybook world where giants rule, a human cook keeps a kitchen built for colossal appetites running: ingredients the size of boulders, knives like drawbridges, ovens you could walk into. Every dish is a feat of hauling, shoving and launching, done with your own two hands in first person while a hungry giant looms overhead, banging the table and watching. And the cook isn't here by choice: they owe a debt to the Golden Goose who runs the inn, and every shift is another step toward paying it off and walking out free. The fantasy is being the underdog who pulls off the impossible: a feast-sized meal served just in time, by someone barely taller than the plate. The feeling is a mix of panic and pride, with plenty of laughs when a runaway cheese wheel flattens a teammate.

### 2.2 Design pillars

*Guide: 3–5 short phrases that define what the game is at its core. Every feature must support at least one pillar; if it supports none, cut it. Write what each pillar does and doesn't mean, so it can settle arguments.*

✅ Approved 30 Nov 2026. Pillars and their meaning written by Zach. Pillar 4 added and pillar 2 reworded on 30 Nov 2026 for the Titanfall-style movement. The wording of both was approved the same day.

| Pillar | This means… | This does NOT mean… |
|---|---|---|
| 1. **Scale as an Obstacle** | Ingredients and tools aren't just items; they are heavy physics objects and terrain. A dropped cabbage blocks a doorway, a fallen loaf becomes a ramp, and the kitchen layout itself is shaped by giant-sized things. | Inventory slots or items that snap into your hands. Also not realistic simulation: weight is exaggerated to be fun to move, never tedious. |
| 2. **Simple Cooking, Physical Comedy** | Cooking uses basic inputs: grab, push, pull, throw, activate lever. The challenge and the laughs come from momentum, weight and chaotic kitchen contraptions (guillotines, catapults). The game's skill depth lives in movement (pillar 4), not in cooking controls. | Complex cooking controls, combos or precise aiming. If a cooking task needs a new button, it should become a contraption instead. |
| 3. **The Pressure is On** | The customer isn't a UI ticket icon on the screen; it's a looming, animated giant banging on the table, casting shadows and drooling over the kitchen. Its hunger is the timer. | Unreadable orders. What each giant wants and how long you have must still be clear at a glance, including on the Steam Deck's small screen: called out by the boss, the Golden Goose, and then kept visible in the world (her magic chalkboard, which appears in several places at once, and the giant pointing), with subtitles and an optional HUD as accessibility settings. |
| 4. **Movement is the Joy** | Getting around the giants' inn is the most fun thing in the game. Fast, fluid, Titanfall-style movement (sprint, slide, wall-run, double jump, a freely usable grappling hook) through spaces built at giant scale: table legs to wall-run, rafters to swing from, spilled food to slide over. Skill shows in how fast and stylishly you cross the room. | Movement that ignores weight: an empty-handed cook flies, while a cook dragging a boulder-sized tomato is slow (pillar 1). Also not hard to start: basic movement is easy, and mastery comes from chaining moves together. |

How the other decisions fit the pillars:
- **Online co-op** is supported by pillars 2 and 4: more cooks means more momentum, more collisions and more showing off. Solo must still be fully playable.
- **The dark fairy-tale tone** is carried by pillar 3: the giant is the menace.

### 2.3 Player experience goals

*Guide: the emotions and experiences the game should create, written from the player's side. These are the "aesthetics" in the MDA framework (Mechanics → Dynamics → Aesthetics). Decide these first, then design the mechanics to produce them. Rank the most important ones.*

✅ Approved 30 Nov 2026. Ranked: 1 matters most.

| Rank | Experience (MDA aesthetic) | Wanted? | How the game delivers it |
|---|---|---|---|
| 1 | **Challenge**: game as obstacle course / mastery | **Core** | Timed shifts, several hungry giants at once, star scores to chase. Mastery is chaining movement to cross the inn fast, moving heavy things efficiently and using contraptions well. |
| 2 | **Sensation**: game as sense-pleasure | **Core** | The speed and flow of sliding, wall-running and grappling through a giant inn; the weight and momentum of giant ingredients; the thunk of the guillotine, the roar of the hearth, giants shaking the room. Strong feedback ("juice") on every move, push, throw and lever. |
| 3 | **Fellowship**: game as social framework | **Core** | Online co-op: team lifts, shouted plans, accidents caused by friends. Built to be fun to watch on streams. |
| 4 | **Fantasy**: game as make-believe | **Strong** | Being a tiny human in a giant's kitchen, shown through first-person scale. |
| 5 | **Narrative**: game as drama | **Light** | Storybook framing between areas of the inn: how the cook came to owe the Golden Goose, who the giants are, and the road to paying off the debt. No dialogue during shifts beyond the Goose's calls. |
| 6 | **Discovery**: game as uncharted territory | **Light** | Each new area of the inn reveals a new contraption, giant or route to learn. |
| – | **Expression**: game as self-discovery | Not a goal | Players improvise physics solutions, but there's no customisation or building. |
| – | **Submission**: game as relaxing pastime | **No** | The game is frantic by design. Difficulty options can soften it, but it's never meant to be relaxing. |

✅ **One-sentence player experience goal:** *"The player should feel the panic and triumph of a tiny cook barely keeping a giant fed, when a half-dropped, feast-sized dish lands on the table just as the giant's patience snaps."*

### 2.4 Unique selling points

*Guide: 2–4 points that are genuinely different from comparable games. "You fight monsters" or "your character gets stronger" are not USPs, because nearly every game has them. A good test: could this point sell the game in a 5-second gif?*

✅ Approved 30 Nov 2026.

1. **You're the small one.** Ingredients bigger than you (boulder tomatoes, car-sized bread) are heaved, dragged and rolled in first person into giant contraptions like a guillotine slicer and a roaring hearth. *Gif test: a tiny cook shoving a tomato the size of a boulder into a guillotine.*
2. **The customers are the threat.** Giants are the timer: their growing hunger is shown on them, not just a bar. Let it run out and a giant comes for the cook.
3. **Feast-sized co-op.** Some loads need two or more cooks, so online co-op turns into shouting "lift on three!".
4. **Fly through a giant's inn.** Titanfall-style sliding, wall-running and grappling across rooms built for giants. *Gif test: a cook grapples off a giant's tankard, wall-runs a table leg and slides under the giant's plate to drop a loaf on it.*

### 2.5 What this game is NOT

*Guide: anti-goals. Listing what's out of scope protects the schedule.*

✅ Approved 30 Nov 2026. Each one protects the November 2027 launch.

- **Not a cooking simulator.** No real recipes, measuring or slow prep. Cooking is hauling, processing and serving.
- **No inventory, crafting or menus during a shift.** Everything happens with your hands, in the world (pillars 1 and 2).
- **Not horror.** No gore and no jump scares. Dread comes from the giants' presence, not shocks (pillar 3).
- **No fighting the giants.** The cook can't attack or defeat them. The only way to win is to feed them.
- **Not open world.** Shifts are picked from a map of the inn (a menu), and there's no free exploring between shifts.
- **No procedurally generated kitchens.** Every area of the inn is handcrafted.
- **No grinding.** The debt can be paid off by playing the campaign normally. Replaying shifts speeds things up, but is never required to reach the ending.
- **No online play with strangers at launch.** Co-op is with friends through Steam invites. No public matchmaking, no PvP.
- **No local split-screen.** First-person co-op is online only. Steam Remote Play Together can cover couch play.
- **No live service.** No microtransactions, battle pass or always-online requirement. Solo play works offline.

---

## 3. Target audience and market

### 3.1 Player profile

✅ Approved 30 Nov 2026.

| Field | Answer |
|---|---|
| Primary audience | Friend groups of 2–4 on PC who play online co-op chaos games together (*Lethal Company*, *R.E.P.O.*, *Overcooked*), usually on a Discord call. Roughly ages 16–30. Co-op streamers and YouTubers are part of this group and the main way the game will be discovered. |
| Secondary audience | Solo players of cooking and time-management games who want something stranger; fans of dark storybook worlds (*Little Nightmares*); Steam Deck players playing solo shifts. |
| Age rating target | Teen: around ESRB T / PEGI 12 (fantasy menace and peril, no blood). Answer the Steam content survey to match. |
| Experience level | Both: four simple inputs make it easy to pick up for newcomers, and three-starring every shift challenges genre veterans. |
| Play context | Evening online sessions with friends on PC, 1–2 hours. Short solo sessions on the Steam Deck: one to three shifts. |
| Player motivations | 1. Laughing with friends (social chaos) · 2. Mastery (beating star scores) · 3. Completion (every star, achievements) |

### 3.2 Comparable games

✅ Approved 30 Nov 2026. Data as of 30 Nov 2026: price and release from the Steam store (US, full price); review counts and ownership from SteamSpy, which are approximate.

| Game | Year | Price | Steam reviews | What we take from it | How we differ |
|---|---|---|---|---|---|
| *Overcooked! 2* | 2018 | $24.99 | ~63,000, 91% positive | Short timed shifts, star scores, kitchen hazards, "lift on three" co-op chaos | First person instead of top-down; ingredients are heavy physics objects, not icons; customers are a visible threat |
| *PlateUp!* | 2022 | $19.99 | ~19,500, 94% | Cooking co-op that also works solo; strong replay hook | Handcrafted kitchens, not procedural; no restaurant building or management between shifts |
| *R.E.P.O.* | 2025 | $9.99 | ~358,000, 96% | First-person co-op physics hauling of heavy objects, with monsters as the threat. Physics comedy made it a streaming hit. | Cooking and serving instead of scavenging; storybook fantasy instead of horror; a structured campaign with star scores |
| *Lethal Company* | 2023 | $9.99 | ~412,000, 97% | Online co-op with friends, real dread played for laughs, a low price that friend groups buy together | Not horror and not procedural; the threat is the customer you have to feed, not a monster you run from |
| *Little Nightmares II* | 2021 | $29.99 | ~51,000, 93% | Dark storybook tone, a small human dwarfed by grotesque giants, menace without gore | Fast co-op cooking game, not a slow single-player puzzle-platformer |
| *Human: Fall Flat* | 2016 | $19.99 | ~177,000, 95% | Simple controls plus wobbly physics equals comedy; huge on YouTube | Timed cooking goals instead of puzzles; first person; the giants supply the pressure |

What the comparables show:
- **Online co-op plus physics comedy is very strong on Steam right now.** *R.E.P.O.* and *Lethal Company* each have over 350,000 reviews, mostly from friend groups and streamers.
- **Successful co-op games are often cheap ($9.99)**, because each friend in a group has to buy a copy. Weigh this when setting the price (board task due 25 Oct 2027).
- **These are the genre's biggest hits, not typical results.** Use them for what players expect, not for sales forecasts.

### 3.3 Market positioning

✅ Cooking co-op games are top-down and cute (*Overcooked*, *PlateUp!*). The first-person physics co-op hits (*R.E.P.O.*, *Lethal Company*) are horror games about scavenging. Bite Sized sits in the gap between them: the clear goals and star-score structure of a cooking game, the first-person physics comedy that friend groups and streamers love, and a dark storybook look that stands out in screenshots. The hook works in a five-second clip, because a tiny cook shoving a boulder-sized tomato into a guillotine while a giant drools overhead needs no explanation. Players of *Overcooked* get a fresh perspective on a genre they know. Players of *R.E.P.O.* get the same chaos with a new goal and no horror.

Price: the comparables sell for $9.99–$29.99. Bite Sized's expected range is **$9.99–$19.99**, decided by 25 Oct 2027.

### 3.4 Draft Steam tags

✅ Approved 30 Nov 2026. In priority order, because the first tags matter most for discovery. All are taken from the comparables' tags. Check each one against the Steamworks tag list when setting up the store page.

1. Cooking
2. Online Co-Op
3. Physics
4. First-Person
5. Funny
6. Co-op
7. Time Management
8. Dark Comedy
9. Dark Fantasy
10. Multiplayer
11. Singleplayer
12. Comedy
13. Action
14. Atmospheric
15. Stylized
16. 3D
17. Fantasy
18. Indie

Two of Steam's 20 tag slots are left free for later, for example a tag players commonly apply after launch.

---

## 4. Gameplay overview

✅ Approved 30 Nov 2026.

### 4.1 Player verbs

*Guide: the main actions the player performs, as single verbs (run, jump, dash, shoot, grab, build, talk, sneak…). These become the Input Map actions and drive almost every other system.*

Two kinds of verbs:
- **Movement verbs** are deep and fast, Titanfall-style (pillar 4). This is where the skill ceiling is.
- **Cooking verbs** stay few and simple (pillar 2). If a cooking task seems to need a new verb, make it a contraption instead.

**Movement**

| Verb | Frequency | Notes |
|---|---|---|
| **Move** | Constant | Fast run. Looking up at the giants mid-run is part of the show. |
| **Look** | Constant | First-person camera. |
| **Sprint** | Constant | Faster run (toggle). An "auto-sprint" setting removes the button, which helps on the Steam Deck. |
| **Slide** | Often | Crouch while sprinting. Keeps momentum, goes faster downhill and on greased floors, and can be chained into a jump (slide-hop) to keep speed. Slide under tables, chairs and giants' feet. |
| **Jump / double jump** | Constant | A second jump in mid-air, which can change direction. Spilled food is terrain to vault over (pillar 1). |
| **Wall-run** | Often | Automatic when jumping along a wall: inn walls, giant table legs, shelves, barrels. Jump off to chain into the next wall or a grapple. |
| **Grapple** | Constant | A grappling hook, **free to use**: no cooldown and no ammo, one hook out at a time. Hooks onto any surface in range (range tuned in prototyping) to swing, reel in or fling yourself. Yanks **light** ingredients to you, but can't haul heavy ones (pillar 1). |

**Cooking**

| Verb | Frequency | Notes |
|---|---|---|
| **Grab** (hold) | Constant | Hold to grip an ingredient or tool, then push, pull or drag it by moving. Small items are lifted; big ones are dragged or rolled. Nothing snaps into your hands (pillar 1). |
| **Throw** | Often | Release a held item with force: toss small food onto a plate (including in mid-air, mid-slide or mid-swing), or shove a big one down a ramp or into a contraption. |
| **Activate** | Often | Pull a lever, turn a crank, hit a button: drop the guillotine, fire the catapult, open the hearth. |
| **Ping** | Often (co-op) | Point at something to mark it for teammates ("this one!"). Also useful solo to mark your next target. |

**Weight changes how you move** (pillars 1 and 4 together):

| Carrying | Movement allowed |
|---|---|
| Nothing | Everything at full speed |
| A small item (bread roll, onion) | Everything; throw it mid-move |
| A heavy item (boulder tomato, cheese wheel) | Slow walk only. No sprint, double jump, wall-run or grapple. It can slide downhill or on greased floors. |
| A heavy item with teammates | Faster together, still on the ground |

### 4.1.1 Shift boosts

✅ Decided 30 Nov 2026: boosts are gathered during a shift and last for that shift. Details approved the same day.

A boost **costs time, never currency**. Getting it means a detour away from cooking while the giants get hungrier. In return, it helps **the whole team** for the rest of the shift.

| Boost | How to get it | Effect (rest of the shift) |
|---|---|---|
| **Lard run** (sliding) | Fetch a barrel of lard from somewhere off the main route (cellar, larder, top of a shelf) and smash it in the kitchen to grease the floors | The whole team's slides are faster and longer, and heavy ingredients slide too. Takes about 30–60 seconds away from orders. |
| More boosts | TBD | Only sliding is confirmed. Any new boost must follow the same rule: costs time, helps the team, lasts one shift. |

Deciding *when* to go for the lard (early, when it's safe, or late, when it's needed most) is the tactical layer of a shift.

Shift boosts are separate from **the Goose's upgrades** (4.4 and [9](#9-progression-rewards-and-economy)), which are permanent and bought with money between shifts.

### 4.2 Core loop (seconds)

*Guide: the sequence the player repeats most of the time. It must be fun on its own, with placeholder art, before anything else gets built. Test: is the 30-second loop of action → feedback → reward → repeat enjoyable?*

```mermaid
flowchart LR
    A[The Golden Goose calls out a giant's order] --> B[Race to the ingredient: sprint, slide, wall-run, grapple]
    B --> C[Grab it and haul it back]
    C --> D[Process it in a contraption: slice, cook, launch]
    D --> E[Haul or throw it onto the giant's platter]
    E --> F[Giant eats: hunger drops, pay and tips]
    F --> G[The Goose reacts: praise, scolding, next order]
    G --> A
```

#### The boss: the Golden Goose

✅ Decided 30 Nov 2026: the cook's boss is **the Golden Goose**. She tells the cook each giant's order and keeps them updated on its status. The cook works for her to **pay off a debt** they owe her; she pays the cook's wages and sells upgrades. Details approved the same day.

The Golden Goose runs the inn's restaurant from her perch at the door. She is the voice of every shift. Her lines are **direct**: clear information, not snark or jokes. Her personality will be explored during development.

| When | What the Goose does |
|---|---|
| A new order comes in | Calls out which giant wants what |
| An order is running late | Warns that the giant is getting hungry |
| A giant is about to chase | Gives the last warning before "you're on the menu", then calls out who it's after |
| A dish is served | Says whether it was good or what went wrong |
| A shift boost is worth getting | Says where it is |
| The shift ends | Gives the result: stars, then the cook's pay |
| Between shifts | Takes debt payments and offers her upgrades for sale |

**Readability rules** (pillar 3: the order is never a ticket icon on the screen):
- **The Goose's call is the order.** The giant's body still shows the hunger: drooling, banging, glaring.
- **The order stays visible in the world after the call.** The Goose chalks it onto her **magic chalkboard**, which appears in several places at once: by her perch at the door, in the kitchen, and along the routes to the ingredients. Whatever she writes shows up on every copy at the same moment. The giant also points at what it wants. A cook who missed the call can look it up wherever they are, mid-run.
- **Subtitles are always available** for the Goose's lines, with an optional on-screen order list as an accessibility setting.
- **Short calls,** so several orders can overlap without the Goose talking over herself.

**Voice:** use expressive honks and gibberish with subtitles (*Animal Crossing*-style) rather than full voice acting. This is cheaper, has no translation cost for voice, and works in every launch language.

Ingredients are spread around the inn (larder shelves, cellar, hanging from rafters), so getting to them is a movement challenge: the fast, empty-handed run out is the fun part (pillar 4), and the heavy haul back is the hard part (pillar 1). Light ingredients can be grappled straight to you. The cook then processes the ingredient in a contraption. For example, roll a tomato under the guillotine and pull the lever, or shove a loaf into the hearth and pull it out before it burns. Some dishes combine two prepared ingredients on the platter. Serving fast keeps the giant's hunger down and earns tips on top of the dish's pay. Mistakes cost pay and time: burnt food, the wrong dish, food dropped on the floor. Within a minute, several orders and giants overlap, so the loop becomes juggling.

### 4.3 Session loop (minutes)

*Guide: what a single level, run, mission or sitting looks like from start to finish.*

```mermaid
flowchart LR
    S[Pick a shift on the inn map] --> I[Giants arrive: 5-second intro]
    I --> P[4–6 minute shift: core loop under rising pressure]
    P --> E[Shift ends: the timer runs out, or too many cooks get grabbed]
    E --> R[Result: 0–3 stars and the shift's pay]
    R --> D[Between shifts: pay down the debt or buy the Goose's upgrades]
    D --> S
```

A shift starts with the giants stomping in and taking their seats. Orders begin slowly, then speed up and overlap. Somewhere in the area there's a shift boost (4.1.1), and the team decides when it's worth the detour. Each area adds an event partway through, such as a second giant arriving or the hearth flaring. The shift ends when its timer runs out. Its earnings (dishes served plus speed tips, minus mistakes) decide the stars, and more stars mean a pay bonus. Between shifts, at the Goose's perch, the cook decides what to do with the money: pay down the debt or buy an upgrade. A failed shift restarts in seconds.

### 4.4 Meta loop (hours)

*Guide: what keeps players coming back across sessions: unlocks, story, upgrades, new areas, mastery, collectibles.*

- **One giant inn:** the game takes place in an enormous giants' inn with a restaurant inside it. Each chapter opens a new area of the inn, with its own giants, contraptions, hazards and movement routes. Areas: **kitchen → cellar and larder → restaurant → guest floors → rooftop smokehouse**. On the guest floors, orders become **room service**: dishes are hauled up stairwells, through rafters and along corridors to giant guests in their rooms, which is the biggest movement challenge. The draft scope is about 5 areas with 4–5 shifts each, confirmed in [19.2](#192-content-scope). Areas share art (one inn), which saves production time.
- **The debt** (✅ decided 30 Nov 2026): the cook owes the Golden Goose. **Debt payments open new areas**: paying off each chunk earns her trust and the next area of the inn. Paying the **last coin** wins freedom and ends the campaign. After that, players can keep playing shifts for stars.
- **Spend or pay?** Every coin is a choice. Pay the debt to move on, or buy one of the Goose's upgrades to earn faster later. That's the long-term decision of the game.
- **The Goose's upgrades** (see [9](#9-progression-rewards-and-economy)): permanent improvements bought between shifts. Longer grapple range, longer slides, a stronger grip for hauling heavy food faster, sharper or faster contraptions.
- **Story pages:** a short illustrated storybook page between areas tells how the cook ended up in debt, who the giants are, and the road to freedom (narrative is "light").
- **Mastery:** going back for 3 stars on every shift, with friends or solo. Better stars mean better pay.
- **Light cosmetics (could-have):** cook hats and aprons bought from the Goose, mainly so co-op players can tell each other apart.

### 4.5 Goals and objectives

| Layer | Goal |
|---|---|
| Moment-to-moment | Get the next ingredient to the right contraption, and the right dish to the right giant, before its hunger runs out |
| Per level / session | Survive the shift, earn as much pay as possible and get 1–3 stars |
| Between shifts | Choose between paying down the debt and buying an upgrade |
| Whole game | **Pay off the debt to the Golden Goose and win freedom**, opening every area of the inn on the way |
| Optional / completionist | 3 stars on every shift, every upgrade, plus achievements such as paying off the debt, serving a giant in under 10 seconds, finishing a shift with no grabs, crossing the restaurant without touching the floor, or launching a dish across the kitchen by catapult |

### 4.6 Win, lose and failure states

*Guide: how does the player fail, what does failure cost them, and how fast do they get back into play? Fast retries suit skill-based games.*

**"You're on the menu":** each giant has a hunger level, shown on the giant itself (drooling, banging the table, glaring down). If it peaks, the giant leaves its seat and **chases a cook through the inn**. The cook can parkour away from its grabs (sprint, slide under furniture, wall-run, grapple out of reach). The chase lasts until the giant **catches a cook** or **food is served to its platter** (✅ updated 30 Nov 2026, see 7.2).

| Situation | What happens | Cost to player | Time to retry |
|---|---|---|---|
| Wrong, burnt or dropped dish | The giant rejects it (spits it out, or it splats on the floor and becomes an obstacle) | Lost pay for that dish, and lost time | None: keep playing |
| A giant's hunger peaks | **The chase:** the giant stomps after the nearest cook, grabbing at them. Serving food to its platter ends the chase; the giant sits back down and eats. | None if the cooks escape: only the time and the panic | None: keep playing |
| A chasing giant catches a cook | The giant dangles the cook over its mouth: a dark storybook moment, bloodless. The cook escapes after a few seconds (dropped down a chute back into the kitchen). The giant's hunger resets partway and it returns to its seat. | One of the shift's **3 grabs** used; the cook is out of play for about 10 seconds; the Goose docks some pay | Back in about 10 seconds |
| Third grab in a shift | **Shift failed.** Short dark storybook ending: the giants close in, then the page turns. | No stars and **no pay** for the shift. The debt never grows, so failing only costs time. | Instant restart: one button, under 5 seconds |
| Timer runs out | **Shift complete**: stars and pay | – | – |

In co-op, one cook leads the giant on a chase while teammates rush the dish to its platter, and a grabbed cook is out for a moment while teammates scramble. That's tension, and good for clips. Solo, the cook has to escape and serve at the same time.

### 4.7 Game modes

| Mode | Description | In demo? | At launch? |
|---|---|---|---|
| Campaign (solo) | Every area and shift, played alone. Tuned so solo is fully winnable: contraptions such as carts, ramps and pulleys stand in for a second pair of hands. | ✅ First area, the kitchen (3 shifts) | ✅ |
| Campaign (online co-op) | The same campaign with 2–4 friends through Steam invites. Orders and giants scale to the number of cooks. **The group works toward a unique group debt for that run** (✅ decided 30 Nov 2026): a co-op run is its own campaign, with its own debt, shared purse and progress, separate from each player's solo campaign. Details: the host's game stores the run (synced with Steam Cloud); the debt is the same for every group size, and shift pay is balanced so any number of cooks earns about the same; the run continues with whichever friends join, as long as the host is there; spending at the Goose's perch is proposed by any cook and confirmed by the host. | ✅ If the netcode is solid by the vertical slice (31 May 2027); otherwise solo only. Final call 30 Jun 2027. | ✅ |
| Tutorial | The first shifts double as the tutorial: one giant, one contraption, every verb taught by doing. Movement is taught first, on a route through the kitchen that is fun to repeat. | ✅ | ✅ |

No separate endless or versus mode (see anti-goals).

### 4.8 Difficulty

| Field | Answer |
|---|---|
| Difficulty philosophy | One designed difficulty. Stars are the skill ladder: 1 star is achievable for most players, 3 stars is for masters. Assist options make it easier without a separate "easy mode". |
| Difficulty curve | Each area introduces one new contraption, hazard or movement challenge (e.g. rafters to grapple across), teaches it in its first shift, then combines it with earlier ones. Within an area, later shifts add more giants and faster hunger. Movement mastery makes shifts easier, so skilled movers earn 3 stars sooner. The Goose's upgrades are a soft difficulty option: players who struggle can buy help, at the cost of paying the debt later. |
| Difficulty options | Slower hunger · more grabs allowed per shift · "storybook mode" where giants never chase or grab · slower chasing giants · optional on-screen order HUD (pillar 3's accessibility setting) · auto-sprint · grapple aim assist. Comfort: FOV slider, camera shake and head-bob off, motion blur off. Co-op scales with player count. See [Accessibility](#16-accessibility). |

---

## 5. Player character

✅ Approved 30 Nov 2026. All numbers are **starting values for the movement prototype**, to be tuned by feel and then written back here.

| Field | Answer |
|---|---|
| Name / identity | **The Cook**: an ordinary human working off a debt to the Golden Goose. Unnamed, so players can see themselves in the role, and in co-op every player is "a cook". |
| Fantasy / role | The underdog: the smallest person in the inn, keeping colossal giants fed and moving faster than anything else in the building. |
| Personality | Silent (first person). Personality comes through the hands: gripping, straining, a thumbs-up to a teammate. |
| Visual description | A human in a patched work shirt and an oversized, much-mended apron. Only the hands and forearms are seen in first person: bandaged knuckles, rolled sleeves, and the **grapple** on one wrist, a kitchen meat hook on a rope wound around a small crank. Co-op players see each other in full, told apart by hats and aprons. |
| Size and scale | **Human: about 1.75 m tall. The giants and their world are about 15 times bigger.** That makes a giant about 26 m tall, a dining table top about 11 m off the floor, a tomato about 1.2 m across (boulder-sized) and a slice of sourdough about 4.5 m long (car-sized), which matches the pitch. Every level is built from these numbers. |

### 5.1 Movement

*Guide: write down the real numbers once they're tuned in the prototype, since levels are built around them.*

Movement is pillar 4: it must feel fast, responsive and fun to chain. The numbers below are a starting point.

| Property | Starting value | Notes |
|---|---|---|
| Run speed | 7 m/s | Default ground speed, empty-handed |
| Sprint speed | 10 m/s | Toggle, or always on with auto-sprint |
| Acceleration / deceleration | Full speed in about 0.15 s; stop in about 0.1 s | Snappy on the ground; momentum is kept in the air and while sliding |
| Slide | Starts at about 13 m/s, slows over about 1 s | Faster downhill. Lard (shift boost) and the waxed-boots upgrade make slides longer and faster. |
| Slide-hop | Jumping out of a slide keeps its speed | The key skill move for keeping momentum |
| Jump height | About 1.5 m | Clears a fallen tomato (1.2 m) |
| Double jump | About +1.2 m, can change direction | One per airtime, refreshed on landing, wall-running or grappling |
| Air control | Medium: steer in the air without stopping dead | Tune to feel close to Titanfall 2 |
| Wall-run | Up to about 1.8 s at about 11 m/s, with slight downward drift | Starts automatically when jumping along a wall at speed |
| Grapple | Range about 35 m; reels in at about 20 m/s; swing when released at the right moment | Reaches a giant's tabletop (11 m up) from across a room. No cooldown. The longer-hook and quick-reel upgrades raise range and speed. |
| Forgiveness | About 0.1 s coyote time (jump just after leaving a ledge); about 0.1 s jump buffer | Makes fast movement feel fair |

**Weight** (from 4.1):

| Carrying | Speed | Moves allowed |
|---|---|---|
| Nothing | Full | Everything |
| Small item | Full | Everything; throw mid-move |
| Heavy item, alone | About 2.5 m/s walk | Walk only; slides on slopes and greased floors. The strong-grip upgrade makes it faster. |
| Heavy item, with teammates | About 4 m/s | Ground only |

### 5.2 Camera

| Property | Value |
|---|---|
| Camera type | First person, eye height about 1.6 m. The hands and grapple are drawn separately, so they never clip into walls or giant food. |
| Field of view | Default 90° horizontal, slider from 70° to 120° (see [Accessibility](#16-accessibility)). A small FOV widening at high speed adds a sense of speed, and can be turned off. |
| Movement feel | Slight camera tilt during wall-runs, small landing dip, light head-bob. Each one can be turned off (comfort settings). |
| Collision handling | Not needed in first person. The camera stays in the cook's head, and a small near clipping distance stops walls cutting into view. |
| Player control | Mouse: raw input, adjustable sensitivity. Gamepad: separate sensitivity, a response curve and an option to aim faster at the edge of the stick. Invert Y for both. Optional gamepad aim assist that gently pulls toward grapple points. Steam Deck: gyro aiming through Steam Input. |

### 5.3 Health, stats and states

There is **no health bar**. The cook can't be hurt; the only danger is being chased and grabbed by a hungry giant (4.6, 7.2).

| Stat / state | Range / values | Notes |
|---|---|---|
| Free | Full movement | Default state |
| Carrying (small) | Full movement | One small item at a time |
| Hauling (heavy) | Slow walk, ground only | Ends when the item is let go of |
| Team-hauling | Faster walk, ground only | Two or more cooks gripping the same heavy item |
| Greased | Faster, longer slides | For the rest of the shift, after a lard run |
| Chased | Full movement | A hungry giant is after this cook (7.2). Shown clearly: the giant's shadow, its footsteps, the Goose's call. |
| Grabbed | Out of play for about 10 s | The giant dangles the cook, who then drops back into the kitchen through a chute. In co-op, the cook watches teammates while out. |
| Upgrades | Permanent changes to grapple range, reel speed, slide, grip and contraptions | Bought from the Goose (9.1). They change the starting values above. |

---

## 6. Abilities

✅ Approved 30 Nov 2026. Interactions marked *(to test)* are ideas for the movement prototype, not commitments.

*Guide: every ability the player (or enemies) can use. Each one should support a pillar and have a clear counter or limit. The "Data" column names the `resources/` file that will hold its tuning values, so balance lives in data rather than code.*

Every verb in 4.1 is an ability, and **all of them are available from the start** (9.1). Upgrades improve them; nothing core is bought or unlocked. The input action names follow the conventions (`snake_case` verbs) and become the Input Map. Every action gets a keyboard/mouse and a gamepad binding (Steam Deck).

**Movement** (pillar 4)

| Ability | Unlocked when | Input action | Effect | Limits (cooldown / cost / charges) | Supports pillar | Data |
|---|---|---|---|---|---|---|
| Move | Start | `move_forward`, `move_back`, `move_left`, `move_right` | Fast run (7 m/s) | Slowed by weight (5.1) | 4 | `resources/abilities/movement.tres` |
| Look | Start | `look_up`, `look_down`, `look_left`, `look_right` (gamepad); mouse motion | First-person camera | Sensitivity and comfort settings (5.2) | 4 | `resources/abilities/movement.tres` |
| Sprint | Start | `sprint` | Faster run (10 m/s). Toggle, or always on with auto-sprint | Not while hauling something heavy | 4 | `resources/abilities/movement.tres` |
| Slide | Start | `slide` | Crouch while sprinting: a burst to about 13 m/s that slows over about 1 s. Faster downhill and on greased floors | Needs sprint speed to start; not while hauling | 4 | `resources/abilities/slide.tres` |
| Jump / double jump | Start | `jump` | Jump about 1.5 m, plus a second jump of about 1.2 m that can change direction. Jumping out of a slide keeps its speed (slide-hop) | One double jump per airtime, refreshed on landing, wall-running or grappling | 4, 1 | `resources/abilities/jump.tres` |
| Wall-run | Start | None (automatic when jumping along a wall at speed); `jump` to leave | Run along walls, table legs, shelves and barrels at about 11 m/s | Up to about 1.8 s per wall, with slight downward drift; can't run the same wall twice in a row without landing | 4, 1 | `resources/abilities/wall_run.tres` |
| Grapple | Start | `grapple` (hold to stay hooked, release to let go) | Fire the meat hook at any surface within about 35 m, then reel in (about 20 m/s) or swing. Hooking a light ingredient yanks it to the cook's hand | **No cooldown, no ammo.** One hook out at a time. Can't move heavy ingredients. Not while hauling | 4, 1 | `resources/abilities/grapple.tres` |

**Cooking** (pillars 1 and 2)

| Ability | Unlocked when | Input action | Effect | Limits (cooldown / cost / charges) | Supports pillar | Data |
|---|---|---|---|---|---|---|
| Grab | Start | `grab` (hold) | Grip what the cook is looking at within reach (about 2 m). Small items are lifted; heavy ones are dragged, pushed or rolled by moving | One item at a time. Heavy items: slow walk only (about 2.5 m/s alone, about 4 m/s with teammates) | 1, 2 | `resources/abilities/grab.tres` |
| Throw | Start | `throw` (hold to charge, release to throw) | Throw a small item along a shown arc, also mid-air, mid-slide or mid-swing. With a heavy item, a hard shove instead | Range set by the charge. Heavy items only travel a few metres unless there is a slope or grease | 1, 2 | `resources/abilities/throw.tres` |
| Activate | Start | `activate` | Pull a lever, turn a crank or hit a button on a contraption (guillotine, hearth, catapult) | Must be in reach. Each contraption has its own reset time | 2 | `resources/contraptions/….tres` (one per contraption) |
| Ping | Start | `ping` | Mark an ingredient, contraption, grapple point or giant for teammates; the Goose's chalkboard style marker shows for a few seconds | No limit, but a new ping replaces the cook's last one | 2, 3 | `resources/abilities/ping.tres` |

**Shift boosts and upgrades** (they change the abilities above)

| Ability | Unlocked when | Input action | Effect | Limits (cooldown / cost / charges) | Supports pillar | Data |
|---|---|---|---|---|---|---|
| Greased (lard run) | Once per shift, after a lard barrel is smashed in the kitchen (4.1.1) | None (passive) | The whole team's slides are faster and longer, and heavy ingredients slide too | Costs about 30–60 s away from orders; lasts the rest of the shift | 4, 3 | `resources/boosts/lard.tres` |
| The Goose's upgrades | Bought between shifts (9.1) | None (passive) | Longer hook, quick reel, waxed boots, strong grip, sharper blade / hotter hearth | Cost money that could pay the debt | 4, 1, 2 | `resources/upgrades/….tres` (one per upgrade) |

**Giants** (the only "enemy" ability)

| Ability | Unlocked when | Input action | Effect | Limits (cooldown / cost / charges) | Supports pillar | Data |
|---|---|---|---|---|---|---|
| Giant's chase and grab | A giant's hunger peaks (4.6) | AI | The giant leaves its seat and chases a cook through the inn, grabbing at them. A caught cook is out for about 10 s, and the giant's hunger resets partway | Clear warning first (the giant's body and the Goose's call). Each grab has a visible wind-up the cook can parkour away from. The chase ends when food is served to its platter. 3 grabs fail the shift | 3, 4 | `resources/giants/….tres` (one per giant type) |

### 6.1 Ability interactions

*Guide: how abilities combine with each other and with the world. Combinations are often where the depth and the gif-worthy moments come from.*

These combinations are where the skill and the clips come from. Each one is tested in the movement prototype; the ones marked *(to test)* are new ideas.

| Combination | What happens | Why it matters |
|---|---|---|
| Slide → jump (slide-hop) | Keeps the slide's speed into the air | The core speed skill (pillar 4) |
| Wall-run → jump → grapple | Chain from wall to wall to hook without touching the floor | Crossing the restaurant without touching the floor (an achievement idea) |
| Grapple a light ingredient → throw mid-swing | Yank a bread roll to hand, then throw it onto a platter while swinging past | The "one-person delivery" highlight move |
| Grapple swing → release → double jump | Release at the top of a swing for extra height and distance | Reaching high shelves and rafters |
| Lard + heavy item | A greased floor lets one cook slide a boulder tomato at speed | Turns the lard run into a hauling tool too |
| Lard + slide + waxed boots | The longest, fastest slides in the game | Rewards both the boost and the upgrade |
| Team-haul + ping | One cook pings the target, others grip and haul together | Co-op teamwork without voice chat |
| Spilled or rejected food | Becomes terrain: jump on it, wall-run along it, or slide into it | Mistakes change the level (pillar 1) |
| Throw into a contraption | A well-aimed throw lands food straight in the hearth or under the guillotine | Saves the walk; a skill shot |
| Grapple a lever from range *(to test)* | The hook pulls a contraption's lever from a distance | Faster contraptions without a new verb |
| Grapple onto a giant's arm or sleeve *(to test)* | Ride the giant's arm as it moves, or escape a grab during a chase | Very "scale as an obstacle", but must not become fighting the giants (anti-goal) |

---

## 7. Mechanics and systems

✅ Approved 30 Nov 2026, including the giant chase (7.2). All numbers are starting values, tuned in prototypes and playtests.

*Guide: one sub-section per system. For each, give its rules, the main tuning values, and which pillar it supports. Only document systems that actually exist in this game; delete the rest.*

### 7.1 System list

| System | Description | Pillar | Priority (Must / Should / Could) |
|---|---|---|---|
| Movement | Run, sprint, slide, jump and double jump, wall-run, grapple (5.1, 6) | 4 | Must |
| Grab, haul and throw | Physics-based handling of small and heavy ingredients, including team-hauling (7.3) | 1, 2 | Must |
| Contraptions | Guillotine, hearth, catapult and later ones that process ingredients (7.3) | 2 | Must |
| Orders and the Golden Goose | Orders are created, called out and chalked onto the magic chalkboard; the Goose reacts to events (4.2) | 3 | Must |
| Giants: hunger, chases and grabs | Each giant's hunger rises over time and drops when fed; at its peak, the giant chases a cook through the inn until it catches one or is served (7.2, 7.4) | 3, 4 | Must |
| Shift flow and scoring | Timer, pay per dish, speed tips, mistakes, stars, the 3-grab fail state (7.7) | 3 | Must |
| Online co-op | 2–4 friends through Steam invites; shared shift and group debt run (4.7) | All | Must |
| Save system | Solo campaign and co-op runs, Steam Cloud (7.6) | – | Must |
| Debt, money and upgrades | Pay the debt to open areas, or buy the Goose's upgrades (9) | – | Must |
| Ping | Mark things for teammates (6) | 2, 3 | Must |
| Camera and comfort | First-person camera, FOV, comfort toggles (5.2, 16) | 4 | Must |
| Shift boosts | The lard run (4.1.1); more boosts later | 4, 3 | Should |
| Achievements and Rich Presence | Steam achievements (9.4) and "Shift 3 in the cellar" status | – | Should |
| Cosmetics | Hats and aprons from the Goose | – | Could |

### 7.2 Combat (if any)

**No combat.** There is no fighting and no health (anti-goal: no fighting the giants). The only threat is a hungry giant, and the cook's defence is movement.

#### The giant chase

When a giant's hunger peaks, it leaves its seat and **chases a cook around the inn**. The cook **parkours away from its grabs**. The chase lasts until either:
- **the giant catches a cook:** the cook is grabbed (4.6), and the giant goes back to its seat with its hunger reset partway, or
- **food is served to the giant's platter:** the giant sits back down and eats. A wrong or burnt dish counts as food here, but only buys a few seconds: the giant sits down, spits it out and, still at peak hunger, starts a new chase. It earns no pay.

| Rule | Starting value (tuned in the movement prototype) |
|---|---|
| Warning | The giant's last hunger stage, then the Goose calls who it's after. About 2 s before it moves. |
| Target | The nearest cook when the chase starts. In co-op, the giant switches to a closer cook if one gets in its way. |
| Giant speed | Slower than a sprinting cook (about 8 m/s against 10 m/s), but each step covers a lot of ground and its reach is huge |
| Grabs | Each grab has a clear wind-up (a shadow on the floor, the hand drawing back) of about 0.6 s. Escapes: slide under a table, wall-run out of reach, double jump over the hand, grapple up to the rafters. |
| Safe spots | None permanent. The giant can reach anywhere it can see, so the cook has to keep moving. |
| Carrying during a chase | A cook carrying a small item can still serve it mid-chase. A cook hauling something heavy is slow and easy to catch. |
| Hunger | Stays at its peak during the chase; other giants keep getting hungrier. |

Why it works: the chase turns the fail state into the movement show (pillar 4), keeps the giants as a looming threat (pillar 3) and makes the inn's furniture matter (pillar 1). In co-op, one cook can lead the giant away while the others cook. Solo, the cook has to escape and serve at the same time.

### 7.3 Physics interactions

*Guide: what the player can push, break, carry or throw. Jolt physics is cheap, but every active body counts against the 3 ms physics budget.*

Pillar 1 lives here: ingredients are real physics objects and terrain. Nothing snaps into the cook's hands.

| Object class | Examples | Physics | What the cook can do |
|---|---|---|---|
| Small ingredient | Bread roll, onion, sausage | Light rigid body | Lift, carry at full speed, throw, yank with the grapple |
| Heavy ingredient | Boulder tomato, cheese wheel, sourdough loaf | Heavy rigid body; rolls or slides depending on shape | Drag, push, roll or shove; team-haul; slides on slopes and grease |
| Prepared food | Tomato slices, toasted bread | Rigid bodies (small or heavy by size) | Same as raw ingredients |
| Spilled or rejected food | A dropped tomato, a spat-out dish | Becomes a **static obstacle** after it settles | Jump on it, wall-run along it; it is cleared at the end of the shift (or by a contraption, to test) |
| Contraption parts | Guillotine blade, hearth door, catapult arm | Animated, not simulated | Trigger with `activate` (or the grapple, to test) |
| Inn furniture | Tables, chairs, shelves, barrels | Static | Terrain: wall-run, grapple, slide under |

**Contraptions process food by swapping it**, not by simulating it. The guillotine replaces a whole tomato with pre-made slices; the hearth moves food through raw → cooked → burnt on a timer. This is cheaper and easier to read than real mesh cutting.

**Physics budget rules** (3 ms on the Steam Deck):
- At most **about 40 awake ingredient bodies** at once. Bodies at rest go to sleep.
- Spilled food turns static once it settles.
- Simple collision shapes only (spheres, boxes, capsules), never mesh colliders on moving food.
- In co-op, **the host simulates the physics** and clients receive the results (to be confirmed by the netcode prototype, open question 5).

### 7.4 AI

There are no enemies that hunt the cook. There are two AI characters: the giants and the Golden Goose.

**Giants**

| State | What the giant does | Moves to |
|---|---|---|
| Arriving | Stomps in and sits down (the 5-second intro) | Waiting |
| Waiting | Has an order; hunger rises over time | Hungry, or Eating when served |
| Hungry (2–3 stages) | Drools, bangs the table, glares down into the kitchen. Each stage is clearer and louder | Eating when served, or Chasing at the peak |
| Chasing | Leaves its seat and stomps after its target cook through the inn, grabbing at them with clear wind-ups (7.2) | Eating when its order is served, Rejecting when other food is served, or Grabbing when it catches a cook |
| Eating | Eats the dish; hunger drops; pays | Waiting (next order) or Leaving |
| Rejecting | Spits out a wrong or burnt dish, which splats into the kitchen | Waiting (hunger keeps rising), or Chasing again after a few seconds if at peak hunger |
| Grabbing | Dangles the caught cook over its mouth, then drops them down the chute | Back to its seat: Waiting, with hunger reset partway |
| Leaving | Stands up and goes at the end of the shift | – |

- **Perception:** the giant knows where cooks are and what's on its platter. During a chase it tracks its target by sight: breaking line of sight (under a table, up into the rafters) makes it search for a moment.
- **Navigation:** the giant moves through the inn's open spaces on its own large-scale navigation mesh and reaches down or across into spaces it can't fit through. Cooks can always escape through gaps too small for it.
- **Tuning per giant type:** hunger rate, number of hunger stages, chase speed, grab reach and wind-up, order types. Stored in `resources/giants/….tres`.
- **Difficulty scaling:** later shifts add giants and faster hunger. In co-op, orders and giants scale with the number of cooks. Assist options slow hunger, slow chasing giants or turn off chases and grabs (4.8).

**The Golden Goose** is not a moving AI. She is a callout system: game events (new order, hunger stage, chase started, dish served, boost available) queue her short lines, with priorities so she never talks over herself (4.2).

### 7.5 Items, pickups and collectibles

| Item | Effect | Where found | Notes |
|---|---|---|---|
| Ingredients | Raw material for orders | Larder shelves, cellar, rafters, sacks; each area has its own spots | Respawn at their spots, so a shift can't run out |
| Dishes | One or two prepared ingredients on a giant's platter | Made by the cooks | Some dishes combine two prepared ingredients |
| Lard barrel | Starts the lard run shift boost (4.1.1) | Off the main route: cellar, larder, top of a shelf | One per shift |
| Money (coins) | Pay and tips | Not a pickup: paid automatically when a dish is served | Shown at the end of the shift |

No collectibles at launch: no grinding, and the shifts stay focused on cooking. Hidden extras (for example, the Goose's lost recipe pages) are a could-have.

### 7.6 Save system

| Field | Answer |
|---|---|
| Save type | **Autosave** after every shift and after every purchase or debt payment at the Goose's perch. No mid-shift saves (shifts are 4–6 minutes). One solo campaign save, plus one save for each co-op run. |
| What is saved | Debt left, money, upgrades bought, stars and best pay for each shift, areas opened, story pages seen, cosmetics. Settings are saved separately, so they apply to every save. A save version number allows later updates to upgrade old saves. |
| Location | ✅ `user://` only, synced with Steam Cloud (Auto-Cloud). A co-op run is stored on the host's computer (4.7). |
| Suspend / resume | Must survive the Steam Deck being put to sleep mid-play. Solo: the game pauses on sleep and resumes where it was. Co-op: if the connection is lost, the shift ends without pay and the run is kept. |

### 7.7 Shift flow and scoring

| Rule | Starting value (tuned in playtests) |
|---|---|
| Shift length | 4–6 minutes, set per shift |
| Pay per dish | Set per dish; harder dishes pay more |
| Speed tip | Extra pay when a dish is served while the giant is still in its first hunger stage |
| Mistakes | A wrong, burnt or dropped dish earns nothing; the ingredients and time are lost |
| Chases | No cost if the cooks escape, apart from lost time. A chase that ends with the order served earns the dish's pay but no speed tip. |
| Grabs | 3 per shift (more with the assist option). Each grab docks some pay. The third fails the shift with no pay. |
| Stars | 1–3 stars from the shift's total pay, against thresholds set per shift. More stars add a pay bonus. |
| Co-op | Pay goes into the group's shared purse. Thresholds scale with the number of cooks. |

---

## 8. Enemies, obstacles and challenges

✅ Approved 30 Nov 2026.

There are no enemies to fight (anti-goal). The challenges are **hungry giants, the inn itself, and the cooks' own mess**. Each area adds one new challenge (4.8).

| Name | Type (enemy / hazard / puzzle) | Behaviour | Threat | Counter / weakness | First appears |
|---|---|---|---|---|---|
| Hungry giant | Threat (AI) | Hunger rises; at its peak it chases a cook around the inn (7.2) | Grabs a cook (3 grabs fail the shift) | Serve on time; parkour away; serve food to its platter to end a chase | Kitchen, shift 1 (chases from shift 2) |
| Spilled and rejected food | Hazard / terrain | A dropped or spat-out dish settles and becomes a static obstacle (7.3) | Blocks routes and contraptions | Jump on it, wall-run along it, route around it | Kitchen, shift 1 |
| Hearth flare | Hazard | Partway through a shift, the hearth roars: food left in too long burns, and flames block a route for a few seconds | Burnt dishes and a blocked path | Watch the hearth; the Goose warns before a flare | Kitchen, shift 3 |
| Guillotine blade | Hazard | The blade drops when anyone pulls the lever | Knocks a cook back (no damage) and loses time | Stay clear when a teammate pulls; ping before you pull | Kitchen, shift 1 |
| Greased floors | Double-edged | After a lard run, every floor is slippery | Fast slides, but harder stops and runaway heavy ingredients | Plan routes; use the slide | Kitchen, shift 2 (lard run) |
| Rolling barrels | Hazard | Barrels roll down the cellar ramps when knocked loose | Knock cooks and ingredients off routes | Jump or slide under; time the gaps | Cellar and larder |
| Darkness | Hazard | The cellar is lit only by lanterns that cooks carry or light | Hard to find ingredients and grapple points | Light lanterns (activate); ping what you find | Cellar and larder |
| Stomping feet | Hazard | In the restaurant, waiting giants tap and shift their feet under the tables | Knock cooks back; block paths | Read their rhythm; grapple over | Restaurant |
| Sleeping guests | Puzzle | On the guest floors, noise (dropped food, slammed doors) wakes sleeping giants, who get hungry at once | Extra hungry giants | Move quietly; don't drop food in corridors | Guest floors |
| Smoke and wind | Hazard | On the rooftop, smoke hides routes and gusts push cooks mid-air and swing the grapple | Missed jumps and grapples | Grapple in the lulls; follow pings | Rooftop smokehouse |
| The inn cat *(could-have)* | Threat (AI) | A giant cat that chases anything that moves fast | Knocks over food; chases cooks | Stand still, or toss it a sausage | Later areas, if time allows |

### 8.1 Bosses / set pieces (if any)

No bosses to fight. Each area ends with a **set-piece shift**: a bigger, scripted shift that tests everything the area taught.

| Name | Phases | Mechanic it tests | Location |
|---|---|---|---|
| The supper rush | Three giants arrive one after another; the hearth flares at the end | Juggling orders, the guillotine and hearth, the lard run | Kitchen (last shift) |
| The barrel avalanche | The cellar floods with rolling barrels while orders run from the dark | Routes in the dark, dodging barrels | Cellar and larder (last shift) |
| The banquet | One long table of giants; dishes pass along it and every seat wants something different | Throwing, team-hauling, chases across tables | Restaurant (last shift) |
| The night order | Room service to every floor at once, with sleeping guests in between | Grapple routes up stairwells and through rafters, moving quietly | Guest floors (last shift) |
| The last feast | The Goose's grandest feast for the most important giant guest, on the rooftop in the wind. Ends with paying the last coin | Everything | Rooftop smokehouse (final shift) |

---

## 9. Progression, rewards and economy

### 9.1 Progression

*Guide: how the player and the game change over time: new abilities, stats, areas, story, or just the player's own skill.*

✅ Decided 30 Nov 2026: money pays down the debt to the Golden Goose or buys her upgrades; debt payments open new areas; paying it all off ends the campaign; in co-op, the group works toward a unique group debt for that run. Details below approved the same day.

| Type | How it works |
|---|---|
| Ability / skill unlocks | All movement verbs are available from the start, taught in the first shifts. Nothing core is locked behind money. |
| Character stats / upgrades | **The Goose's upgrades**, bought with money between shifts. They're permanent and improve, rather than unlock, what the cook can do. |
| World / level unlocks | **Debt payments.** Each chunk of debt paid opens the next area of the inn. |
| Player skill (mastery) | The real progression. Movement chains, routes and contraption timing make shifts faster, which earns stars and more pay. |

**Upgrade list** (each must support a pillar; prices tuned in playtests):

| Upgrade | Effect | Pillar |
|---|---|---|
| Longer hook | More grapple range | 4 |
| Quick reel | Faster grapple pull | 4 |
| Waxed boots | Longer, faster slides (stacks with a lard run) | 4 |
| Strong grip | Haul heavy ingredients a little faster | 1 |
| Sharper blade / hotter hearth | Faster contraptions | 2 |
| Cook's hat and apron styles | Cosmetic, so co-op players can tell each other apart | – |

### 9.2 Rewards

| Reward | Earned by | Why it feels good |
|---|---|---|
| Pay and tips | Serving dishes, fast | Immediate, and it adds up toward freedom |
| Stars (0–3) | A shift's total earnings | Skill rating, and a pay bonus |
| A new area of the inn | Paying a chunk of the debt | New giants, contraptions and routes to master |
| Upgrades | Buying them from the Goose | The cook gets noticeably faster and stronger |
| Freedom | Paying the last coin | The ending: the cook walks out of the inn free |

### 9.3 Economy (if any)

*Guide: currencies and resources: how they're earned (sources), how they're spent (sinks), and how they're balanced.*

| Resource | Sources | Sinks | Notes |
|---|---|---|---|
| **Money** (coins, name TBD) | Pay per dish served, speed tips, star bonus at the end of a shift. In co-op, pay goes into the group's shared purse for that run. | Debt payments (open areas; the last one ends the game); the Goose's upgrades | One currency only. No real-money purchases. |
| **The debt** | Starts at a set amount (the price of the stolen golden egg); never grows. The same for solo and for every co-op group size. | Debt payments | Sized so the campaign's shifts pay it off with some upgrades bought along the way, with no grinding |

Balance rules:
- **Upgrades are an investment.** They make later shifts pay more, so buying some is never a trap.
- **Never stuck.** If a player spends everything on upgrades, replaying any shift still earns money toward the next payment.
- **Failing costs time, not money.** A failed shift pays nothing, but the debt never grows and nothing is taken away.

### 9.4 Achievements (draft)

*Guide: ✅ Steam achievements are a launch feature. Mix progress achievements (finish chapter 1), skill achievements (no-damage boss) and discovery achievements (find the secret). Aim for most players to unlock some, and few to unlock all.*

✅ Approved 30 Nov 2026. 24 achievements, from the goals in 4.5. API names go in Steamworks and are unlocked through `SteamManager.unlock_achievement()`.

| Achievement | Condition | Type (progress / skill / discovery / fun) |
|---|---|---|
| First Shift | Finish the first shift | Progress |
| Down Payment | Make the first debt payment | Progress |
| Cellar Door | Open the cellar and larder | Progress |
| Front of House | Open the restaurant | Progress |
| Room Service | Open the guest floors | Progress |
| Up on the Roof | Open the rooftop smokehouse | Progress |
| Free at Last | Pay the last coin of the debt | Progress |
| Gold Standard | 3 stars on every shift | Skill |
| Fully Equipped | Buy every upgrade | Progress |
| Fast Food | Serve a giant within 10 seconds of its order | Skill |
| Untouchable | Finish a shift with no grabs | Skill |
| Floor Is Lava | Cross the restaurant without touching the floor | Skill |
| Close Shave | Escape 3 grabs in a single chase | Skill |
| Decoy | In co-op, lead a giant on a chase while a teammate serves its order | Fun |
| Special Delivery | Throw a dish onto a platter while grappling | Skill |
| Air Mail | Launch a dish across the kitchen by catapult onto a platter | Fun |
| Greased Lightning | Slide for 50 m in one go on a greased floor | Skill |
| Heave Ho | Team-haul a heavy ingredient with 4 cooks | Fun |
| Burnt Offering | Serve a burnt dish | Fun |
| On the Menu | Get grabbed by a giant | Fun |
| Hush | Finish a guest-floor shift without waking a sleeping guest | Skill |
| Clean Sweep | Finish a shift with no mistakes | Skill |
| Snappy Dresser | Buy a hat and an apron | Progress |
| Busy Hands | Serve 1,000 dishes | Progress |

---

## 10. Controls

✅ Approved 30 Nov 2026. Bindings get tested in the movement prototype.

*Guide: ✅ every action must work on a gamepad and on the Steam Deck (a Verified requirement). Names in the **Action** column become the Input Map action names (`snake_case` verbs). Keep all bindings remappable.*

| Action | Input Map name | Keyboard / mouse | Gamepad (Xbox layout) | Steam Deck notes |
|---|---|---|---|---|
| Move | `move_forward` / `move_back` / `move_left` / `move_right` | WASD | Left stick | |
| Camera | `look_up` / `look_down` / `look_left` / `look_right` | Mouse | Right stick | Gyro aiming through Steam Input (optional, on while the right pad is touched) |
| Sprint | `sprint` | Left Shift | Left stick click | Auto-sprint recommended on the Deck |
| Slide | `slide` | Left Ctrl or C | B | Also on a back grip (L4) |
| Jump / double jump | `jump` | Space | A | |
| Grapple | `grapple` | Right mouse (hold) | Left trigger (hold) | |
| Grab | `grab` | Left mouse (hold) | Right trigger (hold) | Optional toggle-grab |
| Throw | `throw` | Q (hold to charge) | Right bumper (hold to charge) | |
| Activate | `activate` | E | X | |
| Ping | `ping` | Middle mouse or Z | Left bumper | Also on a back grip (R4) |
| Pause | `pause` | Esc | Start / Menu | |
| Debug overlay (dev only) | ✅ `toggle_debug_overlay` | F3 | View / Back | Debug builds only |

Why this layout: the triggers hold the two "constant" hand actions (grapple on the left hand, grab on the right), the face buttons follow movement-shooter habits (A jump, B slide), and the thumb never leaves the right stick while grappling.

### 10.1 Control principles

- ✅ Every action is reachable on a gamepad alone. No mouse-only interactions.
- ✅ On-screen prompts switch between keyboard and gamepad icons to match the last input used (Steam Input glyphs).
- ✅ Every binding can be remapped, for keyboard and gamepad separately.
- ✅ Hold or toggle: sprint (toggle by default, or auto-sprint), grab (hold by default, or toggle) and grapple (hold by default, or toggle).
- ✅ Aim assist: optional, gamepad only, a gentle pull toward grapple points (5.2). Never toward giants.
- ✅ Vibration: on by default, with a strength slider. Used for heavy hauling, landings, the grapple catching, and a giant's footsteps getting closer during a chase.

---

## 11. World and level design

✅ Approved 30 Nov 2026. Numbers are starting values from 5.1.

### 11.1 Setting

| Field | Answer |
|---|---|
| Where and when | **The Golden Goose's inn**, a giant-scale inn with a restaurant inside it, at a crossroads in a timeless fairy-tale land of giants. Areas: kitchen → cellar and larder → restaurant → guest floors → rooftop smokehouse. |
| World rules | Everything belongs to the giants and is **about 15 times human scale** (5). The cook is the only human in the inn. Magic is quiet and practical: the Goose's chalkboard that appears in several places at once, a goose who lays gold. No combat, no blood. |
| Mood | Warm and threatening at once: firelight, steam and the smell of food, with huge shadows moving over the walls. Gallows humour, never horror (anti-goal). |

### 11.2 World structure

**A hub with level-based shifts.** The hub is the Goose's perch at the inn door, with the **inn map**: the cooks pick a shift, pay the debt and buy upgrades there (4.3). Each shift is a separate, hand-built level in one area of the inn. Areas open in order with debt payments (9.1). No open world and no procedural levels (anti-goals). In co-op, the hub doubles as the lobby. Every shift loads on its own, so each load stays under 10 s.

### 11.3 Level list

*Guide: plan the vertical slice level first, then the demo levels. Content counts here feed the scope estimate in Section 19.*

Draft scope: **5 areas, 22 shifts** (about 15–20 minutes of play per shift including retries and the hub, which fits the 5–7 hour campaign).

| # | Level / area | Theme | New mechanic introduced | Est. play time | In demo? | Notes |
|---|---|---|---|---|---|---|
| 1–5 | Kitchen | Stone kitchen, hearth and chopping boards | Shift 1: movement, grab, guillotine. Shift 2: hearth, lard run, first chase. Shift 3: hearth flare, two giants. Shift 4: two-part dishes. Shift 5: set piece, the supper rush | About 1 h | ✅ Shifts 1–3 | Also the tutorial (4.7) |
| 6–9 | Cellar and larder | Dark vaults, barrels, hanging hams | Darkness and lanterns, rolling barrels, the catapult | About 1 h | – | |
| 10–14 | Restaurant | Giant tables, chandeliers, a long hall | Stomping feet, throwing across tables, team-hauling under pressure | About 1.5 h | – | The biggest spaces, and the best chases |
| 15–18 | Guest floors | Stairwells, rafters, corridors, bedrooms | Room service, sleeping guests | About 1.5 h | – | The biggest movement challenge |
| 19–22 | Rooftop smokehouse | Chimneys, smoke racks, open sky | Smoke and wind | About 1 h | – | Final shift: the last feast and freedom |
| VS | **Vertical slice level** (due 31 May 2027): **Kitchen, shift 3** | Kitchen at final quality | Guillotine, hearth, lard run, a chase, two giants | 4–6 min | ✅ | Store page screenshots and trailer source |

### 11.4 Level design principles

- **Teach, test, twist.** Each area's first shift teaches its new idea safely, the middle shifts test it, the last shift twists it in a set piece.
- **Two routes to everything.** A safe ground route for hauling and a fast movement route (wall-runs, grapples) for running empty-handed (pillars 1 and 4).
- **Giant-scale landmarks.** The hearth, the Goose's chalkboards and the giants themselves are visible from anywhere, so cooks never get lost.
- **Grapple points read at a glance.** Brass hooks, rafters and table edges share one look (13).
- **Escape routes everywhere.** Every room has gaps too small for a giant's hand, so a chase is always survivable with skill (7.2).
- **Short, readable shifts.** One new idea per area, and an area's rooms reuse the same inn kit (13.2).

### 11.5 Level metrics

*Guide: standard sizes that come from the character and camera (Section 5). Using fixed metrics keeps levels consistent and speeds up building them.*

Starting values from 5.1; they change when the movement prototype is tuned.

| Metric | Value |
|---|---|
| Max jump height / gap | Jump 1.5 m; with double jump about 2.7 m. Gap: about 5 m running, 8 m sprinting, 12 m with a double jump, more with a slide-hop |
| Wall-run length | Up to about 20 m (1.8 s at 11 m/s) |
| Grapple range | 35 m |
| Standard corridor / door width | Cook-only gaps and tunnels: 1–2 m (too small for a giant's hand, about 2.7 m). Cook routes: at least 3 m wide. Giant spaces: 15 m or more |
| Standard wall / ledge heights | Auto-step 0.4 m · jump 1.5 m · double jump 2.7 m · giant chair seat about 7 m · table top about 11 m · anything higher needs a wall-run or the grapple |
| Checkpoint spacing | No checkpoints: shifts are 4–6 minutes, a grabbed cook returns by the chute, and a failed shift restarts in under 5 s |

### 11.6 Pacing

- **Within a shift:** a calm start (one order) → rising overlap → a mid-shift event (a new giant, a hearth flare) → a frantic last minute → results.
- **Within an area:** teach → test → test harder → set piece, then a story page and a breather at the hub.
- **Across the game:** the kitchen is small and close; the cellar is dark and tense; the restaurant is huge and loud; the guest floors are vertical and quiet; the rooftop is open and windy for the finale.

---

## 12. Story and narrative

*Guide: how much story the game needs depends on the pillars. Delete sub-sections that don't apply.*

| Field | Answer |
|---|---|
| Premise | ✅ An ordinary human owes a debt to the Golden Goose, who runs a giant-scale inn with a restaurant inside it. To pay it off, the human works in her kitchen, cooking for colossal, hungry giants. **How the debt came about** (✅ decided 30 Nov 2026): the hungry cook snuck into the inn and stole one of the Golden Goose's golden eggs, and got caught. Now they work off the egg's price. The exact amount is set when the economy is balanced. |
| Narrative importance | ✅ Light (see 2.3) |
| Structure | ✅ Chapters, one per area of the inn, each opened by a debt payment |
| Delivery | ✅ Illustrated storybook pages between areas; the Goose's direct calls during shifts; environmental details in the inn |
| Ending(s) | ✅ Paying the last coin of the debt wins the cook's freedom and ends the campaign. Shifts stay playable afterwards. |

### 12.1 Characters

| Character | Role | Personality | Arc |
|---|---|---|---|
| **The cook** (player) | Caught stealing a golden egg; works off its price in the Goose's kitchen. In co-op, each player is a cook. | Silent (first person) | From indebted kitchen hand to free |
| **The Golden Goose** | Boss and owner of the inn's restaurant. Calls out orders, pays wages, takes debt payments, sells upgrades. | Direct; explored during development | TBD, explored during development |
| **The giants** | The customers, the timer and the threat | Hungry, menacing, impatient; each with a distinct look and appetite | – |

✅ **Giant types** (approved 30 Nov 2026, about 6 for launch; each has its own hunger rate, orders and chase style in `resources/giants/`):

| Giant | Look and appetite | First appears |
|---|---|---|
| The regular | A big, patient farmer giant; simple orders | Kitchen |
| The glutton | Huge, always hungry; hunger rises fast | Kitchen |
| The fussy noble | Wants two-part dishes, rejects anything burnt | Kitchen (shift 4) |
| The twins | Two giants who order together and chase together | Restaurant |
| The sleepy guest | Orders room service, and wakes up hungry if disturbed | Guest floors |
| The great guest | The most important giant, for the last feast | Rooftop smokehouse |

### 12.2 Tone and writing style

✅ Approved 30 Nov 2026.

- **Storybook pages** are told by a narrator, in the voice of an old fairy tale: short, a little grim, with a dry joke. About 60 words a page at most.
- **The Goose's lines** are direct and short: about 6 words or fewer, so calls can overlap (4.2). Information first, never snark.
- **The giants** don't speak words: grunts, stomach rumbles, chewing and table-banging.
- **UI text** is plain and friendly. Item and upgrade names have a light storybook flavour ("Longer hook", "Waxed boots"), never jokes that hide what something does.
- **Everything** is written to translate easily: no puns that only work in English in anything players need to understand.

---

## 13. Art direction

✅ Approved 30 Nov 2026.

| Field | Answer |
|---|---|
| Visual style | ✅ 3D, hi-res / smooth. Storybook look: painterly textures, exaggerated proportions, candle- and fire-lit stone kitchens. |
| Reference games / art | ✅ For mood and scale, not to copy: *Little Nightmares* (giant scale, warm light against dark), *It Takes Two* (tiny characters in a huge, readable world), *Overcooked!* (instant readability of kitchen stations), plus classic fairy-tale book illustration (Arthur Rackham, Gustave Doré) for the grim storybook feel. Collect a moodboard in `docs/art/`. |
| Colour palette | ✅ Warm firelight ambers and oranges against cool stone blues and greys. **Gold** belongs to the Goose and her magic (chalkboards, coins, upgrades). Food is the most saturated thing on screen, so it always stands out. |
| Lighting style | ✅ Baked lighting (LightmapGI) by default, per the performance budget. Fire and candle light give each area its mood, with a few real-time lights (the hearth, lanterns) inside the shadow budget. |
| Character style | ✅ The cook: rounded, slightly oversized hands with bandages and the meat-hook grapple. Giants: exaggerated, lumpy, storybook-ugly but never gory, with big expressive faces and hands. The Goose: elegant, gleaming gold, the one polished thing in the inn. |
| Environment style | ✅ Rough stone, old timber, iron and copper. Hand-made, worn and slightly crooked. Each area reuses one inn kit with its own dressing and lighting. |
| Animation style | ✅ The cook's hands are snappy and exaggerated (gripping, straining, waving). Giants are heavy and slow to start, then fast and sudden when they grab, so every wind-up reads. |
| VFX style | ✅ Painterly and chunky: flour puffs, steam, sparks, chalk dust, splats of food (never blood), speed lines at full sprint. |
| Readability rules | ✅ Food is the most saturated colour; grapple points share one look (brass hooks and rings); interactive parts of contraptions (levers, cranks) are gold-trimmed; hazards glow red-orange; a giant's grab casts a clear shadow on the floor before it lands. |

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

✅ Approved 30 Nov 2026. Estimates for the 22-shift scope (11.3).

| Category | Count (est.) | Notes |
|---|---|---|
| Characters | 2 + cosmetics | The cook (first-person arms and a full body for co-op), the Golden Goose; about 8 hats and 8 aprons |
| Enemies | 6 giant types | Shared skeleton and animation set, different bodies and faces (12.1) |
| Environment sets / kits | 1 inn kit + 5 area dressings | Walls, floors, beams, stairs, doors at giant scale |
| Props | About 60–80 | Furniture, barrels, lanterns, crockery, plus about 15 ingredients with prepared versions and about 8 contraptions |
| VFX | About 25 | Steam, fire, flour, splats, sparks, chalk, speed lines, the lard splash |
| UI art | About 30 screens and icons | Menus, HUD, inn map, storybook page frames, controller glyphs from Steam Input |
| Storybook pages | About 7 illustrations | Opening, one per area, ending |
| Steam store art | ✅ 8 capsule / library images, 5+ screenshots, trailer | See the Steam store art task on the board |

---

## 14. Audio

✅ Approved 30 Nov 2026.

| Field | Answer |
|---|---|
| Music style | ✅ Dark fairy-tale folk: fiddle, accordion, plucked strings and woodwinds for the cook's bustle, with tuba, low brass and big drums for the giants. Playful but with a shadow, like a fable. |
| Music behaviour | ✅ **Adaptive.** Each area has one theme with intensity layers that rise as orders overlap and hunger grows. A chase switches to a faster chase layer, and serving the giant brings it back down. The hub and results screen are calm. Short silence before a grab lands. |
| Sound effect style | ✅ Weighty and cartoony: heavy thuds and scrapes for giant food, comic squelches and splats, a satisfying metal clank for the grapple hook. Giant sounds are low, loud and close. |
| Voice | ✅ The Golden Goose: expressive honks and gibberish with subtitles (4.2). The cook: effort grunts and breaths only. Giants: grunts, rumbling stomachs, chewing, no words. |
| Audio feedback rules | ✅ Every player action has a sound. Important events are audible without visuals and visible without sound: a new order (the Goose and the chalkboard), hunger stages (the giant's stomach and its body), a chase (footsteps getting louder, and a direction indicator) and a grab wind-up (a whoosh and a shadow). |
| Buses | ✅ Master, Music, SFX, UI (in `default_bus_layout.tres`) |
| Formats | ✅ Streamed OGG for music, WAV for short sound effects |

### 14.1 Audio asset list

✅ Approved 30 Nov 2026. Estimates for the 22-shift scope (11.3).

| Category | Count (est.) | Notes |
|---|---|---|
| Music tracks | About 10 | Title, hub and inn map, 5 area themes (each with intensity and chase layers), results, storybook pages, ending |
| Player SFX | About 40 | Footsteps on each surface, slide, jump, wall-run, grapple fire, catch and reel, grab, throw, landing, effort sounds |
| Enemy / world SFX | About 80 | Giant footsteps, stomachs, chewing, grabs; contraptions; food impacts; the Goose's honks (about 30 short calls) |
| UI SFX | About 20 | Menus, pay and tips, stars, coins into the debt |
| Ambience | About 6 | One per area, plus the hub |

---

## 15. User interface and UX

✅ Approved 30 Nov 2026.

### 15.1 Screen flow

*Guide: every screen and how the player moves between them. Update the diagram as screens are added.*

```mermaid
flowchart TD
    Boot[Boot / logos] --> Title[Title screen]
    Title --> Main[Main menu]
    Main --> Hub[The Goose's perch: inn map hub]
    Main --> CoopRuns[Co-op runs: host a new run or continue one]
    CoopRuns --> Hub
    Main --> Options[Options]
    Main --> Quit[Quit]
    Hub --> Shop[Pay the debt / buy upgrades]
    Shop --> Hub
    Hub --> Play[Shift]
    Play --> Pause[Pause menu]
    Pause --> Play
    Pause --> Options
    Pause --> Hub
    Play --> Results[Shift results: stars and pay]
    Results --> Play
    Results --> Hub
    Hub --> Story[Storybook page, when an area opens]
    Story --> Hub
    Hub --> Ending[Ending: freedom, after the last coin]
```

Friends join a co-op run through a Steam invite, straight into the host's hub.

### 15.2 HUD

Pillar 3 keeps the HUD small: orders live on the Goose's chalkboards and on the giants themselves, not on the screen.

| Element | Shows | Always visible? | Notes |
|---|---|---|---|
| Crosshair | Where the cook is aiming; changes when a grapple point or grabbable item is in range | Yes | Small dot |
| Shift clock | Time left in the shift | Yes | Small, in a corner, drawn like a candle burning down |
| Grabs left | How many of the 3 grabs remain | Yes | Three small icons |
| Pay | Money earned this shift | Yes | Pops up with "+tip" when a dish is served |
| Chase indicator | The direction of a chasing giant | During a chase | Pulses at the screen edge; also a vibration cue |
| Pings | Teammates' marks, through walls | When placed | Fade after a few seconds |
| Shift boost | Greased status after a lard run | When active | Small icon |
| Button prompts | Grab, activate and throw hints near items | Early shifts, then optional | Match the active device |
| Order list *(accessibility)* | Every open order | Off by default | The optional on-screen order HUD (4.8, 16) |

### 15.3 Menus

| Menu | Contents |
|---|---|
| Main menu | Continue (solo), Solo campaign, Co-op runs, Options, Quit |
| Pause | Resume, Restart shift, Options, Back to the hub, Quit to menu. Solo pauses the game; co-op does not. |
| Options | Video, Audio (per bus volume), Controls (remapping), Accessibility, Comfort, Language |
| The Goose's perch (hub) | Inn map (pick a shift), Pay the debt, Upgrades, Cosmetics, the debt left, invite friends (co-op) |
| Results | Stars, pay, tips, mistakes and grabs; Retry, Next shift, Back to the hub |

### 15.4 Onboarding and tutorial

*Guide: how the game teaches each verb and mechanic. Teaching through level design usually beats text pop-ups.*

Taught by doing, in the first kitchen shifts (4.7), with short button prompts and the Goose's calls rather than text pop-ups:

| Shift | Teaches |
|---|---|
| Kitchen 1 | Movement first, on a fun route through the kitchen (sprint, slide, jump, wall-run, grapple); then grab, haul, the guillotine and serving one giant |
| Kitchen 2 | The hearth, the lard run, throwing, and the first chase (with a gentle giant) |
| Kitchen 3 | Two giants at once, pinging, the hearth flare |

Every prompt can be turned off. Later areas teach their one new idea the same way in their first shift.

### 15.5 UI rules (✅ from Steam Deck Verified)

- Smallest text 18 px at the 1920×1080 base resolution (12 px on the Deck), never below 14 px.
- Every menu is fully navigable with a gamepad, with a default focused button on every screen.
- Button prompts match the active input device.
- No player-facing text hard-coded in scripts: use translation keys.

---

## 16. Accessibility

✅ Approved 30 Nov 2026.

*Guide: many accessibility options are cheap if planned early and expensive to add late. Mark what's in scope for launch.*

| Area | Option | At launch? |
|---|---|---|
| Controls | Full remapping (keyboard and gamepad) | ✅ Yes |
| Controls | Hold-to-toggle alternatives | Yes: sprint, grab and grapple (10.1); auto-sprint |
| Controls | Adjustable camera sensitivity, invert axes | Yes: separate mouse and gamepad sensitivity, response curves, invert Y, gyro on the Deck (5.2) |
| Controls | Grapple aim assist | Yes (gamepad) |
| Vision | Subtitles / captions with size options | Yes: the Goose's lines always available, plus captions for giant sounds; three sizes |
| Vision | Colour-blind-safe palette or filters | Yes: hazards and interactive items use shape and outline as well as colour, plus colour-blind filters |
| Vision | UI / text scaling | Yes |
| Vision | On-screen order list | Yes (4.8) |
| Motion | Camera shake toggle, motion blur off, FOV slider | Yes: FOV 70–120°, head-bob, wall-run tilt, landing dip, speed FOV kick and shake each off (5.2) |
| Difficulty | Assist options (e.g. slower game speed, extra health) | Yes: slower hunger, more grabs per shift, slower chasing giants, storybook mode with no chases or grabs (4.8) |
| Audio | Separate volume per bus, visual cues for key sounds | Yes: Master, Music, SFX, UI; the chase direction indicator and visual hunger stages (14) |
| Audio | Mono audio | Yes |
| Controls | One-handed play | No (could-have after launch) |

---

## 17. Technical design

*Guide: most of this is already decided. See [CONVENTIONS.md](CONVENTIONS.md) for full details.*

| Field | Answer |
|---|---|
| Engine | ✅ Godot 4.7 (GDScript, statically typed) |
| Renderer | ✅ Forward+ (Vulkan on Windows; changed from Direct3D 12 on 2 Dec 2026 after the first Deck test) |
| Physics | ✅ Jolt Physics, 60 ticks/s, physics interpolation on |
| Platforms | ✅ Windows 64-bit on Steam; Steam Deck Verified. No native Linux build: the Steam Deck and Linux PCs run the Windows build through Proton (✅ decided 30 Nov 2026). |
| Minimum spec | ✅ Steam Deck (Zen 2 4c/8t, RDNA 2 8 CU, 16 GB shared, 1280×800) |
| Performance budget | ✅ 60 FPS / 16.6 ms; worst frame under 33 ms; RAM under 4 GB; VRAM under 3 GB; loads under 10 s; install under 10 GB |
| Resolution | ✅ 1920×1080 base, scales to any screen; exported builds start fullscreen |
| Steam features | ✅ Achievements, Steam Cloud, Steam Input, Rich Presence (GodotSteam 4.24, set up) |
| Online co-op | ✅ Steam lobbies and Steam networking through GodotSteam, with one player hosting: no dedicated servers. The host runs the shift (giants, orders, physics); each player's own movement runs on their own computer so it feels instant. Details confirmed by the netcode prototype (open question 5). |
| Saves | ✅ `user://` only (Steam Auto-Cloud). Rules in 7.6. |
| Localization | ✅ 9 launch languages: English, Simplified Chinese, Russian, Spanish (Latin America), Brazilian Portuguese, German, French, Japanese, Korean. Text only (the Goose speaks in honks with subtitles). |
| Global systems (autoloads) | ✅ `SteamManager`, `DebugOverlay`. Planned: `GameManager` (shift flow), `SaveManager`, `NetworkManager` (co-op), `AudioManager`, `SceneLoader` |
| Data-driven design | Tuning values in `.tres` resources under `resources/`: ✅ `abilities/`, `giants/`, `contraptions/`, `upgrades/`, `boosts/`, plus one resource per shift (orders, giants, timer, star thresholds) |
| Version control | ✅ Git + GitHub (`zdbelcher/bite-sized`); Git LFS for binary assets (set up) |
| Technical risks | ✅ (1) Syncing physics-driven ingredients and fast movement in online co-op. (2) Giants chasing through the inn: navigation for a 26 m character among cook-sized gaps. (3) Fire and candle lights within the Deck's shadow budget. (4) Shader compile stutter on first effects. (5) Number of awake physics bodies in busy shifts. Mitigations in 19.5. |

---

## 18. Business, Steam and marketing

*Guide: see [RELEASE_PLAN.md](RELEASE_PLAN.md) for the full Steam timeline.*

| Field | Answer |
|---|---|
| Business model | ✅ Premium, full 1.0 release (no Early Access) |
| Price | ✅ **$14.99** (planned), in the middle of the approved $9.99–$19.99 range (3.2): enough for a 5–7 hour campaign, low enough for a friend group to buy 4 copies. Confirmed at the store page launch and by 25 October 2027. |
| Launch discount | ✅ 10% for the first week (a common launch discount; Steam allows one at launch) |
| Demo | ✅ Free demo in Steam Next Fest, October 2027. Demo content decided by 30 June 2027. |
| Store page live | ✅ Mid-June 2027 ("Coming Soon") |
| Launch | ✅ Week of 8 November 2027 |
| Post-launch plans | ✅ Bug-fix and Steam Deck patches in the first month, then one free update (for example new shifts or cosmetics) if the launch goes well. No paid DLC planned. No live service (anti-goal). |

### 18.1 Demo scope

*Guide: the demo should show the core loop and the best USP within about 20–40 minutes, then end on a hook that drives wishlists.*

| Field | Answer |
|---|---|
| Content | ✅ The kitchen, shifts 1–3 (4.7). Includes all movement, the guillotine and hearth, the lard run and the first chases. Online co-op is included if the netcode is solid by the vertical slice (31 May 2027); otherwise the demo is solo. Final call 30 June 2027. |
| Length | ✅ About 20–30 minutes; more for players chasing 3 stars |
| Ending hook | ✅ After shift 3, the Goose takes the cook's first debt payment and unlocks the cellar door. A storybook page shows how much of the debt is left and the giants waiting below, then "Wishlist now". |

### 18.2 Marketing hooks

| Field | Answer |
|---|---|
| Steam short description (draft) | ✅ Approved in Section 1: *Cook for colossal giants in a frantic first-person kitchen. Heave boulder-sized tomatoes, drag car-sized bread into the hearth and keep the feast coming, alone or with friends online. If the giants go hungry, you're on the menu.* |
| Key art concept | ✅ A tiny cook mid-grapple, swinging past a boulder-sized tomato, while a giant's huge face and napkin loom over the kitchen and the Golden Goose watches from her perch. Firelight from below. |
| Gif-able moments | ✅ Sliding under a giant's grabbing hand; a wall-run, grapple and throw that lands a roll on a platter mid-swing; four friends hauling a tomato down a greased floor; the guillotine dropping; a catapult launch across the restaurant; a cook dangled over a giant's mouth. |
| Trailer beats | ✅ (1) In the first 5 seconds: first-person sprint and grapple under a giant's table. (2) The hook: "Cook for giants. Don't get eaten." (3) Features: movement, giant food and contraptions, the chase, co-op chaos. (4) The Golden Goose and the debt. (5) Wishlist call. |

---

## 19. Scope and production

### 19.1 Feature list by priority (MoSCoW)

*Guide: Must = the game doesn't work without it. Should = expected, cut only in an emergency. Could = nice to have if time allows. Won't = explicitly out of scope for launch. Be honest: this list is what protects the November 2027 launch.*

✅ Approved 30 Nov 2026.

| Feature | Priority | Pillar | Milestone needed by |
|---|---|---|---|
| Core movement and camera (sprint, slide, jump, wall-run, grapple) | Must | 4 | Vertical slice |
| Gamepad + Steam Deck support | Must | – | Vertical slice |
| Grab, haul, throw and team-haul physics | Must | 1, 2 | Vertical slice |
| Contraptions: guillotine and hearth | Must | 2 | Vertical slice |
| Orders, the Golden Goose and the magic chalkboard | Must | 3 | Vertical slice |
| Giant hunger, chase and grab | Must | 3, 4 | Vertical slice |
| Shift flow, scoring and results | Must | 3 | Vertical slice |
| Online co-op (2–4, Steam invites) | Must | All | Demo (prototype by Jan 2027) |
| Hub, inn map, debt and upgrades | Must | – | Demo |
| Save system and Steam Cloud | Must | – | Demo |
| Comfort and accessibility options (16) | Must | – | Demo |
| All 5 areas and 22 shifts | Must | – | Release build |
| Lard run shift boost | Should | 4, 3 | Vertical slice |
| More contraptions (catapult and others) | Should | 2 | Release build |
| Steam achievements and Rich Presence | Should | – | Release build |
| Storybook pages | Should | – | Release build |
| Localization: 8 languages beyond English | Should | – | Release build (text final by Sep 2027) |
| Cosmetics (hats and aprons) | Could | – | Release build |
| More shift boosts | Could | 4 | Release build |
| The inn cat, hidden recipe pages | Could | – | Release build |
| Endless or versus modes, public matchmaking, split-screen, live service | Won't | – | Anti-goals |

### 19.2 Content scope

✅ Approved 30 Nov 2026.

| Content | Count at launch | In demo |
|---|---|---|
| Levels / areas | 5 areas, 22 shifts | 1 area (kitchen), 3 shifts |
| Abilities | 11 player abilities (6) | All 11 |
| Enemy types | 6 giant types | 2 (the regular and the glutton) |
| Bosses | 5 set-piece shifts, no fights (8.1) | None (the supper rush is shift 5) |
| Contraptions | About 8 | 2 (guillotine and hearth) |
| Music tracks | About 10 | About 3 (title, hub, kitchen) |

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
| Movement | Is sprinting, sliding, wall-running, double jumping and grappling around a grey-box giant room fun on its own, on mouse and keyboard and on a gamepad? | Mid-Jan 2027 (first) |
| Core loop | Is hauling one giant ingredient through one station and serving one giant fun with grey boxes? | 31 Jan 2027 |
| Co-op netcode | Can 2 players online carry, drop and process the same physics ingredient, and grapple and move at full speed, without glitches? | 31 Jan 2027 |
| Scale and camera | Does first person sell the giant scale, and does it stay readable during a busy shift? | 31 Jan 2027 |
| Giant chase | Is escaping a chasing giant fun and fair, and can a 26 m giant find its way through the inn? | 28 Feb 2027 |

### 19.5 Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| 60 FPS on the Deck limits visuals | Medium | High | Profile the baseline scene on the Deck in January; follow the rendering defaults. The Deck runs the Windows build through Proton. In the first Deck test (2 Dec 2026) Direct3D 12 crashed under Proton and Vulkan ran, so the Windows driver is now Vulkan. Still to do: profile the frame rate. |
| About 8 months of production is tight for 3D | High | High | Keep scope small; if the vertical slice slips past May, move the launch rather than cutting quality |
| Online co-op with physics-driven ingredients is hard to sync and test, and adds bugs late | High | High | Build a 2-player netcode prototype (carry and drop a giant ingredient) by end of January 2027. Use GodotSteam lobbies with one player hosting, so no servers. If it isn't solid by the vertical slice, ship solo first and add co-op in a free update. |
| First-person motion sickness, made worse by fast slide/wall-run/grapple movement | High | Medium | FOV slider, head-bob, camera-shake and motion-blur toggles from the first prototype; playtest with people prone to motion sickness |
| Fast movement and the grappling hook make online co-op harder: players move quickly and the grapple pulls ingredients | Medium | High | Each player's client controls their own movement (normal for co-op), so it feels instant. Include the grapple and fast movement in the January netcode prototype. |
| Movement feels merely OK, which breaks a pillar | Medium | High | Movement prototype first; tune speed, momentum and grapple feel weekly; get movement-game fans into playtests early |
| Giant chases feel unfair or the giant gets stuck | Medium | High | Chase prototype by February 2027; clear wind-ups and escape gaps in every room (11.4); the giant reaches rather than walks where it can't fit |
| 22 hand-built shifts and 6 giant types are a lot of content for one developer | High | High | One shared inn kit and giant skeleton; build shifts from data resources; if needed, cut to 4 areas and about 18 shifts before cutting quality |
| Art and audio need skills or help not yet on the team | Medium | High | Hybrid plan (19.6): contract the character art and music early, with assets from stores as a base. Budget set by end of January 2027. |

### 19.6 Team and tools

| Role | Who | Notes |
|---|---|---|
| Design, programming, production | Zach | With Claude Code |
| Art | Zach + a contract character artist | ✅ Zach builds the inn kit and props from asset-store bases. A contractor makes the cook, the Goose, the giants and the Steam capsule art. |
| Audio / music | A contract composer + sound libraries | ✅ Music by a contract composer; sound effects from libraries, edited by Zach. |
| Playtesters | Friends first, then genre fans through Steam Playtest | See 20.1 |

| Tool | Use |
|---|---|
| Godot 4.7 | Engine |
| GitHub + GitHub Projects | Code and task tracking ([Bite Sized board](https://github.com/users/zdbelcher/projects/1)) |
| Blender (suggested) | 3D modelling, rigging and animation (free, exports `.glb`) |
| Krita (suggested) | Painted textures, storybook pages, UI art (free) |
| Audacity or Reaper (suggested) | Sound editing |

---

## 20. Playtesting and success metrics

### 20.1 Playtest plan

| When | Who | Questions to answer |
|---|---|---|
| Movement prototype (Jan 2027) | Yourself + 2–3 friends, including movement-game fans | Is moving around fun on its own? Does anyone feel motion sick? |
| Core loop prototype | Yourself + 2–3 friends | Is the core loop fun? Are the controls clear? |
| Co-op netcode prototype | 2–4 friends online | Does carrying and hauling together work without glitches? Is it funny? |
| Vertical slice | 5–10 genre fans | Do they understand the USP? Would they wishlist it? |
| Demo (pre-Next Fest) | Wider group | Where do players get stuck or quit? Does the ending hook work? |
| Release candidate (Sep–Oct 2027) | Steam Playtest group, including Steam Deck players | Does the whole campaign hold up? Is the economy fair (no grinding)? |

### 20.2 What to watch during playtests

- Where players get confused, stuck or bored.
- Which moments make them react (laugh, lean in, say "whoa").
- Whether they describe the game the way the elevator pitch does.
- Whether players read the order from the Goose and the chalkboard without needing the on-screen list.
- Whether chases feel fair: did the player see the grab coming?
- How long players spend on the hub deciding between paying the debt and buying upgrades.

### 20.3 Success metrics

✅ Approved 30 Nov 2026. Common benchmarks for a small premium Steam game, to revisit after the store page goes live.

| Metric | Target |
|---|---|
| Wishlists before launch | 7,000+ by launch week (at least 2,000 by Next Fest) |
| Steam review score | 85%+ positive ("Very Positive") |
| Median play time | 4+ hours (Steam's refund window is 2 hours) |
| Demo completion rate | 50%+ of demo players finish shift 3 |
| Steam Deck status | ✅ Verified |

---

## 21. Open questions and decision log

### 21.1 Open questions

| # | Question | Needed by | Owner |
|---|---|---|---|
| 1 | ~~What is the genre, camera and core loop?~~ Answered 30 Nov 2026 (Section 1) | 15 Dec 2026 | Zach |
| 4 | ~~Confirm the drafted Section 1 and 2 fields~~ Approved 30 Nov 2026 | 15 Dec 2026 | Zach |
| 5 | Online co-op model: Steam lobbies with one player hosting (planned), and how physics objects are synced. The only open question left. | End of Jan 2027 (netcode prototype) | Zach |
| 6 | ~~Does the Next Fest demo include online co-op?~~ Answered 30 Nov 2026: yes, if the netcode is solid by the vertical slice | 30 Jun 2027 | Zach |
| 7 | ~~Co-op group runs: does the group debt scale, and can a run continue when friends are missing?~~ Answered 30 Nov 2026: fixed debt with balanced pay; continues with any friends while the host is there | Netcode prototype (Jan 2027) | Zach |
| 2 | ~~Native Linux build, or Windows build through Proton only?~~ Answered 30 Nov 2026: Windows build through Proton only | Before the first Deck test (Jan 2027) | Zach |
| 3 | ~~Launch languages?~~ Answered 30 Nov 2026: English + 8 (17) | 30 Apr 2027 | Zach |
| 8 | ~~Who makes the art and the audio?~~ Answered 30 Nov 2026: hybrid (19.6) | 31 Jan 2027 | Zach |
| 9 | ~~How did the cook end up in debt?~~ Answered 30 Nov 2026: stole a golden egg (12). The amount is set when the economy is balanced. | 30 Jun 2027 (store page and demo ending) | Zach |
| 10 | ~~Price?~~ Answered 30 Nov 2026: $14.99 planned, confirmed by 25 Oct 2027 | 25 Oct 2027 | Zach |

### 21.2 Decision log

*Guide: record important decisions and the reason for them, so they don't get re-argued months later.*

| Date | Decision | Reason |
|---|---|---|
| 29 Nov 2026 | 3D, Godot 4.7, Forward+, hi-res art | Chosen at project setup |
| 29 Nov 2026 | Steam on Windows, with the Steam Deck as minimum spec, aiming for Deck Verified | Reach handheld players; Deck shapes performance and UI from the start |
| 29 Nov 2026 | 60 FPS on the Deck; 4 GB RAM + 3 GB VRAM; loads under 10 s; install under 10 GB | Performance budget review |
| 29 Nov 2026 | Full 1.0 launch week of 8 Nov 2027 with an October 2027 Next Fest demo | Release timeline review |
| 29 Nov 2026 | Launch Steam features: achievements, Cloud, Steam Input, Rich Presence | Steam features review |
| 30 Nov 2026 | Concept: frantic storybook cooking game, a human cooking for colossal giants | Zach's pitch |
| 30 Nov 2026 | First person, with the cook's hands visible | Sells the scale best (looking up at giants and giant food); in online co-op each player has their own screen, so no split screen |
| 30 Nov 2026 | Single-player plus online co-op (2–4 players) | Co-op is central to the genre and to streamers. Accepted as the biggest scope risk; netcode is prototyped first. |
| 30 Nov 2026 | Level-based shifts with star scores | Proven structure for the genre; easy to cut a demo from |
| 30 Nov 2026 | Dark fairy-tale tone, bloodless | Distinctive mood that fits the "you're on the menu" threat |
| 30 Nov 2026 | Pillars: Scale as an Obstacle; Simple Controls, Physical Comedy; The Pressure is On | Zach's rewrite. Every feature must support at least one. |
| 30 Nov 2026 | Anti-goals: no fighting giants, co-op with friends only (no public matchmaking or PvP), no local split-screen, no live service, solo works offline | Protects the launch date and cuts netcode and moderation work |
| 30 Nov 2026 | Primary audience: online co-op friend groups and streamers; Teen rating target; expected price $9.99–$19.99 | Section 3 market review: the first-person physics co-op hits sell to friend groups at low prices |
| 30 Nov 2026 | Titanfall-style movement: sprint, slide, wall-run, double jump and a grappling hook with no cooldown. New pillar 4 "Movement is the Joy"; pillar 2 reworded to "Simple Cooking, Physical Comedy". | Zach: movement must be the most fun part, to make the most of the giant-scale tavern |
| 30 Nov 2026 | Shift boosts cost time to gather, help the whole team and last one shift; the first is enhanced sliding (lard run) | Zach: a risk/reward detour during each shift |
| 30 Nov 2026 | Setting: one enormous giants' tavern, with each chapter opening a new area | Strong identity; areas share art, which saves production time |
| 30 Nov 2026 | The cook's boss is the Golden Goose: she calls out each giant's order and updates the cooks on its status | Zach: a character as the voice of every shift, in place of on-screen order tickets |
| 30 Nov 2026 | Setting changed from a tavern to a giant-scale inn with a restaurant inside it | Zach: in-world lore. An inn adds guest floors, which opens up room-service shifts. |
| 30 Nov 2026 | The Golden Goose's lines are direct (no snark); her personality will be explored during development | Zach |
| 30 Nov 2026 | Lore: the cook works for the Golden Goose to pay off a debt. Money pays the debt or buys her upgrades; debt payments open new areas; paying it all off wins freedom and ends the campaign; in co-op every cook gets full pay. | Zach. Gives the campaign a goal and a spend-or-pay decision. |
| 30 Nov 2026 | Co-op changed: the group works toward a unique group debt for that run (its own debt, shared purse and progress), replacing full pay for each cook | Zach |
| 30 Nov 2026 | Player character: the Cook, unnamed and silent; the giants' world is about 15 times human scale (human 1.75 m, giant about 26 m) | Matches the pitch (boulder-sized tomato, car-sized bread) and gives level design one set of numbers |
| 30 Nov 2026 | Movement and camera starting values (run 7 m/s, sprint 10 m/s, slide 13 m/s, grapple 35 m, FOV 90°, slider 70–120°); no health bar, only grabs | Starting point for the movement prototype; tuned values replace them |
| 30 Nov 2026 | Abilities: every verb is available from the start and maps to one Input Map action (wall-run is automatic); upgrades improve abilities but never unlock them; the giant's grab is the only enemy ability | Keeps controls simple (pillar 2) and nothing core behind money. Grappling levers, grappling onto giants and dodging a grab are to be tested in the prototype. |
| 30 Nov 2026 | Giant chase: a giant at peak hunger chases a cook around the inn, and cooks parkour away from its grabs. The chase lasts until it catches a cook or food is served to its platter. Updates 4.6, 5.3 and 6. | Zach. Turns the fail state into a movement showcase (pillars 3 and 4). |
| 30 Nov 2026 | Mechanics: no combat; contraptions swap food rather than simulate cutting; spilled food turns static; at most about 40 awake ingredient bodies; host-simulated physics in co-op (to confirm); autosave after each shift and purchase, never mid-shift; one solo save plus one per co-op run; stars from total pay | Fits the 3 ms physics budget on the Steam Deck and keeps saves simple |
| 30 Nov 2026 | Sections 8–23 approved: 5 areas and 22 shifts with a set-piece shift per area (no boss fights); vertical slice is Kitchen shift 3; 6 giant types; control bindings (grapple left trigger, grab right trigger); art, audio and UI direction; $14.99 recommended price with a 10% launch discount; free update after launch, no paid DLC; success targets (7,000+ wishlists, 85%+ reviews) | Completes the GDD; scope cut path is 4 areas and about 18 shifts before cutting quality |
| 30 Nov 2026 | No native Linux build: the Steam Deck runs the Windows build through Proton | Zach: one build to test |
| 30 Nov 2026 | 9 launch languages: English, Simplified Chinese, Russian, Spanish (Latin America), Brazilian Portuguese, German, French, Japanese, Korean | Little text (the Goose honks), so localization is cheap and reaches most Steam players |
| 30 Nov 2026 | Demo includes online co-op if the netcode is solid by the vertical slice | Co-op demos spread among friend groups and streamers in Next Fest |
| 30 Nov 2026 | Co-op group debt is fixed for every group size, with balanced shift pay; a run continues with any friends while the host is there | The host stores the run; no save syncing between members |
| 30 Nov 2026 | Art and audio: hybrid. Zach builds the inn kit and props from asset-store bases; contract character artist and composer; library sound effects | Fits one developer and the 8-month schedule |
| 30 Nov 2026 | Backstory: the cook stole one of the Golden Goose's golden eggs and works off its price | Ties the debt straight to the Goose |
| 30 Nov 2026 | Planned price $14.99 | Mid-range; fits a 5–7 hour campaign and friend groups buying 4 copies |
| 1 Dec 2026 | The GDD names the studio as Cinder Moth; Zachary is the creator; Zachary and Breanna own the document | Zachary |
| 2 Dec 2026 | Windows builds use the Vulkan driver instead of Direct3D 12 | First Deck test: Direct3D 12 crashed under Proton while compiling a built-in Godot shader; Vulkan ran |

---

## 22. Change log

| Version | Date | Change |
|---|---|---|
| 0.1 | 29 Nov 2026 | Document created from common GDD structures; decided items pre-filled from CONVENTIONS.md and RELEASE_PLAN.md |
| 0.2 | 30 Nov 2026 | Section 1 filled in from Zach's pitch and concept decisions; pillars and USPs drafted in Section 2; concept risks, open questions and decisions logged |
| 0.3 | 30 Nov 2026 | Approved: X meets Y, genre, core loop, USPs, audience, session and game length, store co-op line and short description. Pillars and art style still in review. |
| 0.4 | 30 Nov 2026 | Design pillars replaced with Zach's: Scale as an Obstacle; Simple Controls, Physical Comedy; The Pressure is On |
| 1.0 | 30 Nov 2026 | Concept approved: every Section 1 field confirmed, including the art style and the pillars' "does NOT mean" column |
| 1.1 | 30 Nov 2026 | Section 2 approved: high concept, ranked experience goals (MDA), experience goal sentence, anti-goals |
| 1.2 | 30 Nov 2026 | Section 3 approved: player profile, six comparable games with Steam data, market positioning, expected price range, draft Steam tags |
| 1.3 | 30 Nov 2026 | Section 4 approved: Titanfall-style movement and grappling hook, lard-run shift boosts, the Golden Goose as boss with a magic chalkboard, a giant-scale inn with a restaurant, and the debt (pay or upgrade, payments open areas, freedom ending, group debt per co-op run). Pillar 4 added, pillar 2 reworded; Sections 9 and 12 partly filled in. |
| 1.4 | 30 Nov 2026 | Section 5 approved: the Cook (unnamed, silent, meat-hook grapple), 15× giant scale, starting movement values, first-person camera and comfort options, states with no health bar |
| 1.5 | 30 Nov 2026 | Section 6 approved: abilities with Input Map action names, limits, pillars and data files; ability interactions, with three ideas marked to test |
| 1.6 | 30 Nov 2026 | Section 7 approved: system list, the giant chase (parkour away from grabs until caught or served), physics rules and budget, giant and Goose AI, items, save system, and new 7.7 shift scoring. Sections 4.2, 4.6, 4.8, 5.3 and 6 updated for the chase. |
| 1.7 | 30 Nov 2026 | Sections 8–23 drafted for review: challenges and set pieces, achievements, control bindings, world and 22-shift level list, giant types and writing style, art and audio direction, UI and HUD, accessibility, technical design, price and demo, MoSCoW and content scope, playtests and success metrics, open questions 8–10, glossary |
| 2.0 | 30 Nov 2026 | Sections 8–23 approved. Every section of the document is now approved; remaining unknowns are tracked as open questions in 21.1. |
| 2.1 | 30 Nov 2026 | Open questions 2, 3, 6, 7, 8, 9 and 10 answered: Proton only, 9 launch languages, co-op demo if the netcode is ready, fixed group debt, hybrid art and audio, the stolen golden egg, $14.99 planned. Only question 5 (co-op netcode) is left. |
| 2.2 | 1 Dec 2026 | Document details: studio shown as Cinder Moth, new Creator field (Zachary), owners set to Zachary and Breanna |
| 2.3 | 3 Dec 2026 | First Steam Deck test: Windows renderer changed from Direct3D 12 to Vulkan (Section 17, risk table, decision log) |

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
| **Shift** | One level: a 4–6 minute round of cooking for the giants |
| **Area** | One part of the inn (kitchen, cellar and larder, restaurant, guest floors, rooftop smokehouse); a chapter of the campaign |
| **Contraption** | A kitchen machine that processes food (guillotine, hearth, catapult), worked with `activate` |
| **Chase** | What a giant does at peak hunger: it leaves its seat and hunts a cook until it catches one or food is served to its platter |
| **Grab** | A giant catching a cook; 3 grabs fail a shift |
| **Lard run** | The sliding shift boost: fetch a lard barrel and grease the floors |
| **Group debt** | The debt for one co-op run, shared by its cooks |
| **Hub** | The Goose's perch and inn map, between shifts |
| **Coyote time** | A short moment after leaving a ledge when a jump still works |
| **Jump buffer** | A jump pressed just before landing still counts |
| **Slide-hop** | Jumping out of a slide to keep its speed |

### References

- Hunicke, LeBlanc and Zubek, *MDA: A Formal Approach to Game Design and Game Research* (2004): [PDF](https://users.cs.northwestern.edu/~hunicke/MDA.pdf)
- Stone Librande, *One-Page Designs* (GDC 2010): [Game Developer write-up](https://gamedeveloper.com/design/video-one-page-designs)
- *A GDD template for the indie developer*: [Game Developer](https://gamedeveloper.com/design/a-gdd-template-for-the-indie-developer)
- *GDD structure and formatting guidelines*: [Game Design Skills](https://gamedesignskills.com/game-design/gdd-structure-formatting-guidelines/)
- Unity Learn, *Create a Game Design Document*: [Unity Learn](https://learn.unity.com/pathway/game-development/unit/planning-a-game/tutorial/game-dev-create-a-game-design-document)
- *Game design document*: [Wikipedia](https://en.wikipedia.org/wiki/Game_design_document)
