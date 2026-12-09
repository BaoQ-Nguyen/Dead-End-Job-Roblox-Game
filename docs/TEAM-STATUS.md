# TEAM STATUS BOARD (master copy)

The one shared status page for every Claude working on this game: the claude.ai chats, Cowork sessions, and Claude Code in VS Code.
**Master copy:** `C:\Dev\Roblox game\docs\TEAM-STATUS.md` (this file, in the GitHub repo).
**Mirror:** `claude/team-status.md` in the claude.ai "Roblox" project (for chats that can't reach this computer).

## Who's who (since 2026-12-02)
Bao talks to **one** agent: the Producer. The Producer runs the staff and keeps this board.

| Who | Where | Role |
|---|---|---|
| **Producer** | Claude Code main session (desktop app or VS Code, this repo; instructions in `CLAUDE.md`) | Plans, delegates to staff, checks their work, writes code, **owns every lane section below**, writes reports, brings decisions to Bao |
| Staff | Claude Code subagents in `.claude/agents/`, called only by the Producer | `game-designer` (design options + doc drafts after Bao decides), `publisher` (Roblox/business research, setup guides), `level-builder` (map in Studio via MCP), `fx-animator` (effects + placeholder animation in code), `qa-tester` (playtests, QA reports), `code-reviewer` (read-only review). Staff never edit this board. |
| Consultants | claude.ai "Roblox" project chats (old Game Design chat, old Business & Setup chat, quick-questions chat) | Brainstorming and questions with Bao. **Read-only on lanes.** May add Cross-lane items addressed to "Producer". |
| Art (planned, Phase 4) | Not active yet | Image AI (Higgsfield/OpenAI), Blender MCP, the human artist. Starts after the prototype is fun. |

Lanes below are areas of work (Design, Business, Code), all kept up to date by the Producer.

## PROCEDURE
**A. Read this board first, every session / every message from Bao.**
- Producer: at the start of every session (CLAUDE.md says so) and before starting new work.
- Consultants: read the master through the computer connection (`C:\Dev\Roblox game\docs\TEAM-STATUS.md`). If the computer can't be reached, read the project mirror `claude/team-status.md` and tell Bao it may be out of date. If you read the master and the mirror is older, overwrite the mirror with the master.

**B. Updating (Producer only).**
1. Re-read the file right before editing.
2. Replace the changed lane(s) with the current state (short bullets, latest state not history).
3. Add one dated line at the top of the Change log (`YYYY-MM-DD HH:MM Producer: what changed`). Keep ~15 lines; delete the oldest.
4. Tick Cross-lane items that are done.
5. Commit the board with the work it describes (ask Bao before pushing).

**C. Consultants.** Never edit lane sections. To hand something over (an idea Bao liked, a researched fact), add a Cross-lane item `Consultant → Producer: ...`, then update the mirror. Bao decides; the Producer records decisions.

**D. Reports.** The Producer writes `docs/reports/YYYY-MM-DD-<topic>.md` (template in `docs/reports/README.md`) for each milestone or session that changed code, the Studio place or a decision. `qa-tester` and `publisher` write their own reports.

**E. Sources of truth.** Design: `docs/00-decisions.md` (newest rounds win) and `docs/02-prototype-spec.md` (what to build now). Business background: `docs/handover/business-setup-handover.md`.

---

## Design lane (updated 2026-12-02, Producer)
- 2026-12-02: medkit revive hold = same 3s for self-revive and teammate revive (Round 15).
- **Phase 1 design mostly done; Phase 2 grey-box prototype started.**
- Core rule: finish tasks before their timer runs out. Missed task = Manager comes out and knocks down nearest player ("YOU'RE FIRED!"). Medkit revives (self or teammate), otherwise FIRED screen then spectate. Donut stuns him. Tiers 50x/100x/200x/500x.
- Prototype answers given to Code: donuts hidden like medkits (2/shift, carry 1); shouts "YA!" (charge) + "AISH!" - no real profanity; no player sprint; Manager speed 14 + telegraphed charge (~26 speed, ~2s, cooldown ~5s); solo medkit boost 50%; downed crawl ~2; shove range 6 / push 8.
- Store "Moonlight 24 (달빛24)" sky blue + white; Manager design approved (catalog R15 parts + our own shirt/face/glowing glasses). Art briefs (EN + VI) in `docs/`.
- Platforms: PC + mobile + console. VR off.
- Later (not blocking prototype): launch classes, hub, 3-minute first session, game name, clean design doc.

## Business lane (updated 2026-12-09 23:50, Producer)
- Done: GitHub repo `BaoQ-Nguyen/Dead-End-Job-Roblox-Game` (private, personal-account remote); git email typo fixed and verified. Rojo 7.7.1 pinned in `rokit.toml`; Rojo plugin installed in Studio.
- **Done 2026-12-09: Roblox Community "Nightweaver Studio" created** (owner BaoPe, spider emblem, 1 member so far, no bio yet). Renaming = 100 Robux, max once per 90 days.
- **Done 2026-12-09 ~23:31: "Dead End Job" transferred to Nightweaver Studio** (Community ID 777836681), Bao's choice, per `publisher` guide `docs/reports/2026-12-09-move-place-to-community.md`. Producer verified in Studio: same placeId 71132916996452 / universeId 10778216437, CreatorType = Group 777836681, still private, synced code still in the place. Can't go back to a personal account; no re-transfer for 30 days.
- **Done 2026-12-09: Team Create ON** (Studio > Experience Settings > Basic Info; Drafts Mode OFF). **Devices** set in Creator Hub > Dead End Job > Advanced settings > Device type: Desktop, Mobile, Tablet, Console ON; VR to be unticked (Bao to confirm saved). Age "All ages" / Region "All regions" left as default; age setting is a pre-release decision (Bao + Design).
- Next: teammates join -> "Developer" role (Edit + Publish games). Still open (Bao): optional settings (all off for now), verification level, Developer role permissions.
- Latest Business report: `docs/reports/2026-12-09-move-place-to-community.md`.
- Then: add coder as GitHub collaborator; write his PC setup guide (Git, VS Code, Rokit `rokit install`, `rojo plugin install`, extensions); team rule "git pull before connecting Rojo".

## Code lane (updated 2026-12-09 23:50, Producer)
- **Milestone 1 (Rojo setup) DONE + reviewed.** `code-reviewer` found no must-fix issues; cleanups done (tier type, `DownedTimeLimit`, locked config tables via `src/shared/Util/DeepFreeze`). Config matches spec.
- **luau-lsp set up** (VS Code extension + git-ignored `.vscode/settings.json`, sourcemap auto-built). `src` checks with 0 errors. Rule: require by path (server) or `WaitForChild` without `:: ModuleScript` (client) so types reach the editor.
- If Studio looks out of date: check for an old `rojo serve` still running (`Stop-Process -Name rojo`), restart it, click Connect.
- **Rojo now syncs into the Community-owned Team Create place** (same place, verified 2026-12-09: add + delete of a test file reached Studio). Team rule: only one person runs Rojo into the Team Create session at a time.
- Next: **Milestone 2 (grey-box store) is unblocked**: waiting on Bao's go-ahead. Later (Milestone 3): compare `ContextActionService` vs Roblox's newer Input Action System before writing input code (CLAUDE.md names CAS; Bao decides).
- Latest report: `docs/reports/2026-12-02-milestone-1-review-fixes.md`.

## Cross-lane items (open)
- [x] Business → Code/Bao: **before Milestone 2** - Community created (DONE 2026-12-09: "Nightweaver Studio"), place under the Community (DONE 2026-12-09: transferred, still private), Team Create ON, Devices = Computer + Phone + Tablet + Console (VR off), private. Then Bao opens that place and reconnects Rojo. All done 2026-12-09 (VR untick: Bao to confirm saved).
- [ ] Business: experience name must not be "Dead End Job" before going public. Final game name undecided (Design + Bao).
- [ ] Business: teammates get Developer role; coder gets GitHub access.
- [x] Business → Code: commit + push all outstanding work (repo has ~1 week uncommitted + 1 unpushed commit), including `docs/reports/2026-12-01-business-setup-status.md`. Done 2026-12-01 by Claude Code (3 commits, pushed to `origin/main`).
- [ ] Design: add console line to the Vietnamese art brief (file was open in Word).
- [x] Consultant → Producer: team restructure (2026-12-02). Claude Code is now the Producer with 6 staff agents (`.claude/agents/`), see Who's who + CLAUDE.md. Start a fresh Claude Code session to load them; check the Roblox Studio MCP shows as connected (`/mcp`). Commit `.claude/`, `CLAUDE.md`, `docs/handover/` and this board with the next piece of work. Done 2026-12-02 by Producer: all 6 staff load, Studio MCP connected (place "Dead End Job"), restructure committed + pushed.
- [x] Code → Business/Bao: Rojo is synced into cloud place "Dead End Job" (placeId 71132916996452). Is this the final Team Create place, or will code move to a new Community-owned place? Answered 2026-12-09: same place, transferred to Nightweaver Studio; Rojo project unchanged.

## Change log (newest first, ~15 lines max)
- 2026-12-09 23:50 Producer: Team Create ON, devices set, Rojo reconnected and sync verified in the Community-owned place; Milestone 2 unblocked; guide corrected (devices live in Creator Hub > Advanced settings).
- 2026-12-09 23:40 Producer: Bao transferred "Dead End Job" to Nightweaver Studio (Path A); verified in Studio (same IDs, CreatorType Group, code intact); guide labels corrected; place question ticked.
- 2026-12-09 23:15 Producer: `publisher` wrote guide for moving the place under the Community (recommends ownership transfer); Producer re-checked the official transfer page. Waiting on Bao.
- 2026-12-09 23:00 Producer: Bao created the Roblox Community "Nightweaver Studio"; Business lane + Milestone 2 cross-lane item updated.
- 2026-12-02 00:45 Producer: luau-lsp set up with Bao; fixed Hello test scripts' requires (configs showed as `any`); `src` checks clean; Play test OK.
- 2026-12-02 00:30 Producer: code-reviewer reviewed Milestone 1 (no must-fix); fixed tier type, `ReviveTime` -> `DownedTimeLimit`, locked config tables, unit comments; Bao decided medkit hold 3s for self + teammate (Round 15). Report `docs/reports/2026-12-02-milestone-1-review-fixes.md`.
- 2026-12-02 00:16 Producer: first Producer session - verified staff agents + Studio MCP; committed team restructure and pushed (incl. Milestone 1 commit fc3d769); ticked restructure item.
- 2026-12-02 00:10 Consultant: restructure - Claude Code = Producer (owns all lanes), added `game-designer` + `publisher` agents, chats become read-only consultants; CLAUDE.md Producer section; business handover copied to `docs/handover/`.
- 2026-12-01 23:55 Other: added Code staff subagents (`.claude/agents/`) + planned Art lane to Who's who; cross-lane note for Code.
- 2026-12-01 23:35 Code: Milestone 1 DONE - Rojo live sync verified in Studio; config updated (YA!/AISH!, donut supply); report updated.
- 2026-12-01 23:23 Code: committed + pushed all outstanding work (design docs, board + reports, Milestone 1 code); wrote report `docs/reports/2026-12-01-milestone-1-rojo-setup.md`; Code lane rewritten.
- 2026-12-01 23:21 Business: wrote report `docs/reports/2026-12-01-business-setup-status.md`; asked Claude Code to commit + push outstanding work.
- 2026-11-26 21:35 Design: donut supply decided (hidden, 2/shift); Manager shouts YA!/AISH! (kid-safe). Spec + decisions updated.
- 2026-11-26 21:30 Design: moved the master board into the repo (this file) so Claude Code can use it; added Code lane, procedure, and `docs/reports/`.
