# Milestone 1 - Rojo setup (work in progress) - 2026-12-01

## Summary
Rojo project, folder structure and the four config modules are written and committed. The project builds with Rojo. **Live sync into Studio has not been confirmed yet**: Bao still needs to click Connect in the Rojo plugin and see the hello lines in Output.

## What was built / changed
- `default.project.json` - Rojo's "address book". Maps only three folders, so Rojo never touches the map (Workspace) or anything built in Studio:
  - `src/shared` -> `ReplicatedStorage > Shared`
  - `src/server` -> `ServerScriptService > Server`
  - `src/client` -> `StarterPlayer > StarterPlayerScripts > Client`
- `src/shared/Config/ShiftConfig.luau` - shift length 360s, clock 12AM-6AM, tier `"50x"` (first task 10s, new task every 15s, max 3 active, revive 30s), warnings (flicker <5s, shake <2s), walk 16, downed crawl 2, shove (range 6, push 8, cooldown 2).
- `src/shared/Config/TaskConfig.luau` - the 5 tasks as data. Each task = list of steps (Hold / PickUp / Deliver) with hold time + prompt text, and a timer per tier. Trash + Freezer `Enabled = false` until milestone 6.
- `src/shared/Config/ManagerConfig.luau` - scale 2, chase 14, return 14, charge (25 studs + line of sight, 0.7s windup, speed 26 for 2s, cooldown 5s), catch range 4, grab 1.5s, pathfinding agent size, shouts.
- `src/shared/Config/ItemConfig.luau` - Medkit (start 0, revive hold 3s, self-use, 1 spawn/shift, solo bonus 50%), Donut (stun 4s), Energy Drink + Stopwatch present but disabled (stretch).
- `src/server/Hello.server.luau`, `src/client/Hello.client.luau` - temporary sync test; print a line using config values. Delete in milestone 3.
- Studio place: nothing changed.

## How to test it
1. In VS Code terminal: `rojo serve` (in the repo folder).
2. Studio -> Plugins -> Rojo -> Connect (localhost : 34872) -> Accept.
3. Explorer should show `ReplicatedStorage/Shared/Config`, `ServerScriptService/Server`, `StarterPlayerScripts/Client`.
4. Press Play. Output shows `[Server] Hello from Moonlight 24! ...` and `[Client] Hello, <name>! ...`.
5. Edit a number in `ShiftConfig.luau`, save, and watch it update in Studio.

## Decisions made while building
- Difficulty-dependent values live under a `"50x"` key (per tier), so 100x+ later is data only.
- Tasks are a list of steps, so multi-step tasks (Restock, Trash) need no special code.
- Donut stun length lives in ItemConfig (it is the donut's effect), not ManagerConfig.

## Problems / known issues
- **Config is behind the latest spec (Design, 2026-11-26 21:35):** charge shout is still placeholder `"HEY!"` (spec: `"YA!"`), `"AISH!"` line not added, donut supply (2 per shift, carry max 1) not in ItemConfig yet. Small data-only fix; do it when finishing milestone 1.
- Placeholders marked `-- TODO tune`: crawl speed, shove numbers, Manager speeds/charge, catch range, pathfinding agent size, solo medkit bonus, donut stun, Energy Drink speed.
- Testing used a local Place1, not the Team Create place.

## Next step
Finish milestone 1: update config to latest spec, Bao connects Rojo, confirm hello lines + live edit. Then suggest luau-lsp (Bao agreed). Milestone 2 (grey-box store) is blocked on Business: Team Create place.
