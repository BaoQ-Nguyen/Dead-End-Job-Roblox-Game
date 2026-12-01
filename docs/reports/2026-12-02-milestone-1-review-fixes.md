# Milestone 1 review + fixes - 2026-12-02

## Summary
First Producer session. The `code-reviewer` staff agent reviewed Milestone 1 and found nothing that had to be fixed, and all spec numbers match the config. Bao approved the small cleanups it suggested. They're done and tested in Studio, but Rojo still has to sync one file (see Problems).

## What was built / changed
- `src/shared/Util/DeepFreeze.luau` (new): locks a table and every table inside it. All four config modules now return locked tables, so a script that tries to change a setting gets an error straight away instead of quietly changing it for every other script.
- `src/shared/Config/ShiftConfig.luau`:
  - New `Tier` type (`"50x"` for now). `ActiveTier` and the tier tables use it, so a typo like `"50X"` is flagged by the type checker.
  - `ReviveTime` renamed to `DownedTimeLimit`, so it can't be confused with the medkit's `ReviveHoldDuration`.
  - Units added to the comments.
- `src/shared/Config/TaskConfig.luau`:
  - `TimerByTier` uses the `Tier` type.
  - A note that the task keys must match the task spot names in the map.
  - Returns a locked table.
- `src/shared/Config/ManagerConfig.luau`, `ItemConfig.luau`:
  - Units added to the comments.
  - Return locked tables.
  - Medkit comment says the hold time applies to self-revive too.
- `docs/00-decisions.md`: Round 15 added (medkit hold time). `docs/02-prototype-spec.md`: the Downed section says "same 3s hold either way".
- Studio place: no changes (the checks used a temporary script that was deleted).

Review by `code-reviewer`: no must-fix items; 3 should-fix (tier type, `ReviveTime` naming, unlocked tables) and 6 nice-to-have. Fixed: the 3 should-fix items plus unit comments.

## How to test it
1. Restart Rojo and reconnect (see Problems), then press Play. The output should still show the `[Server] Hello...` and `[Client] Hello...` lines with the same numbers.
2. In the Studio command bar: `require(game.ReplicatedStorage.Shared.Config.ManagerConfig).ChaseSpeed = 30` should error with "attempt to modify a readonly table".

## Decisions made while building
- **Bao (design):** the medkit revive hold (3s) is the same for self-revive and for reviving a teammate.
- **Producer (build):** `DeepFreeze` lives in a new `src/shared/Util` folder for shared helpers. The `Tier` type is defined in ShiftConfig and reused by TaskConfig.
- **Producer (build):** `ManagerConfig.ReturnSpeed = 14` is not in the spec. It's set to match `ChaseSpeed` until playtests say otherwise; Design may want to confirm it.

## luau-lsp setup (same session)
- Bao installed the VS Code extension "Luau Language Server" (JohnnyMorganz, v1.70.1). The Producer created `.vscode/settings.json`: Roblox API on, sourcemap auto-built from `default.project.json` (writes `sourcemap.json`). Both files are git-ignored (per-computer), so the coder needs the same setup on his PC.
- First check found 5 errors, all `Unknown require: unsupported path` in the Hello test scripts: the `:: ModuleScript` cast hid which module was loaded, so the configs showed as `any` (the reviewer's open question, now confirmed). Fixed: server uses plain paths (`ReplicatedStorage.Shared.Config.ShiftConfig`), client keeps `WaitForChild` without the cast.
- After the fix, `luau-lsp analyze` on `src` reports 0 errors. A test with `ActiveTier = "50X"` (scratch copy, not the real file) is flagged: *expected "50x", got "50X"*.
- **Rule from now on:** require modules by path (server) or `WaitForChild` without a `:: ModuleScript` cast (client), so types reach the editor.

## Problems / known issues
- **Rojo did not sync `TaskConfig.luau` into Studio at first.** An old `rojo serve` from 2026-12-01 was still running in another window. Bao stopped it (`Stop-Process -Name rojo`), restarted `rojo serve` and reconnected; everything synced and a Play test passed (both Hello lines, all configs locked).
- Output shows `rbxassetid://203785492 ... Asset type does not match` on Play. It isn't from our code and was there before these changes; look at it if it's still there once the store is built.
- The `Tier` type catches typos, but it does not force every task to have a timer for every tier. When the task system is built (Milestone 3) it should check this once at startup.
- Not done (low value for now): `.gitignore` exception for `.rbxm` models.

## Next step
luau-lsp is set up. Milestone 2 (grey-box store) is still blocked on Business (Community + Team Create place).
