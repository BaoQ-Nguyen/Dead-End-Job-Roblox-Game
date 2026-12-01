--!strict
--[[
	ManagerConfig
	Everything about the Manager: size, speeds, the telegraphed charge,
	the grab, and what he shouts.

	Speed reference: players walk at 16 (see ShiftConfig.Player.WalkSpeed)
	and cannot sprint. The Manager waddles at 14 (slower than you), but when
	he sees his target up close he winds up and charges at 26 for a moment.
	Players survive by dodging around shelves, donuts and the Energy Drink.

	The donut stun length lives in ItemConfig (it's the donut's effect).

	Units: time in seconds, distance in studs, speed in studs per second.
]]

local deepFreeze = require(script.Parent.Parent.Util.DeepFreeze)

export type ManagerConfigType = {
	Scale: number,
	ChaseSpeed: number,
	ReturnSpeed: number,
	Charge: {
		TriggerRange: number,
		RequiresLineOfSight: boolean,
		WindupTime: number,
		Speed: number,
		Duration: number,
		Cooldown: number,
	},
	CatchRange: number,
	GrabDuration: number,
	QuotaPerMissedTask: number,
	Pathfinding: {
		AgentRadius: number,
		AgentHeight: number,
		AgentCanJump: boolean,
	},
	Shouts: {
		Charge: string,
		Caught: string,
		Return: string,
		Stunned: string,
	},
}

local ManagerConfig: ManagerConfigType = {
	-- Size multiplier (not studs) on a standard R15 rig (~2x player height).
	Scale = 2, -- TODO tune

	-- Normal walking speed while hunting a player, studs/second. Slower than a player (16).
	ChaseSpeed = 14, -- TODO tune

	-- Speed while walking back to his office after "GET BACK TO WORK!", studs/second.
	-- Build choice (not in the spec): same as ChaseSpeed until playtests say otherwise.
	ReturnSpeed = 14, -- TODO tune

	-- The telegraphed charge: stomp + shout, then a short burst of speed.
	Charge = {
		TriggerRange = 25, -- studs; target must be this close... TODO tune
		RequiresLineOfSight = true, -- ...and visible (not behind a shelf)
		WindupTime = 0.7, -- seconds of stomp + shout warning. TODO tune
		Speed = 26, -- burst speed, studs/second. TODO tune
		Duration = 2, -- seconds the burst lasts. TODO tune
		Cooldown = 5, -- seconds before he can charge again. TODO tune
	},

	-- How close he must get to grab someone, in studs.
	CatchRange = 4, -- TODO tune

	-- Length of the grab before the target goes down, in seconds.
	GrabDuration = 1.5, -- TODO tune

	-- Each missed task adds this many knockdowns to his quota.
	QuotaPerMissedTask = 1,

	-- PathfindingService agent, sized for a ~2x R15 body so he
	-- doesn't plan routes through gaps he can't fit through.
	Pathfinding = {
		AgentRadius = 4, -- studs. TODO tune once the store is built
		AgentHeight = 10, -- studs. TODO tune once the store is built
		AgentCanJump = false,
	},

	-- Text bubbles for now (no voice yet). Kid-safe: no real profanity anywhere.
	Shouts = {
		Charge = "YA!", -- 야! = Korean "hey!" - the charge warning
		Caught = "YOU'RE FIRED!",
		Return = "GET BACK TO WORK!",
		Stunned = "AISH!", -- mild K-drama frustration, when a donut stuns him
	},
}

return deepFreeze(ManagerConfig)
