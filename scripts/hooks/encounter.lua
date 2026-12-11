-- Removed unnecessary inheritance.
---@class Encounter
local Encounter, super = HookSystem.hookScript(Encounter)

function Encounter:init()
    super.init(self)
    self.serious = false
    -- Note: If you check for serious_members having the player id in it, set its default state to an empty table and not 'nil', otherwise
    -- tableutils.lua will throw an error for unspecified cases, because it cannot search the table that is nil
    self.serious_members = {}
end


return Encounter