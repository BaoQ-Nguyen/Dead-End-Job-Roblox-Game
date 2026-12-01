# CLAUDE.md - Roblox co-op horror game (working title TBD)

## What this is
A co-op (1-4) Roblox horror game. Players work a night shift at a Korean convenience store ("Moonlight 24"), finish tasks before their timers run out, or the Manager comes out and knocks them down ("YOU'RE FIRED!"). Survive until 6AM.

## Team status board + reports (do this EVERY session)
Several Claudes work on this game (Game Design chat, Business & Setup chat, Cowork, and you). They stay in sync through `docs/TEAM-STATUS.md`.
1. **Start of every session:** read `docs/TEAM-STATUS.md` before anything else. Check Cross-lane items addressed to Code.
2. **After each milestone, or at the end of any session where code or the Studio place changed:**
   - write a report `docs/reports/YYYY-MM-DD-<topic>.md` using the template in `docs/reports/README.md`;
   - update ONLY the **Code lane** in `docs/TEAM-STATUS.md` (current state, short) and add a dated line to its Change log;
   - commit the report + board update together with the work.
3. If a design question comes up, add it to Cross-lane items as "Code → Design" and ask Bao - don't guess.
4. Follow the full procedure written at the top of `docs/TEAM-STATUS.md`.

## Source of truth (read before every task)
0. `docs/TEAM-STATUS.md` - what everyone is doing right now.
1. `docs/02-prototype-spec.md` - WHAT TO BUILD NOW (Phase 2). Scope wins over everything else.
2. `docs/00-decisions.md` - full design decision log (newest rounds override older ones).
Do NOT build anything outside the current milestone or listed as out of scope. If something is unclear or missing in the docs, ask Bao instead of inventing design.

## Working with Bao (important)
- Bao is the lead and is learning Roblox/Luau. Before coding, explain the plan and the reasoning in plain language (real-world analogies welcome). After coding, summarise what each new file/system does.
- Work **one milestone at a time**. Stop at the end of each milestone so Bao can playtest and review.
- Ask before large refactors, deleting files, or adding dependencies.
- Write code in full (no "rest stays the same" fragments).
- Be mindful of credits: don't re-read the whole repo unnecessarily.

## Tech setup
- Roblox Studio is connected through the built-in Roblox Studio MCP server (scripts, instances, playtesting, output log).
- Code lives in this repo as files, synced into Studio with **Rojo** (set up in milestone 1). Once Rojo is live, never edit scripts directly in Studio - edit files here.
- Maps/builds (parts, models) live in the Team Create place, not in Git.
- Git: personal account remote is already configured for this repo. Commit at the end of each milestone with a clear message; ask Bao before pushing.

## Code rules
- Language: Luau with `--!strict` where practical.
- Layout: `src/server` (ServerScriptService), `src/client` (StarterPlayerScripts), `src/shared` (ReplicatedStorage). Config modules in `src/shared/Config`.
- **Server-authoritative:** server owns the shift clock, tasks, timers, Manager, knockdowns, items. Clients only send requests (RemoteEvents) and render UI/effects. Validate every client request on the server.
- **Data-driven:** jobs/tasks/items defined as config tables so new content = new data, not new systems. No magic numbers in logic.
- **All platforms:** PC, mobile, console (Xbox/PlayStation). Use ProximityPrompts for interactions and ContextActionService for other inputs (keyboard, touch button, gamepad). UI must be readable on a TV and usable with a controller.
- **Performance:** target low-end phones and older consoles.
- **Never rely on chat** for gameplay.

## Content rules
- Audience mostly 9-16: no gore, no alcohol, no suicide themes. Scary + funny.
- Inspired by (not a copy of) a Netflix series: never use its title, characters, company names or logos. No real brand names/logos (e.g. GS25, CU).
- Don't insert Creator Store models/scripts without asking Bao (malware risk).
