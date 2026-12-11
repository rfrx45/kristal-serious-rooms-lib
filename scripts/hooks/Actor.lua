-- Removed unnecessary inheritance.
---@class Actor
local Actor, super = HookSystem.hookScript(Actor)

function Actor:init()
    super.init(self)
    self.serious_path = "serious"
    -- Re-added battlepath variable, because it was missing for a strange reason.
    self.serious_battle_path = "battle_serious"
    self.serious_sprites = false
end
-- Moved it to onSpriteInit() because it saved self.og_default before self.default was set for some reason.
-- This hook runs after init() so its safer to put it there to be sure that self.og_default will be the set default
-- Of course you could have set it yourself, but thats unnecessary in my opinion
function Actor:onSpriteInit()
    super.onSpriteInit(self)
    self.og_default = self.default
end

return Actor