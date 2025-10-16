local data_util                 = require("__space-exploration__/data_util")
local collision_mask_util       = require("__space-exploration__/collision-mask-util-extended/data/collision-mask-util-extended")
local space_collision_layer     = collision_mask_util.get_named_collision_mask ("space-tile")
local spaceship_collision_layer = collision_mask_util.get_named_collision_mask ("moving-tile")

local function give_entity_space_collision(entity, layer)
  if entity then
	  if entity.collision_mask then
    	local found = false
      for _, mask in pairs(entity.collision_mask) do
        if string.find(mask, layer) then
          found = true
        end
      end
      if not found then
        table.insert(entity.collision_mask, layer)
  --    log(string.format("added collision to %s's existing mask", entity.name))
      end
    else
      entity.collision_mask = {"item-layer", "object-layer", "player-layer", "water-tile", layer}
      if entity.type == "loader" or entity.type == "loader-1x1" then
        table.inseret(entity.collision_mask, 'transport-belt-layer')
      end
  --  log(string.format("set new mask for %s", entity.name))
    end
  end
end

for _, item in pairs(data.raw.item) do
--log(string.format("starting to test item %s", item.name))
	if item.order and string.find(item.order, "deadlock") then
--  log(string.format("starting collision check for %s", item.name))
    local tp
    if string.find(item.order, "loader") then 
      tp = "loader-1x1"
    elseif string.find(item.order, "beltbox") then
      tp = "furnace"
    end
    if not tp then return end
    local name = item.place_result
    if not name then log(item.name..' has no place result') 
    elseif not string.find(name, "space") then
--     log(string.format("attempting to fix collision on %s", name))
      give_entity_space_collision(data.raw[tp][name], space_collision_layer)
      give_entity_space_collision(data.raw[tp][name], spaceship_collision_layer)
    end
    if (not data.raw[tp][name].localised_description) or (data.raw[tp][name].localised_description and not string.find(data.raw[tp][name].localised_description[1], 'placement_restriction_line'))then
      data_util.collision_description(data.raw[tp][name])
    end
    --item.localised_description = data.raw[tp][name].localised_description
    item.localised_description = nil
  else --[[log(string.format("skipping %s", item.name))]] end
end