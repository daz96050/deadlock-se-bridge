local data_util = require("__space-exploration__/data_util")
require("prototypes/deadlock")
require("prototypes/stacking")
require("prototypes/collision_fix")


if deadlock_crating then
    if settings.startup["dl-se-move-crating-machines"].value then
        data.raw["item-subgroup"]["production-machine"].group = "logistics"
        data.raw["item-subgroup"]["production-machine"].order = "bbaa"
    end

    if settings.startup["dl-se-hide-crates"].value then
        for _, recipe in pairs (data.raw.recipe) do
            if string.find(recipe.name, "deadlock-packrecipe-", 1, true) or string.find(recipe.name, "deadlock-unpackrecipe-", 1, true) then
                recipe.hide_from_player_crafting = true
            end
        end
--[[    for _, character in pairs (data.raw.character) do
            if character.crafting_categories then
                data_util.remove_from_table (character.crafting_categories, "packing")
            end
        end]]
    end
end
-- stacking, unstacking, "cargo-rocket-section-unpack", "cargo-rocket-section-pack"
if settings.startup["ds-se-stacked-rocket-parts-override"].value == "enable" and settings.startup["deadlock-enable-beltboxes"].value then
	data.raw.recipe[data_util.mod_prefix.."cargo-rocket-section-unpack"].category = "unstacking"
	data.raw.recipe[data_util.mod_prefix.."cargo-rocket-section-pack"].category = "stacking"
end