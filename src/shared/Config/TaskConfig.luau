--!strict
--[[
	TaskConfig
	Every task the store can throw at players. One entry = one task.
	A new task later = a new entry here (plus its spot in the map), not a new system.

	Each task is a list of Steps. A step is one ProximityPrompt hold:
	  - "Hold":    hold at the task spot to finish it (Mop, Serve, Freezer)
	  - "PickUp":  hold to pick up an object you then carry (box, trash bag)
	  - "Deliver": hold at the destination while carrying it (shelf, dumpster)

	TimerByTier = seconds players have to finish the whole task, per difficulty.
	Enabled = false means the task exists in data but won't spawn yet
	(Trash + Freezer come in milestone 6, per the build order).

	The task keys (Mop, Serve, Restock, Trash, Freezer) are also the names of
	the task spots in the map - keep them identical.
]]

local deepFreeze = require(script.Parent.Parent.Util.DeepFreeze)
local ShiftConfig = require(script.Parent.ShiftConfig)

type Tier = ShiftConfig.Tier

export type StepKind = "Hold" | "PickUp" | "Deliver"

export type TaskStep = {
	Kind: StepKind,
	HoldDuration: number, -- seconds the prompt must be held
	ActionText: string, -- text on the ProximityPrompt
}

export type TaskDefinition = {
	DisplayName: string,
	Enabled: boolean,
	Steps: { TaskStep },
	TimerByTier: { [Tier]: number }, -- seconds to finish the whole task
}

export type TaskConfigType = {
	Tasks: { [string]: TaskDefinition },
}

local TaskConfig: TaskConfigType = {
	Tasks = {
		Mop = {
			DisplayName = "Mop spill",
			Enabled = true,
			Steps = {
				{ Kind = "Hold", HoldDuration = 3, ActionText = "Mop" },
			},
			TimerByTier = { ["50x"] = 25 },
		},

		Serve = {
			DisplayName = "Serve customer",
			Enabled = true,
			Steps = {
				{ Kind = "Hold", HoldDuration = 2, ActionText = "Serve" },
			},
			TimerByTier = { ["50x"] = 30 },
		},

		Restock = {
			DisplayName = "Restock shelf",
			Enabled = true,
			Steps = {
				{ Kind = "PickUp", HoldDuration = 1.5, ActionText = "Pick up box" },
				{ Kind = "Deliver", HoldDuration = 1.5, ActionText = "Restock" },
			},
			TimerByTier = { ["50x"] = 45 },
		},

		Trash = {
			DisplayName = "Take out trash",
			Enabled = false, -- milestone 6
			Steps = {
				{ Kind = "PickUp", HoldDuration = 1.5, ActionText = "Pick up bag" },
				{ Kind = "Deliver", HoldDuration = 1.5, ActionText = "Throw away" },
			},
			TimerByTier = { ["50x"] = 45 },
		},

		Freezer = {
			DisplayName = "Check freezer",
			Enabled = false, -- milestone 6
			Steps = {
				{ Kind = "Hold", HoldDuration = 3, ActionText = "Check freezer" },
			},
			TimerByTier = { ["50x"] = 30 },
		},
	},
}

return deepFreeze(TaskConfig)
