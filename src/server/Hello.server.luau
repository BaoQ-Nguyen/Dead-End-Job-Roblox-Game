--!strict
-- Milestone 1 sync test (server side). Delete once real systems exist (milestone 3).
-- Proves: Rojo synced this file, server scripts run, and config modules load.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- On the server everything in ReplicatedStorage already exists when scripts
-- start, so plain paths are safe (and let luau-lsp see each config's types).
local configFolder = ReplicatedStorage.Shared.Config
local ShiftConfig = require(configFolder.ShiftConfig)
local TaskConfig = require(configFolder.TaskConfig)
local ManagerConfig = require(configFolder.ManagerConfig)
local ItemConfig = require(configFolder.ItemConfig)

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
