# Milestone 1 - Rojo setup - 2026-12-01

## Summary
**Done and working.** Code in this repo now syncs live into Studio through Rojo. The four config modules hold every prototype number from the spec, and a test script on each side (server + client) reads them and prints in Output during Play.

## What was built / changed
- `default.project.json` - Rojo's "address book". Maps only three folders, so Rojo never touches the map (Workspace) or anything built in Studio:
  - `src/shared` -> `ReplicatedStorage > Shared`
  - `src/server` -> `ServerScriptService > Server`
  - `src/client` -> `StarterPlayer > StarterPlayerScripts > Client`
- `src/shared/Config/ShiftConfig.luau` - shift length 360s, clock 12AM-6AM, tier `"50x"` (first task 10s, new task every 15s, max 3 active, revive 30s), warnings (flicker <5s, shake <2s), walk 16 (no sprint), downed crawl 2, shove (range 6, push 8, cooldown 2).
- `src/shared/Config/TaskConfig.luau` - the 5 tasks as data. Each task = list of steps (Hold / PickUp / Deliver) with hold time + prompt text, and a timer per tier. Trash + Freezer `Enabled = false` until milestone 6.
- `src/shared/Config/ManagerConfig.luau` - scale 2, chase 14, return 14, charge (25 studs + line of sight, 0.7s windup, speed 26 for 2s, cooldown 5s), catch range 4, grab 1.5s, pathfinding agent size, shouts: `YA!` (charge), `YOU'RE FIRED!`, `GET BACK TO WORK!`, `AISH!` (stunned by donut).
- `src/shared/Config/ItemConfig.luau` - Medkit (start 0, revive hold 3s, self-use, 1 spawn/shift, solo bonus 50%), Donut (start 0, 2 hidden spawns/shift, carry max 1, stun 4s), Energy Drink + Stopwatch present but disabled (stretch).
- `src/server/Hello.server.luau`, `src/client/Hello.client.luau` - temporary sync test; print a line using config values. Delete in milestone 3.
- Studio place: only the three Rojo folders were added (by Rojo). Nothing else changed.

## Verified (2026-12-01, via MCP)
- After Connect, Studio shows `ReplicatedStorage.Shared.Config` (4 ModuleScripts), `ServerScriptService.Server.Hello`, `StarterPlayerScripts.Client.Hello`.
- Play prints:
  - `[Server] Hello from Moonlight 24! Shift = 360s, tier = 50x, enabled tasks = 3, Manager chase speed = 14, medkit solo bonus = 0.5, donuts per shift = 2`
  - `[Client] Hello, <player>! Your shift lasts 360s.`
- Live edit: a file saved in VS Code showed up in Studio's copy within a second; edits made while disconnected arrived on reconnect.

## How to test it
1. In the VS Code terminal (repo folder): `rojo serve`.
2. Studio -> Plugins -> Rojo -> Connect (localhost : 34872) -> Accept.
3. Press Play; check Output for the two hello lines.
4. Change a number in a config file, save, play again: the new value prints.
5. Rule from now on: edit scripts only in this repo, never in Studio (Studio edits get overwritten).

## Decisions made while building
- Difficulty-dependent values live under a `"50x"` key (per tier), so 100x+ later is data only.
- Tasks are a list of steps, so multi-step tasks (Restock, Trash) need no special code.
- Donut stun length lives in ItemConfig (it is the donut's effect), not ManagerConfig.
- Placeholders Bao approved: catch range 4, pathfinding agent 4 x 10, return speed 14, Energy Drink speed 22.

## Problems / known issues
- **Rojo 7.7.1 crashed once** during the session (`change_processor.rs:172`, "file not found" in the file watcher). It did not happen again over several more edits. If it happens: run `rojo serve` again and click Connect again in Studio. If it keeps happening, consider updating Rojo (would change `rokit.toml` - ask first).
- The Studio place logs `rbxassetid://203785492 failed: Asset type does not match` on Play. It comes from something already in the place, not from our code. Harmless for now.
- Sync was tested in the cloud place **"Dead End Job" (placeId 71132916996452)**, not a Community-owned Team Create place. Question for Business/Bao: is this the final place, or will the code be reconnected to a new Community place? (Rojo makes that easy either way.)
- Placeholders marked `-- TODO tune` throughout the config, to be tuned in playtests (milestone 6).

## Next step
- Bao: optionally install luau-lsp (VS Code extension) so the editor understands Roblox code - Claude Code will walk through it.
- Milestone 2 (grey-box store via MCP) is blocked on Business: the real Team Create place.
