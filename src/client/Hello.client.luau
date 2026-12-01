--!strict
-- Milestone 1 sync test (client side). Delete once real systems exist (milestone 3).
-- Proves: client scripts run and can read the shared config.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local configFolder = ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Config")
local ShiftConfig = require(configFolder:WaitForChild("ShiftConfig") :: ModuleScript)

print(`[Client] Hello, {Players.LocalPlayer.Name}! Your shift lasts {ShiftConfig.ShiftDurationSeconds}s.`)
