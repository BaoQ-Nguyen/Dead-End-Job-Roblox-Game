--!strict
--[[
	DeepFreeze
	Locks a table AND every table inside it, so nothing can change it later.
	Used on every config module: if any script tries
	`ManagerConfig.ChaseSpeed = 30`, it errors right away instead of quietly
	changing the number for every other script.

	(table.freeze alone only locks the top level - inner tables like
	ManagerConfig.Charge would still be changeable. This walks all of them.)
]]

local function deepFreeze<T>(value: T): T
	local tableValue = value :: any
	if type(tableValue) == "table" and not table.isfrozen(tableValue) then
		for _, child in tableValue do
			deepFreeze(child)
		end
		table.freeze(tableValue)
	end
	return value
end

return deepFreeze
