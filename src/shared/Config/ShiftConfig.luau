--!strict
--[[
	ShiftConfig
	The rules of one night shift: how long it lasts, how often tasks appear,
	warnings, and the player-side numbers (walk, downed crawl, shove).

	Difficulty-dependent values live under Tiers["50x"]. Only 50x exists in the
	prototype; adding 100x later = add it to the Tier type below, then copy the
	50x block and change the numbers.

	No logic here - just data. Values marked "TODO tune" are placeholders to
	adjust in playtests. Units: time in seconds, distance in studs,
	speed in studs per second (Roblox default walk = 16).
]]

local deepFreeze = require(script.Parent.Parent.Util.DeepFreeze)

-- Every difficulty tier that exists. A typo like "50X" anywhere a Tier is
-- expected is flagged by the type checker. Later: "50x" | "100x" | "200x" | "500x".
export type Tier = "50x"

export type TierSettings = {
	FirstTaskDelay: number, -- seconds after the shift starts before the first task
	TaskSpawnInterval: number, -- seconds between new tasks
	MaxActiveTasks: number, -- never more than this many tasks at once
	DownedTimeLimit: number, -- seconds a downed player has (to get a medkit revive) before they are FIRED
}

export type ShiftConfigType = {
	ActiveTier: Tier,
	ShiftDurationSeconds: number,
	StartHour: number,
	EndHour: number,
	Tiers: { [Tier]: TierSettings },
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

	-- Real-time length of a shift (12AM -> 6AM), in seconds. 6 minutes.
	ShiftDurationSeconds = 6 * 60,

	-- In-game clock shown to players (24h: 0 = 12AM, 6 = 6AM).
	StartHour = 0,
	EndHour = 6,

	Tiers = {
		["50x"] = {
			FirstTaskDelay = 10, -- seconds
			TaskSpawnInterval = 15, -- seconds. spec: "~15s"
			MaxActiveTasks = 3,
			DownedTimeLimit = 30, -- seconds
		},
	},

	-- Screen/world warnings when ANY task's timer is low.
	Warnings = {
		FlickerBelowSeconds = 5, -- seconds left: lights flicker
		ShakeBelowSeconds = 2, -- seconds left: small camera shake
	},

	Player = {
		WalkSpeed = 16, -- studs/second. Roblox default. No sprint in the prototype.
		DownedCrawlSpeed = 2, -- studs/second. TODO tune
	},

	Shove = {
		Range = 6, -- studs in front of the shover that count as a hit. TODO tune
		PushDistance = 8, -- how far the target gets pushed, in studs. TODO tune
		Cooldown = 2, -- seconds between shoves. TODO tune
	},
}

return deepFreeze(ShiftConfig)
