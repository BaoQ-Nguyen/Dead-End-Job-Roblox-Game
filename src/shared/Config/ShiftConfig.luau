--!strict
--[[
	ShiftConfig
	The rules of one night shift: how long it lasts, how often tasks appear,
	warnings, and the player-side numbers (walk, downed crawl, shove).

	Difficulty-dependent values live under Tiers["50x"]. Only 50x exists in the
	prototype; adding 100x later = copy the 50x block and change the numbers.

	No logic here - just data. Values marked "TODO tune" are placeholders to
	adjust in playtests.
]]

export type TierSettings = {
	FirstTaskDelay: number, -- seconds after the shift starts before the first task
	TaskSpawnInterval: number, -- seconds between new tasks
	MaxActiveTasks: number, -- never more than this many tasks at once
	ReviveTime: number, -- seconds a downed player has before they are FIRED
}

export type ShiftConfigType = {
	ActiveTier: string,
	ShiftDurationSeconds: number,
	StartHour: number,
	EndHour: number,
	Tiers: { [string]: TierSettings },
	Warnings: {
		FlickerBelowSeconds: number,
		ShakeBelowSeconds: number,
	},
	Player: {
		WalkSpeed: number,
		DownedCrawlSpeed: number,
	},
	Shove: {
		Range: number,
		PushDistance: number,
		Cooldown: number,
	},
}

local ShiftConfig: ShiftConfigType = {
	-- Which difficulty tier the prototype runs. Only "50x" exists for now.
	ActiveTier = "50x",

	-- Real-time length of a shift (12AM -> 6AM). 6 minutes.
	ShiftDurationSeconds = 6 * 60,

	-- In-game clock shown to players (24h: 0 = 12AM, 6 = 6AM).
	StartHour = 0,
	EndHour = 6,

	Tiers = {
		["50x"] = {
			FirstTaskDelay = 10,
			TaskSpawnInterval = 15, -- spec: "~15s"
			MaxActiveTasks = 3,
			ReviveTime = 30,
		},
	},

	-- Screen/world warnings when ANY task's timer is low.
	Warnings = {
		FlickerBelowSeconds = 5, -- lights flicker
		ShakeBelowSeconds = 2, -- small camera shake
	},

	Player = {
		WalkSpeed = 16, -- Roblox default. No sprint in the prototype.
		DownedCrawlSpeed = 2, -- TODO tune
	},

	Shove = {
		Range = 6, -- studs in front of the shover that count as a hit. TODO tune
		PushDistance = 8, -- how far the target gets pushed, in studs. TODO tune
		Cooldown = 2, -- seconds between shoves. TODO tune
	},
}

return ShiftConfig
