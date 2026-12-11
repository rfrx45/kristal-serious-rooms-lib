-- Cleaned up & fixed a pair of bugs - Decrypt
-- I dont want to add myself to authors, because all I did is fix 1 crash and 1 bug, wich is pretty much nothing.
SERIOUS_LIB = {}
local lib = SERIOUS_LIB

function lib:applySeriousSprites()
    if Game.world.map.data.properties["serious"] then
        local member_tbl_property = Game.world.map.data.properties["serious_members"]
        if member_tbl_property then
            for i, v in ipairs(Game.party) do
                local actorobj = Game.world:getCharacter(tostring(string.lower(v.id)))
                if actorobj.actor.serious_sprites and TableUtils.contains(member_tbl_property, v.id) then
                    actorobj.actor.default = actorobj.actor.serious_path
                    actorobj:resetSprite()
                end
            end
        else
            for i, v in ipairs(Game.party) do
                local actorobj = Game.world:getCharacter(tostring(string.lower(v.id)))
                if actorobj.actor.serious_sprites then
                    actorobj.actor.default = actorobj.actor.serious_path
                    actorobj:resetSprite()
                end
            end
        end
    end
end

return lib