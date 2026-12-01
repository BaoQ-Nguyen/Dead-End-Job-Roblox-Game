--!strict
-- Milestone 1 sync test (client side). Delete once real systems exist (milestone 3).
-- Proves: client scripts run and can read the shared config.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- On the client things may still be loading, so wait for them.
-- No ":: ModuleScript" cast: it would hide which module this is from luau-lsp.
local configFolder = ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Config")
local ShiftConfig = require(configFolder:WaitForChild("ShiftConfig"))

print(`[Client] Hello, {Players.LocalPlayer.Name}! Your shift lasts {ShiftConfig.ShiftDurationSeconds}s.`)
