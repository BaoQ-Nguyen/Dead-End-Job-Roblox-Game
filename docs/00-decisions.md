# Decision Log

Working title: TBD (placeholder: "Dead End Shift")
Inspired by (not a copy of) the Netflix K-drama *Dead-End Job*. Use NO names, characters, logos or terms from the show.

This file records design decisions as they are agreed. Newest at the bottom of each section.
Claude Code: treat anything here as the source of truth. Do not build features that are not in docs/.

---

## Design pillars (from Bao)
1. **Viral-worthy first** - the first 5 minutes must hook a new player instantly.
2. **Replayability** - every shift should play out differently.
3. **Simple to learn, challenging to master** - hard enough that players *want* better gear.
4. **Gacha / gambling hook** - risk vs reward is part of the core loop.
5. **Fun first, revenue later** - monetisation and cosmetics are designed only after the game is fun.

## Agreed decisions (2026-11-19)

| Area | Decision |
|---|---|
| Players | Co-op 1-4 players per shift, solo allowed |
| Audience | Mostly 9-16 on Roblox; mobile-friendly |
| Tone | Tense + funny: Doors-level scares mixed with dark comedy. No gore. No suicide themes. |
| Setting | Korean night city: neon convenience stores, Hangul signage, rainy alleys |
| Long-term goal | Pay off your debt = "win", then **prestige**: restart with a bigger debt plus permanent perks |
| Gacha | **Contract roulette**: before a shift, spin for a random pay multiplier + random curse modifier. **Mystery crates**: random-rarity items |
| Items / upgrades | **Consumables per shift** (bought before each shift, used up during it) |
| Death | Downed state -> teammates can revive within a time window (Easy 30s, Hard 15s). If nobody revives you in time -> you become a **ghost helper** who can spot anomalies for the team. You lose your share of that shift's pay. (Paid self-revive with Robux = later, revenue phase.) |
| Dev time | Bao: 5-10 hours per week |

## Agreed decisions (2026-11-19, round 2)

### Progression: player levels
- Permanent progression = **player level**. Leveling up permanently **unlocks new item types** in the shop. Each copy of an item is still a consumable bought with cash before a shift.
- EXP sources:
  - Time played (counts **active** time only, to stop AFK farming)
  - Shift result: EXP for a win, smaller EXP for a loss
  - **Friends multiplier**: bonus EXP when playing with Roblox friends / a full squad
  - **Contribution EXP** from the end-of-shift scoreboard: tasks done, task speed, deaths (fewer = better), teammates revived, anomalies spotted, etc.
- Design principle: **playing together is always rewarded more than playing solo.** No pay bonus for solo.

### End-of-shift scoreboard + MVP + funny titles
- After every shift: a scoreboard showing each player's stats + an **MVP**.
- Every player gets a **funny title** based on their stats. Examples:
  - "Mr. Undead" - died the most
  - "The Sloth" - did the fewest tasks
- Rule: **every player gets a title**, including positive ones (e.g. most revives, fastest tasks), so last place feels funny, not humiliated. Titles must be playful, never mean (young audience).
- Titles should never reward bad play (e.g. no extra EXP for dying the most).

### Mystery crates
- Contain **rare consumables** that are not sold in the shop (e.g. "Golden Talisman" that blocks one death). Bought with earned cash only for now.

### Solo players: medkits
- **Medkits** are loot found during a shift. Carrying one = a free self-revive when downed.
- Solo players get a **boosted medkit drop chance until they find their first medkit** in that shift; after that, drop rate returns to normal.

## Agreed decisions (2026-11-19, round 3)

### Hub
- The agency + surrounding neon alley is a **shared social hub**: players see each other, form squads, show off titles.
- Built to host future features: events, roulette wheels, spinning wheels, crates, etc.

### Currency
- Plain **cash with a "$" symbol**. No made-up currency.

