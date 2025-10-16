local data_util = require("__space-exploration__/data_util")
local list = {
  {
    icon  = "__space-exploration-graphics__/graphics/icons/",
    items = require("prototypes/external")
  },
  {
    icon  = "__Deadlock-SE-bridge__/graphics/icons/",
    items = require("prototypes/internal")
  }
}
local min = settings.startup["dl-se-min-crating"].value
local ore_list = {
  "cryonite",
  "vulcanite",
  "vitamelange",
  "water-ice",
  "methane-ice"
}
local function find_ores (name)
  if name:find("ore") then
    return true
  else
    for _, n in pairs (ore_list) do
      if name == data_util.mod_prefix..n then
        return true
      end
    end
  end
end

local seed  = 0
local bound = 97 -- seems like I neeed to use prime numbers for it to not end up repetitive

local function randomize_seed (value, bound, rep)
  local i = value
  for j = 1, rep do
    i = ((i + 3)^2) % bound
  end
  -- log (i)
  return i
end

local function randomize_icon_offset (input, filter, seed, bound)
  local layers = {}
  for i, layer in pairs (input) do
    if layer.icon:find ( filter, 1, true) then
      table.insert (layers, i)
    end
  end

  local seed  = seed - math.floor (bound / 2) -- offset the seed by half so that offset to the opposite direction is possible
  local max   = #layers
  local mid   = math.floor (max / 2)          -- find mid point
  local step  = - mid                         -- step back from the start, so that the mid point is 0

  --log ("testing layers: \n" .. serpent.block (input))
  for j, i in pairs (layers) do
    input[i].shift[1] = (step / (mid)) * 3 * (seed / bound)
    step = step + 1
  end

end

local function remove_redundant_layers (layers, exception)
  local found = {}
   --log (serpent.block (layers))
  for i = #layers, 1, -1 do
     --go over the layers backwards, remove the second repetition and up except ones that have core fragment in the name
     --local layer = layers[i]
     --log (serpent.block (layers[i]))
    if layers[i].icon then
      if not string.find (layers[i].icon, exception, 1, true) then
        if not found[layers[i].icon] then
          found[layers[i].icon] = layers[i].icon
        else
          table.remove (layers, i)
        end
       --else
        --log ("found base layer")
      end
    end
  end

  randomize_icon_offset (layers, exception, seed, bound)

end


for _, list in pairs (list) do
  local path = list.icon
  for _, item in pairs (list.items) do
    if data.raw.item[item[1]] then
      if deadlock_stacking and settings.startup["deadlock-enable-beltboxes"].value == true then
        if (mods["Kythbloods_Stacked_Mining"] or mods["Stacked_Mining"]) and settings.startup["dl-se-ore-stack-override"].value then 
          if find_ores (item[1]) then -- delete stacked ores, and stacking/unstacking recipes
            --                        -- can't use deadlock's destroy stack function, since it'll break stacked recipes
            data.raw.item["deadlock-stack-"..item[1]]             = nil
            data.raw.recipe["deadlock-stacks-stack-"..item[1]]    = nil
            data.raw.recipe["deadlock-stacks-unstack-"..item[1]]  = nil
          end
        end
        if not data.raw.item["deadlock-stack-"..item[1]] then
          local icon
          if item[2] then icon = path..item[2]..".png" else icon = false end
          deadlock.add_stack(item[1], icon, "deadlock-stacking-"..item[3], item[4], "item", item[5] or nil)
          if item.remove_extra_layers then
            seed = randomize_seed (seed, bound, 3)
            remove_redundant_layers (data.raw.item["deadlock-stack-"..item[1]].icons, item.remove_extra_layers)
            remove_redundant_layers (data.raw.recipe["deadlock-stacks-stack-"..item[1]].icons, item.remove_extra_layers)
            remove_redundant_layers (data.raw.recipe["deadlock-stacks-unstack-"..item[1]].icons, item.remove_extra_layers)
            --[[log (serpent.block (data.raw.item["deadlock-stack-"..item[1] ]))
            log (serpent.block (data.raw.recipe["deadlock-stacks-stack-"..item[1] ]))
            log (serpent.block (data.raw.recipe["deadlock-stacks-unstack-"..item[1] ]))]]
          end
        end
      end
      if deadlock_crating then
        if data.raw.item[item[1]].stack_size >= min and not data.raw.item["deadlock-crate-"..item[1]] then
          deadlock_crating.add_crate(item[1], "deadlock-crating-"..item[3])
        end
      end
    end
  end
end