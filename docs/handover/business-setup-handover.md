# Handover: Business & Setup (background)

> Copied into the repo on 2026-12-02 from the claude.ai "Roblox" project so the `publisher` agent can read it. Written 22 Nov 2026: **the "Status" sections are out of date** - the current status is in `docs/TEAM-STATUS.md` and `docs/reports/2026-12-01-business-setup-status.md`. The constraints and facts below are still valid.

## The project in one paragraph
A co-op (1-4 players) Roblox horror game, **inspired by** (not a copy of) the Netflix K-drama *Dead-End Job*. Players work night shifts at a Korean-style convenience store (more jobs later) and survive until 6AM. Audience: mostly 9-16, mobile-friendly. Tone: tense and funny, no gore.

## Team (3 people + 1 later)
| Person | Role |
|---|---|
| Bao | Lead / game designer. Owns docs and priorities, integrates in Studio, runs playtests, directs Claude Code. Roblox account: BaoBear2002 (13+). GitHub: BaoQ-Nguyen. |
| Artist | Blender: maps, props, characters, cutscenes. First job: the convenience store + intro cutscene. |
| Coder | UI/HUD and game feel (animations, sound, camera); reviews Claude Code's output. |
| Community (later) | Discord, TikTok/Shorts, organising playtests. Starts after game design is done. |

Bao's time: about 5-10 hours per week.

## Setup facts (still true)
- Roblox Studio <-> Claude Code connected through Studio's built-in MCP server, registered from `C:\Dev\Roblox game` (local scope), "Roblox_Studio, 38 tools".
- GitHub repo `github.com/BaoQ-Nguyen/Dead-End-Job-Roblox-Game` (private), branch `main`. Bao also has an internship GitHub account (SuperMerch) on this PC, so this repo's remote URL includes the username (`https://BaoQ-Nguyen@github.com/...`). Don't remove the global SuperMerch login.

## Earlier advice (still the plan)
1. **Roblox Community = the studio name**, not the game name. Public ("By ___" on the game page), should outlive this game. **Not "Spider Agency"** (too close to the show's "Spider Staffing Agency"). Name ideas offered: Graveyard Shift Studios, Neon Alley Games, Overtime Studios, Night Owl Games, 3AM Studios (check availability, no emoji). Square placeholder emblem; cover photo optional.
2. After it exists: teammates join -> "Developer" role with permission to edit the community's experiences.
3. Publish from Studio (File > Publish to Roblox > Create new experience) with **Creator = the community**. Name "Dead End Job" is OK only as a private placeholder - **must change before going public**. Description placeholder: "Work cursed night shifts. Survive until 6AM. Get paid. In development - private test build." Devices: Computer, Phone, Tablet, Console; VR off. Team Create ON. Private for now.
4. Team rule since Rojo: **nobody edits scripts directly in Studio**, only in the repo.

## Key constraints and facts
- **IP safety:** no names, characters, logos or terms from the show (*Dead-End Job*, Spider Staffing Agency, Mr. S, etc.). A planned job parodies a famous animatronic horror game: parody the mechanics only, 100% original characters.
- **Paid random items (Roblox policy):** if any random item is ever sold for Robux, directly or via currency bought with Robux, Roblox requires showing the odds, using PolicyService to restrict ineligible users, and no trading of results for value. Everything is currently planned as earned currency only.
- **Chat:** age check required for chat; off by default for under-9s. The design doesn't depend on chat.
- **Discovery (Roblox, June 2026):** the recommendation algorithm weighs 28-day retention, co-play and spend. Players need to keep coming back.
- **Blender files** don't go in Git (large binaries). Shared Drive folder; only import exports into Studio.

## Bao's working preferences
- Go slow, plan every step clearly. Explain the reasoning with real-world analogies.
- Ask before building previews/artifacts; he's conscious of credits.
- He often sends screenshots - guide him screen by screen.