### First-time player flow (proposed by Bao, refined - Bao to confirm refinements)
1. **Intro cutscene on first join** - short (<= 30s), in-engine: tiny room at night, debt collector text, flyer under the door. Skippable.
2. Player lands in the **hub**. Pop-up recommends a **~5 min tutorial shift**. Player can start it or skip.
3. Refinements (pending Bao's OK):
   - Frame it as a **"Trial Shift"** that pays **real cash + a free crate**, not as a "tutorial", so players want to do it.
   - The Trial Shift starts from a **van/elevator in the hub** that groups anyone who hops in within a short countdown (max 4), so new players who arrive together can do it together without forming a party first.
   - **Veterans can hop in as "Mentors"** for bonus EXP (fits "playing together is rewarded").
   - Players who skip get a **"Rookie" safety net** for their first few shifts: when an anomaly appears, the matching rule in their rulebook glows.

## Agreed decisions (2026-11-20, round 4)

### Shift structure
- ~~Normal shift length: 10-12 minutes.~~ **CHANGED 2026-11-20:** start **short - about 5-6 minutes** per normal shift (Trial Shift ~4 min). Test with players; lengthen only if it feels too fast.
- In-game clock runs midnight -> 6AM, so roughly **1 in-game hour = 1 real minute**.
- Shift length must be a **single config value** (and other timers like the mimic's ~60s alone trigger should be config values too) so tuning is a one-line change.
- **Contract tier only changes difficulty** (more anomalies, stricter rules, nastier entities). It does not change the base shift length.
- **Time crunch** (shorter timer) is an optional extra difficulty effect at higher tiers (or a roulette curse), never a staple of every shift.

### Shift modes (each job picks its mode)
- **Survival mode** - survive until the clock hits 6AM; tasks add pay.
- **Quota mode** - complete a task quota before time runs out.
- Jobs are not limited to what the show had: we add our own original jobs for variety.
- Idea from Bao: a **night-security-guard job** in the style of a famous animatronic horror game (parody). Must use 100% original characters, names and designs - parody the *mechanics* (cameras, doors, power), never copy the characters.

### Breaking a shift rule
- Shift rules = the rules in that shift's rulebook (e.g. "do not serve a customer with no reflection").
- Breaking a rule = **instant consequence**: the entity comes for the rule-breaker. (Chosen because it is the funniest.)
- Separate from rules: cheating/exploits are handled technically (server-authoritative code), not as a game mechanic.

### Architecture note for Claude Code
- Jobs should be **data-driven**: each job is a definition (mode, duration, map, task list, rule pool, entities, difficulty scaling) so new jobs are mostly new data, not new systems.

## Agreed decisions (2026-11-20, round 5)

### Communication
- **No ping wheel** (Bao's call): players already use Roblox text chat, in-game voice, or Discord.
- Design guideline kept: core rules/tasks should still be *doable* without chat (e.g. GREET button, trapped player banging on walls), because many young players can't chat without an age check.

### Job 1 (convenience store) - working draft
- Mode: Survival until 6AM. Boring tasks (restock, till, mop, trash, freezer check); horror comes from the rules.
- Rule pool ~12 rules. Trial Shift always uses the same 3. Normal shifts randomly draw 5.
- Rule 4 reworked for no-mic players: "If the door chimes but no one is there, **press the GREET button at the counter** anyway." (Korean stores greet every customer.)

### Consequences of breaking a rule
- **Different consequence per rule / per job.** Some jobs have an **entity that hunts players**; some have **punishing events** (e.g. lights out, doors lock, pay deducted, items stolen).

### The Mimic -> PARKED (2026-11-21), see 'Parked ideas'

### Shove (Bao's idea) - AGREED
- **Shove button** with a short cooldown (anti-spam). Pushes a teammate; made for friends trolling each other.
- Mimics cannot be shoved (tell).
- **No limits** (Bao's call, 2026-11-20): full-strength shove on everyone, strangers included. Chaos is the point.
- Watch after soft launch: if dislikes/reports mention griefing, revisit.

## Agreed decisions (2026-11-20, round 6) - ECONOMY (draft numbers, tune in playtests)

All numbers below are starting values. They must live in **one economy config module** so they can be tuned without touching game logic.

### Pay
- Minimum wage $10 per in-game hour; a shift = 6 in-game hours -> $60 at 1x.
- Contract tiers (pay per shift / unlock level): 10x $600 (L1), 50x $3,000 (L3), 100x $6,000 (L8), 200x $12,000 (L15).
- **Every survivor gets the full pay** - no splitting in co-op.
- **Squad bonus (Bao):** pay goes up with squad size. Draft: 1 player x1.0, 2 players x1.1, 3 players x1.2, 4 players x1.3.
- Contribution bonus for MVP / top contributors.
- Currency shown as plain "$".

### Debt
- Starting debt ~**$50,000**. Target: first payoff in ~**4-5 hours** of play.
- Wallet and debt are separate. Players **choose** when to pay at an **ATM in the hub** (pay debt vs gamble on crates/roulette).
- **Installment deadlines (Bao):** debt is paid in installments, each due every **5 in-game days**. Installments **grow** as you progress (they keep pace with higher-tier pay).
- **Early payment = reward. On time = nothing. Late = pay extra** (late fee).
- Draft schedule for $50,000: $2,000 -> $4,000 -> $6,000 -> $8,000 -> $10,000 -> $20,000.

### Contract roulette
- Spin gives a **pay bonus** (+0%, +25%, +50%, x2, rare x3 jackpot) paired with a **curse** (lights flicker, double anomalies, time crunch, no flashlight...). Bigger bonus = nastier curse.
- After spinning, player can **accept** or **decline** (play the standard contract).
- **One free spin per day**; extra spins cost cash.

### Spending
- Consumables: ~5-15% of a shift's pay at the player's tier.
- Crates: ~one shift's pay.

### Pay when you die
- Downed and **revived** -> earn **normal** pay.
- Becomes a permanent ghost and the **team loses** -> earns **nothing**.
- No consolation pay for ghosts for now (otherwise ghosts need extra jobs to justify it).

### Economy follow-ups - AGREED (2026-11-20)
- **1 in-game day = 1 shift.** Debt deadlines count shifts, never real time (time away never hurts you).
- **Free roulette spin resets every real-life day** (daily login hook).
- Permanent ghost + team **wins** -> $0 pay, but keeps EXP for useful ghost actions (spotting, clues).
- **Lost shift** -> $0 pay for everyone + small EXP.
- **Early payment reward:** bonus EXP + 1 free roulette spin (non-cash).
- **Late fee:** +10% of the installment, +10% more per extra day late, **capped at +50%**.
- When late, the **Debt Collector NPC** appears in the hub and follows the player around taunting them (comedy). Late never deletes progress or locks the player out.

## Round 7 (2026-11-21) - SIMPLIFICATION PIVOT (Bao + teammate)

### Why
- The design was getting too complicated to understand. Hit Roblox games have a **simple premise you get instantly**, with **depth underneath** so it doesn't get repetitive.
- There was no **social-flex** system (things players show off to others), which drives exposure.

### New rules for the whole design
- **One-sentence premise:** work cursed night shifts, follow the rules, survive till 6AM, get paid.
- **Progressive disclosure:** a new player only needs to know *do tasks, follow the rules on screen, survive*. Everything else (roulette, classes, levels, debt, shop) is introduced later, one at a time, in the hub after shifts. Players learn as they go.
- **Tutorial <= 3 minutes total**, including a short real shift.
- Rules must be **short and visual** (a few words + an icon), because many young players skip text.
- **The Mimic is parked** (see Parked ideas) - future event/update candidate.

### Social flex (direction agreed, details pending)
- Teammate's idea: a **class system** with ranks/rarity that boosts stats, and is visible to others.

### Pending Bao's decisions (proposed by Claude)
- Launch-version simplifications: debt = progress bar + Pay button + Debt Collector (installments/late fees parked); permanent death = spectate (ghost helper parked); mystery crates replaced by class pulls.
- Class system details (rarity tiers, duplicates level up a class, visible overhead tag).
- Team roles for the 3-person team.

## Round 8 (2026-11-21)

### Team
| Person | Role |
|---|---|
| Bao | Lead / game designer: owns docs + priorities, integrates in Studio, runs playtests, directs Claude Code. Grey-boxes map layouts before art. |
| Artist | Blender: maps, props, characters, cutscenes. First job: the convenience store (modular kit) + intro cutscene. |
| Coder (3rd member) | Owns UI/HUD + game feel (animations, sound, camera) and reviews Claude Code's output. |
| Community (later) | Bao's girlfriend - Discord, TikTok/Shorts, playtest organising. Starts after the game design is done. |

### Shift design principle
- Every shift: **simple goal + simple tasks**, but **fun, chaotic, with depth** (depth comes from rule combos, tiers, classes, team play - not from complicated controls).

### Worker Classes ("Employee Cards") - direction AGREED, numbers TBD
- Pulled at the agency. Rarity: Common > Rare > Epic > Legendary > Mythic.
- **Duplicates level up a class** (Lv1-3 perks).
- Visible above the player's head (class + rarity glow), with last shift's title, level, and DEBT-FREE crown after prestige.
- Perks stay **small** (better, not easy). Bao: prefer simple, understandable perks such as **money yield**; dropped "anomalies glow faintly".
- Draft perks: Part-Timer (Common) faster tasks; Night Owl (Rare) longer flashlight; Exorcist Intern (Epic) salt stuns longer; Retired Shaman (Legendary) +% shift pay; Mythic idea: small pay bonus for the **whole squad** (makes Mythic players popular teammates).

### Tools / collaboration
- GitHub repo for code + docs (Bao creating).
- Team Create in Studio for building (Bao + artist + coder).
- Plan: code lives in Git (files, later synced with Rojo); maps/builds live in the Team Create place.

## Round 9 (2026-11-22) - LAUNCH SCOPE LOCKED

| System | Launch version (v1) | Later update |
|---|---|---|
| Debt | One big **debt bar + Pay button** at the hub ATM. **Debt Collector NPC** taunts players who ignore it. | Installments, deadlines, early reward / late fees (round 6 design kept for later) |
| Death | Revive window (Easy 30s / Hard 15s). If not revived -> **spectate** teammates until shift ends. | Ghost helper |
| Gacha | **Contract roulette** + **class pulls**. | Mystery crates |
| Class pull intro | Every new player gets **1 free class pull right after the Trial Shift**. This is how the class system is introduced - no reading required. | - |
| Shop | **4 items** (draft: Energy Drink, Flashlight Battery, Salt, Medkit). | Rest of the item list |

(Supersedes the 'Pending Bao's decisions' list in Round 7.)

## Round 10 (2026-11-23) - SHIFT REDESIGN: ONE RULE (Bao)

### The only rule: finish your tasks on time
- Replaces the rule-card system (too many rules, too much to build and draw). The old rule pool is parked.
- Every task that pops up has its **own time limit**. Fail to finish it in time -> the **monster (the Manager)** appears and attacks.
- **Warning effects** as time runs out: lights flicker, the store shakes a bit. (Cheap to build: code/effects, no new art.)

### The villain: THE MANAGER (Bao)
- The abusive boss: "You didn't finish your task!!!" Fits the whole theme.
- Look: funny at a distance (old, bald, fat boss), genuinely scary up close.

### Manager behaviour - AGREED (2026-11-23)
- **Each missed task = the Manager comes out and knocks down 1 player.** 3 overdue tasks -> he knocks down 3 players. After his last knockdown he yells **"GET BACK TO WORK!"** and returns to his office. (Replaces 'finish the overdue work' banish idea - no janky instant despawn.)
- Targets the **nearest player**. A downed player can't be knocked again; he moves to the next nearest.
- **While the Manager is out, task timers pause and no new tasks spawn** (prevents a death spiral). In-world: everyone freezes when the boss walks the floor.
- During calm phases he sits in his office, visible through the blinds.
- Stun item (salt replacement, TBD) stuns him briefly to protect a teammate. It never removes him.
- **No strike system.** One rule, one consequence, one dial.

### Knockdowns + revives - AGREED (2026-11-23)
- Knocked-down players have a **revive timer**. **Reviving requires a Medkit**: a medkit can revive yourself OR a teammate (a real choice).
- If nobody revives them in time -> out for the rest of that shift -> **spectate**.
- (Replaces: 'teammates can revive freely within the window'.)

### Difficulty - draft (tier ladder pending Bao)
- Difficulty = **task timer length + how many tasks appear at once** (+ revive timer length). Each task shows a countdown ring with seconds in the middle.
- Warning effects (lights flicker, store shakes) trigger when a task's ring is about to run out.
- Draft ladder: 50x long timers/few tasks/30s revive; 100x medium/more/25s; 200x short/many/20s; 500x very short/constant/15s.

### Trial Shift
- The Manager is **slow** in the Trial Shift, so new players have time to finish tasks / get away. New players see him at least once.

## Round 11 (2026-11-26)

### Medkits - AGREED
- **Trial Shift:** every new player is given 1 free medkit so they learn what it does.
- **After the Trial Shift:** medkits are **rare / hard to find** as loot in a shift (random hidden spot). Shop sells them (see 4-item shop). Solo first-medkit boost still applies.

### Stun item: DONUT - AGREED (replaces salt / coffee)
- Throw a donut at the Manager -> he stops to eat it (stun). Never removes him.

### The Manager look - AGREED
- **Fat, huge, ugly** as a running gag - funny from a distance, scary up close.

### Knockdown sequence - AGREED
1. Manager catches a player -> short grab moment, he shouts **"YOU'RE FIRED!"** -> player is **down**.
2. Downed player has a revive timer (medkit only - self or teammate).
3. Timer runs out -> **blurred, desaturated death screen** with big text (style inspired by GTA's "WASTED", but our own word - proposed **"FIRED"**) -> switch to **spectating**.
- Keep the grab short (~1.5s) so it doesn't stall the game.

### Shop - AGREED (2026-11-26): Energy Drink (speed 10s), Stopwatch (freeze one task timer 10s), Donut (stun Manager), Medkit (revive self or teammate).

### Tier ladder - AGREED (2026-11-26)
- **50x / 100x / 200x / 500x.** Harder tier = shorter task timers + more tasks at once + shorter revive timer. Task timers are constant *within* a tier.
- Draft unlocks: 50x L1, 100x L5, 200x L10, 500x L20.
- Pay per shift ($60 x multiplier): 50x $3,000 / 100x $6,000 / 200x $12,000 / 500x $30,000. Replaces the round-6 10x-200x table.
- **Debt must be rescaled** to match (round-6 $50,000 is too small vs 500x pay). Draft: **$250,000**, tune in playtests. All in the economy config.

## Round 12 (2026-11-26) - LOOK & FEEL

### Store (Job 1 map)
- **Layout approved:** storage (back left), Manager's office with window+blinds facing the floor (back centre), walk-in freezer (back right), back door to alley + dumpster between storage and office, back corridor, 3 wide aisles with loops around both ends, drink fridges left wall, ramen station front left, counter front right, glass doors front centre, tables outside.
- **Brand:** fictional chain **Moonlight 24 (달빛24)**. Vibe inspired by Korean chains (GS25 feel) but **no real brand names, logos or sign designs**.
- **Colour theme:** sky blue + white (moved away from purple, which reads as the real chain CU).
- No alcohol anywhere (drinks = soft drinks only).
- Aisles/doors sized for the huge Manager, not the player.

### The Manager - visual design APPROVED (ChatGPT concept sheet)
- ~2x player height, extremely fat and hunched, Roblox-style blocky limbs.
- White short-sleeve shirt with buttons straining/popping, sky-blue Moonlight 24 vest, too-short navy tie, MANAGER name badge.
- Bald with greasy comb-over, small round glasses that **glow solid white** (emissive), unnaturally wide toothy grin.
- Props: clipboard ("Store Check" list) + stopwatch.
- Two states: calm (sits in office, watching through blinds) and angry/chasing (mouth open shouting, glasses blazing).
- ~~Production plan: custom Blender model.~~ **CHANGED 2026-11-26 (Bao):** build the Manager from **Roblox catalog avatar parts** (body, head, hair) on a standard R15 rig, scaled ~2x, plus **our own** custom clothing (Moonlight 24 shirt/vest with MANAGER badge), our own face, and Studio-made props (glowing neon glasses, clipboard, stopwatch). Standard R15 rig = Roblox animations + pathfinding work out of the box; custom anims only for grab + "YOU'RE FIRED!", donut stun. Full custom model = optional later upgrade.
- Avoid catalog items with other creators' logos/branding (e.g. arm logo, 3-stripe shoes). Record every catalog asset ID used, since third-party items can be removed.

## Round 13 (2026-11-26) - PLATFORMS
- Target platforms: **PC, mobile (phone/tablet) AND console (Xbox/PlayStation)**. Must run well on all. (VR not supported.)
- Every action must work with **mouse/keyboard, touch, AND gamepad** (tasks = one hold button; shove, items, throw donut each mapped to gamepad buttons; menus navigable with a controller).
- UI must be readable from a sofa on a TV (larger text, high contrast).
- Performance budget = low-end phones / older consoles.
- Design never relies on chat (already a rule) - chat is limited on console.
- Publish settings: tick **Console** in Devices (business chat to action).

## Round 14 (2026-11-26)
- **Donuts:** hidden around the store like medkits (prototype: 2 per shift, carry max 1). Shop selling donuts = later.
- **Manager shouts:** Korean flavour but kid-safe. Charge warning "YA!" (야!), frustration "AISH!". Bao asked for "Shibal" - not used: it's real Korean profanity (= f***), breaks Roblox rules for a 9-16 audience and would be filtered/moderated.

## Round 15 (2026-12-02)
- **Medkit revive hold time:** the same hold (3s at 50x) for both a self-revive and reviving a downed teammate.

## Open questions (to resolve in Phase 1)
- Game name.
- Medkits in co-op: same drop rate, and can a medkit also be used on a teammate?
- Full list of funny titles + exact EXP values (balance pass later).

## Parked ideas (maybe later)

### Rule-card system + 10-rule pool (parked 2026-11-23)
- Replaced by the single 'finish tasks on time' rule. Old draft pool: no reflection don't serve; door chime press GREET; phone rings 3x don't answer; lights flicker stand under a light; music changes freeze; freezer above 0 don't open; knocking on staff door don't open; customer wants item we don't sell point to exit; shelves rearranged fix before 4AM; 3AM everyone behind the counter. Candidates for future events/jobs.

### The Mimic (parked 2026-11-21: too complex for new players / young kids; candidate for a future event or update)
- **Rare event.** Not every shift has mimics at all (job decides). At most 1 per shift at low tiers; more / shorter timers at high tiers.
- Trigger: a player is **alone for ~60s** (far from all teammates, out of sight), e.g. while doing tasks.
- That player is **secretly teleported** to a hidden spot inside the store and trapped.
- A **mimic wearing their avatar** (server NPC using their HumanoidDescription) takes their place.
- The team must **find and free the real player** before a timer runs out. If time runs out, the **mimic transforms and attacks**.
- **Trapped player:** can **spectate teammates** AND give clues (bang on walls = muffled thumps, flicker a nearby light).
- **Tells:** mimic has learnable tells, ideally tied to rules (no reflection - links to Rule 1; does tasks wrong). **Mimic cannot be shoved** - a key tell.
- **Items:** consumables (e.g. salt) can reveal or **stun** the mimic, but it only goes away when the real player is found.
- **After rescue:** the mimic **flees** and can return later in the same shift, but only after a **long cooldown**.
- **Disabled** in solo shifts and in the Trial Shift.

- High-tier mimics fake a stumble when shoved, so shove isn't a guaranteed reveal. Parked because it needs extra explanation for players. Revisit if squads find mimics too easily.

## Roadmap
| Phase | Goal | Gate to move on |
|---|---|---|
| 0 Setup | Studio + Claude Code MCP connected | DONE 2026-11-19 |
| 1 Design doc | Pillars, core loop, first 5 minutes, rules system, Job 1, economy | Bao can explain the game in one sentence + walk through a first session |
| 2 Grey-box prototype | Job 1 in plain blocks, solo, tasks + rulebook + 2-3 anomalies | Friends ask for another round unprompted |
| 3 Core loop | Agency hub, pay/debt, roulette, consumables, crates, co-op, revive, saving | The full loop feels good |
| 4 Polish | Lighting, audio, entities, mobile controls, onboarding, thumbnail | Looks clickable |
| 5 Soft launch | Small release, watch retention | Players return next day |
| 6 Revenue & content | Robux items, cosmetics, Job 2+ | - |

Note for revenue phase: if crates or roulette spins are ever sold for Robux (or for currency bought with Robux), Roblox's paid random items policy applies (show odds, use PolicyService, no trading results for value).
