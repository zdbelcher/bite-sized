# Bite Sized – Release Plan

| Decision | Choice |
|---|---|
| Release type | Full release (1.0), no Early Access |
| Target launch | **Week of 8 November 2027** |
| Demo | Free demo in **Steam Next Fest, October 2027** |
| Store page | Live as "Coming Soon" by **mid-June 2027** (about 5 months of wishlists before launch) |

Valve announces exact Next Fest and seasonal sale dates in Steamworks. Check them, and adjust the dates below once they're published.

## Steam rules this plan works around

- At least **30 days** between paying the Steam Direct app fee and releasing.
- The **Coming Soon** store page must be live at least **2 weeks** before release.
- Valve reviews the **store page** and the **release build** separately. Each takes several business days, and may need a resubmission.
- A game can take part in **Next Fest only once**, and needs a live store page and a reviewed demo.
- Avoid launching during Steam's big seasonal sales (Autumn Sale in late November, Winter Sale late December to early January), when new releases get buried.

## Timeline

| When | Milestone | What has to be done |
|---|---|---|
| **End Jan 2027** | Pre-production complete | Every pre-production task on the board done: input, autoloads, import defaults, export preset, Git LFS, baseline profiling on Deck. |
| **20 Mar 2027** | Business complete | Cinder Moth registered as an LLC, with its name check, domain and studio email, EIN and business bank account done. (Moved from Dec 2026 on 3 Dec 2026.) |
| **20 Mar – May 2027** | Steamworks setup | Starts once the business is complete: partner account and $100 app fee, tax and banking interview, a build-only Steam account, the real App ID in GodotSteam (replacing test ID 480), SteamPipe uploads, then moving the account to Cinder Moth and the developer homepage. Linking Claude Code to Steamworks follows from this. Studio social channels and logo follow in April and May. |
| **Feb – May 2027** | Vertical slice | One polished, representative level running within the performance budget on the Deck. This is the source for store page art, screenshots and the trailer. |
| **End May 2027** | Store page ready | Capsule art, at least 5 screenshots, trailer, description, tags and system requirements. Submit the store page for review about 2 weeks before going live. |
| **Mid-June 2027** | Store page live (Coming Soon) | Wishlists start. Begin devlogs, social posts and the press kit. |
| **Jun – Aug 2027** | Production + demo | Build the rest of the game and a polished demo slice. Register for the October Next Fest before Valve's deadline. |
| **Early Sep 2027** | Demo submitted | Demo build submitted for Valve review. Reach out to press and streamers ahead of Next Fest. |
| **End Sep 2027** | Steam Deck review requested | Request the Deck compatibility review in Steamworks. |
| **Mid-Oct 2027** | Next Fest | Demo live, livestreams, watch for feedback and bugs. |
| **Late Oct 2027** | Release build submitted | Final release build submitted for review at least 2 weeks before launch. Set the release date, price and launch discount. |
| **Week of 8 Nov 2027** | **Launch** | Release, launch discount, day-one patch ready. |
| **Late Nov – Jan 2028** | Post-launch | Bug-fix patches. Consider the Autumn and Winter sales, within Steam's discount rules. |

## Risk

This leaves about **8 months of production** (March to October) for a 3D game holding 60 FPS on the Steam Deck. If the vertical slice slips past May, move the store page and then the launch back, rather than cutting the demo or performance targets. Keep scope small: the vertical slice is the best early test of whether the schedule is realistic.
