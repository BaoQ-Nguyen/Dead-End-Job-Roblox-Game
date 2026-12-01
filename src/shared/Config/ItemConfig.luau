--!strict
--[[
	ItemConfig
	Items players can hold and use. Prototype: Medkit + Donut.
	Energy Drink + Stopwatch are stretch goals: their data is here,
	but Enabled = false until we decide to build them.
	Units: time in seconds, speed in studs per second.
]]

local deepFreeze = require(script.Parent.Parent.Util.DeepFreeze)

export type MedkitConfig = {
	Enabled: boolean,
	StartCount: number,
	ReviveHoldDuration: number,
	CanUseOnSelf: boolean,
	SpawnsPerShift: number,
	SoloBonusChance: number,
}

export type DonutConfig = {
	Enabled: boolean,
	StartCount: number,
	SpawnsPerShift: number,
	CarryMax: number,
	StunDuration: number,
}

export type EnergyDrinkConfig = {
	Enabled: boolean,
	Duration: number,
	WalkSpeed: number,
}

export type StopwatchConfig = {
	Enabled: boolean,
	FreezeDuration: number,
}

export type ItemConfigType = {
	Medkit: MedkitConfig,
	Donut: DonutConfig,
	EnergyDrink: EnergyDrinkConfig,
	Stopwatch: StopwatchConfig,
}

local ItemConfig: ItemConfigType = {
	Medkit = {
		Enabled = true,
		StartCount = 0, -- players start each shift with no medkit
		-- Seconds to hold the revive prompt. Same for both: reviving a downed
		-- teammate, and a downed holder reviving themselves (Bao, 2026-12-02).
		ReviveHoldDuration = 3,
		CanUseOnSelf = true, -- a downed holder can revive themselves
		SpawnsPerShift = 1, -- hidden at one random medkit spot each shift
		-- Solo only: chance of a second medkit spawning, until the first is found.
		SoloBonusChance = 0.5, -- TODO tune
	},

	Donut = {
		Enabled = true,
		StartCount = 0, -- found in the store, not handed out
		SpawnsPerShift = 2, -- hidden at random spots, like medkits. TODO tune
		CarryMax = 1, -- a player can hold at most this many at once. TODO tune
		StunDuration = 4, -- seconds the Manager stops to eat it. TODO tune
	},

	-- Stretch goals (not in the prototype yet).
	EnergyDrink = {
		Enabled = false,
		Duration = 10, -- seconds of speed boost
		WalkSpeed = 22, -- studs/second. TODO tune (placeholder, not decided yet)
	},

	Stopwatch = {
		Enabled = false,
		FreezeDuration = 10, -- freezes one task timer for this long
	},
}

return deepFreeze(ItemConfig)
