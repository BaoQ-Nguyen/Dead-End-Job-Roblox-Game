# TEAM STATUS BOARD (master copy)

The one shared status page for every Claude working on this game: the claude.ai chats, Cowork sessions, and Claude Code in VS Code.
**Master copy:** `C:\Dev\Roblox game\docs\TEAM-STATUS.md` (this file, in the GitHub repo).
**Mirror:** `claude/team-status.md` in the claude.ai "Roblox" project (for chats that can't reach this computer).

## Who's who (lanes)
| Lane | Who | Owns |
|---|---|---|
| Design | Game Design chat (claude.ai project) | Mechanics, Manager, economy, classes, onboarding, art direction, `docs/00-decisions.md`, `docs/02-prototype-spec.md`, `CLAUDE.md` |
| Business | Business & Setup chat (claude.ai project) | Roblox Community, publishing, Team Create, roles, GitHub/Rojo tooling, naming/IP, Roblox policy, revenue, marketing |
| Code | Claude Code (VS Code, this repo) | Building the game: `src/`, `default.project.json`, Studio via MCP, reports in `docs/reports/` |
| Other | Any other session (e.g. Cowork) | Uses the lane of the job it's doing; if none fits, writes under "Other" in the change log |

## PROCEDURE (every Claude, every time)
**A. Start of every session / every new message from Bao: read this board first.**
- Claude Code: read this file at the start of each session (CLAUDE.md tells you to).
- Chats / Cowork: read the master through the computer connection (`C:\Dev\Roblox game\docs\TEAM-STATUS.md`). If the computer can't be reached, read the project mirror `claude/team-status.md` and tell Bao it may be out of date.
- Check **Cross-lane items** for anything addressed to your lane and deal with it or mention it to Bao.

**B. Whenever something changes (decision made, step finished, blocker found): update the board.**
1. Re-read the file right before editing (another Claude may have changed it).
2. Edit **only your own lane** (replace it with the current state, short bullets, latest state not history).
3. Add one dated line at the top of the **Change log** (`YYYY-MM-DD HH:MM Lane: what changed`). Keep the log to ~15 lines; delete the oldest.
4. Add/tick **Cross-lane items** when you need something from another lane or finished something asked of you. Never edit another lane's section.
5. Chats / Cowork: after editing the master, overwrite the project mirror `claude/team-status.md` with the same content. Do not commit or push; Bao or Claude Code commits.
6. Claude Code: commit the board update together with the work it describes.

**C. Claude Code only: write a report.**
At the end of every milestone, or any session where code/the place changed, write `docs/reports/YYYY-MM-DD-<short-topic>.md` using the template in `docs/reports/README.md`, then update the Code lane + change log. Reports are how Bao and the chats see exactly what was built.

**D. Rules between lanes.**
- Design questions found while coding go to Cross-lane items as "Code → Design" and Claude Code asks Bao before guessing.
- Business decisions that affect gameplay go to Cross-lane items as "Business → Design", and vice versa.
- Source of truth for design: `docs/00-decisions.md` (newest rounds win) and `docs/02-prototype-spec.md` (what to build now).

---

## Design lane (updated 2026-11-26 21:30, Game Design chat)
- **Phase 1 design mostly done; Phase 2 grey-box prototype started.**
- Core rule: finish tasks before their timer runs out. Missed task = Manager comes out and knocks down nearest player ("YOU'RE FIRED!"). Medkit revives (self or teammate), otherwise FIRED screen then spectate. Donut stuns him. Tiers 50x/100x/200x/500x.
- Prototype answers given to Code: donuts hidden like medkits (2/shift, carry 1); shouts "YA!" (charge) + "AISH!" - no real profanity; no player sprint; Manager speed 14 + telegraphed charge (~26 speed, ~2s, cooldown ~5s); solo medkit boost 50%; downed crawl ~2; shove range 6 / push 8.
- Store "Moonlight 24 (달빛24)" sky blue + white; Manager design approved (catalog R15 parts + our own shirt/face/glowing glasses). Art briefs (EN + VI) in `docs/`.
- Platforms: PC + mobile + console. VR off.
- Later (not blocking prototype): launch classes, hub, 3-minute first session, game name, clean design doc.

## Business lane (updated 2026-12-01 23:21, Business & Setup chat)
- Done: GitHub repo `BaoQ-Nguyen/Dead-End-Job-Roblox-Game` (private, personal-account remote); git email typo fixed and verified. Rojo 7.7.1 pinned in `rokit.toml`; Rojo plugin installed in Studio.
- PAUSED: Roblox Community (= studio name, not game name; NOT "Spider Agency"; no emoji; placeholder square emblem). Waiting on teammates to pick the name. Costs 100 Robux to create; renaming later = 100 Robux, max once per 90 days. Milestone 2 (Team Create place) stays blocked until this is done.
- Next: teammates join -> "Developer" role (edit experiences) -> publish place from Studio with Creator = Community, private, Team Create ON, devices Computer + Phone + Tablet + Console, VR off -> Bao reconnects Rojo to that place.
- Latest Business report: `docs/reports/2026-12-01-business-setup-status.md`. Business chat writes a report in `docs/reports/` for each working session from now on (Bao's request).
- Then: add coder as GitHub collaborator; write his PC setup guide (Git, VS Code, Rokit `rokit install`, `rojo plugin install`, extensions); team rule "git pull before connecting Rojo".

## Code lane (updated 2026-12-01 23:35, Claude Code)
- **Milestone 1 (Rojo setup) DONE.** Live sync verified in Studio (place "Dead End Job", placeId 71132916996452). Config matches latest spec (YA!/AISH!, donuts 2/shift carry 1).
- Rojo 7.7.1 crashed once in its file watcher; restart `rojo serve` + Connect if it happens again.
- Next: luau-lsp setup (Bao agreed). Milestone 2 (grey-box store) waits on Business: Team Create place.
- Latest report: `docs/reports/2026-12-01-milestone-1-rojo-setup.md`.

## Cross-lane items (open)
- [ ] Business → Code/Bao: **before Milestone 2** - Community created, place published (Creator = Community), Team Create ON, Devices = Computer + Phone + Tablet + Console (VR off), private. Then Bao opens that place and reconnects Rojo.
- [ ] Business: experience name must not be "Dead End Job" before going public. Final game name undecided (Design + Bao).
- [ ] Business: teammates get Developer role; coder gets GitHub access.
- [x] Business → Code: commit + push all outstanding work (repo has ~1 week uncommitted + 1 unpushed commit), including `docs/reports/2026-12-01-business-setup-status.md`. Done 2026-12-01 by Claude Code (3 commits, pushed to `origin/main`).
- [ ] Design: add console line to the Vietnamese art brief (file was open in Word).
- [ ] Code → Business/Bao: Rojo is synced into cloud place "Dead End Job" (placeId 71132916996452). Is this the final Team Create place, or will code move to a new Community-owned place?

## Change log (newest first, ~15 lines max)
- 2026-12-01 23:35 Code: Milestone 1 DONE - Rojo live sync verified in Studio; config updated (YA!/AISH!, donut supply); report updated.
- 2026-12-01 23:23 Code: committed + pushed all outstanding work (design docs, board + reports, Milestone 1 code); wrote report `docs/reports/2026-12-01-milestone-1-rojo-setup.md`; Code lane rewritten.
- 2026-12-01 23:21 Business: wrote report `docs/reports/2026-12-01-business-setup-status.md`; asked Claude Code to commit + push outstanding work.
- 2026-12-01 23:17 Business: Community creation paused until team picks a studio name (Milestone 2 still blocked on it).
- 2026-12-01 23:10 Business: took over Business lane; git email fix confirmed; resuming Community + publish setup.
- 2026-11-26 21:35 Design: donut supply decided (hidden, 2/shift); Manager shouts YA!/AISH! (kid-safe). Spec + decisions updated.
- 2026-11-26 21:30 Design: moved the master board into the repo (this file) so Claude Code can use it; added Code lane, procedure, and `docs/reports/`.
- 2026-11-26 21:20 Design: created shared board; added CLAUDE.md + prototype spec; Code started Milestone 1; Manager charge decided; console added.
- 2026-11-26 Design: art briefs (EN + VI); Manager from catalog parts; store brand Moonlight 24.
- 2026-11-22 Design: handover to Business chat (`handover/business-setup-handover.md` in the project).
