# Phase 2 - Grey-box prototype spec (v1, 2026-11-26)

Goal: prove the core shift is FUN before any art, economy, hub or classes.
Gate to finish Phase 2: friends play it and ask for another round without being prompted.

## In scope
- Grey-box convenience store (plain parts) matching the approved floor plan (see docs/00-decisions.md Round 12).
- One shift at **50x difficulty only**, 1-4 players (co-op must work; solo must work).
- Shift clock 12AM -> 6AM, **6 real minutes** (config value).
- Tasks with countdown rings; missed task -> Manager knocks down nearest player.
- Manager (placeholder: scaled-up R15 dummy, ~2x) with office idle, chase, knockdown, return.
- Knockdown -> revive timer -> medkit revive (self or teammate) -> else FIRED screen -> spectate.
- Items: Medkit, Donut (stun). (Energy Drink + Stopwatch = stretch.)
- Shove.
- End screen: "SURVIVED" (someone alive at 6AM) or "ALL FIRED".

## Out of scope (do NOT build yet)
Hub, money/pay, debt, shop, roulette, classes, levels/EXP, saving (DataStore), scoreboard titles, Trial Shift, cutscene, art, sound polish, other jobs.

## Tasks (prototype)
All tasks use **ProximityPrompt with HoldDuration** (works on PC, mobile and gamepad out of the box).

| Task | Flow | Hold | Timer (50x) |
|---|---|---|---|
| Mop spill | Spill appears on floor -> hold on it | 3s | 25s |
| Serve customer | Customer NPC (simple block) appears at counter -> hold at till | 2s | 30s |
| Restock shelf | Shelf glows empty -> pick up box in storage -> carry to shelf -> hold | 1.5s + 1.5s | 45s |
| Take out trash | Bin full -> pick up bag -> carry out back door -> hold at dumpster | 1.5s + 1.5s | 45s |
| Check freezer | Alarm -> hold at freezer panel | 3s | 30s |

Build order: Mop, Serve, Restock first. Trash + Freezer after the loop feels right.

Spawning (50x): a new task every ~15s, max 3 active at once. First task at 0:10. Never spawn while the Manager is out.

Countdown ring: billboard over each task + edge-of-screen indicator, seconds in the middle, green -> red.
Warnings: when any task is under 5s: lights flicker; under 2s: small camera shake.

## The Manager (prototype)
- Idle: sits in his office (visible through the window).
- Trigger: each missed task adds 1 to his "knockdown quota". While quota > 0 he is out.
- While he is out: **task timers pause, no new tasks spawn**.
- Targets the **nearest standing player** (PathfindingService, agent sized for him).
- **Speed (decided 2026-11-26):** players have NO sprint. Manager base chase speed **14** (slower than player walk 16 - he's fat, he waddles). When he has line of sight to his target within ~25 studs he does a **telegraphed charge**: stomps + shout (~0.7s warning), then bursts to **~26 speed for ~2s**, cooldown ~5s. Players survive by dodging around shelves (the loops), donuts, and Energy Drink. All values in ManagerConfig, tune in playtests.
- On catch: ~1.5s grab, shout "YOU'RE FIRED!" (text bubble for now), target goes down. Quota -1.
- Quota hits 0 -> shouts "GET BACK TO WORK!" -> walks back to office -> task timers resume.
- If every player is down/fired -> shift lost.
- Donut: thrown item; on hit he stops ~4s to eat it (stun). Never removes him.
- **Donut supply (decided 2026-11-26):** donuts are hidden around the store like medkits - **2 per shift** at random hidden spots (TODO tune), carry max 1 at a time.
- **Shouts (Korean flavour, kid-safe):** charge warning **"YA!"** (야! = Korean "hey!"); frustration line **"AISH!"** (아이씨, the mild K-drama exclamation). No real profanity anywhere (audience 9-16, Roblox rules).

## Downed / revive / spectate
- Downed: crawl very slowly (speed ~2), revive timer 30s (50x).
- **Revive needs a Medkit**: holder can use it on self, or hold on a downed teammate. Same 3s hold either way (decided 2026-12-02).
- Timer runs out -> blurred/desaturated screen + big "FIRED" text -> spectate a living teammate (cycle with left/right).
- Medkit supply (prototype): each player starts with 0; **1 medkit spawns at a random hidden spot** each shift; solo players get a **50%** chance of a second one until they find the first. (Trial Shift free medkit comes later.)

## Shove
- One button, short cooldown (~2s). Pushes the nearest player in front (range ~6 studs, push ~8 studs - funny, tune). If they are carrying a box/bag, they drop it.

## Controls (all platforms)
| Action | Keyboard/mouse | Gamepad | Mobile |
|---|---|---|---|
| Tasks / pick up / revive | ProximityPrompt (E) | ProximityPrompt (X / Square) | tap prompt |
| Shove | F | ButtonB / Circle | on-screen button |
| Use item | Q / click | ButtonR1 | on-screen button |
| Spectate next/prev | arrow keys | DPad | on-screen arrows |

## Config (one place, everything tunable)
`src/shared/Config/ShiftConfig.luau`, `TaskConfig.luau`, `ManagerConfig.luau`, `ItemConfig.luau`.
Every number above lives there. No magic numbers in logic.

## Milestones (one at a time; Bao reviews + playtests each)
1. Project setup: Rojo (already pinned in rokit.toml, 7.7.1) - create default.project.json + folder structure + config modules. Hello-world sync works.
2. Grey-box store built in Studio (via MCP) from the floor plan, with named attachment points for task spots, office seat, medkit spots, spawn points.
3. Shift clock + task system with Mop, Serve, Restock + countdown rings + warnings.
4. Manager: idle, chase, knockdown, return; timers pause while he is out.
5. Downed/medkit/revive/FIRED screen/spectate + Donut + Shove + end screen.
6. Trash + Freezer tasks; full playtest with friends; tune Config.
