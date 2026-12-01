--!strict
-- Milestone 1 sync test (server side). Delete once real systems exist (milestone 3).
-- Proves: Rojo synced this file, server scripts run, and config modules load.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local configFolder = ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Config")
local ShiftConfig = require(configFolder:WaitForChild("ShiftConfig") :: ModuleScript)
local TaskConfig = require(configFolder:WaitForChild("TaskConfig") :: ModuleScript)
local ManagerConfig = require(configFolder:WaitForChild("ManagerConfig") :: ModuleScript)
local ItemConfig = require(configFolder:WaitForChild("ItemConfig") :: ModuleScript)

local enabledTasks = 0
for _, taskDefinition in TaskConfig.Tasks do
	if taskDefinition.Enabled then
		enabledTasks += 1
	end
end

print(
	`[Server] Hello from Moonlight 24! Shift = {ShiftConfig.ShiftDurationSeconds}s, `
		.. `tier = {ShiftConfig.ActiveTier}, enabled tasks = {enabledTasks}, `
		.. `Manager chase speed = {ManagerConfig.ChaseSpeed}, `
		.. `medkit solo bonus = {ItemConfig.Medkit.SoloBonusChance}, `
		.. `donuts per shift = {ItemConfig.Donut.SpawnsPerShift}`
)
