# Business & Setup status - 2026-12-01
Written by: Business & Setup chat (claude.ai project). Covers Business lane work from 2026-11-22 to today.

## Summary
Tooling is ready (GitHub repo, Rojo, Studio plugin). The Roblox Community is paused until the team picks a studio name, so publishing the place and Team Create (needed for Code's Milestone 2) are still blocked.

## What was done / changed
- GitHub repo `BaoQ-Nguyen/Dead-End-Job-Roblox-Game` (private). Remote uses the personal account (`https://BaoQ-Nguyen@github.com/...`) so it stays separate from the SuperMerch internship login. Git email typo fixed and checked (commit author `baoq.nguyen0111@gmail.com`).
- Rokit installed on Bao's PC; Rojo 7.7.1 pinned in `rokit.toml`; Rojo Studio plugin installed (`%LOCALAPPDATA%\Roblox\Plugins\RojoManagedPlugin.rbxm`). Note: locally installed plugins do not show in Studio's Manage Plugins window; that is normal.
- `default.project.json` + `src/` were created by Claude Code (Code lane), not by this chat.
- Team board `docs/TEAM-STATUS.md`: Business lane rewritten; mirror `claude/team-status.md` updated.
- No files in `src/` or the Studio place were changed by this chat.

## Facts checked (Roblox, Dec 2026)
- Creating a Community costs a one-time 100 Robux. Name max 50 characters. Join setting: use Manual Approval.
- Renaming a Community later costs 100 Robux, at most once every 90 days, owner needs a verified email. Members, roles and games are kept.
- Creating Community roles is now free (the old 25 Robux fee was removed).

## Decisions made
- Community = studio name (not the game name). Not "Spider Agency" (too close to the show). No emoji. Placeholder square emblem until the artist makes a logo.
- Community creation paused (Bao, 2026-12-01) until teammates agree on the name.

## Problems / blockers
- BLOCKER for Code Milestone 2: no Community -> no published place with Creator = Community -> no Team Create place to connect Rojo to.
- Repo has about a week of uncommitted work (CLAUDE.md, docs, default.project.json, src/, TEAM-STATUS.md, docs/reports/) and is 1 commit ahead of GitHub. Bao has asked Claude Code to commit and push.

## Next step
1. Claude Code: commit + push the outstanding work.
2. Business: coder onboarding (add as GitHub collaborator + PC setup guide).
3. When the name is agreed: create Community -> Developer role -> publish place (private, Team Create ON, Computer/Phone/Tablet/Console, VR off) -> Bao reconnects Rojo.
4. Later: game name shortlist + IP check (must not be "Dead End Job" before going public); Roblox content maturity questionnaire before launch.
