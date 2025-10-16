local data_util = require("__space-exploration__/data_util")
local colors    = require("prototypes/colors")
--Specialized techs for unlocking higher tier stackes or crates
local CrateIcon = {
	{icon     = "__DeadlockCrating__/graphics/icons/crating-icon-base-128.png"}, 
	{icon     = "__DeadlockCrating__/graphics/icons/crating-icon-mask-128.png", tint = {r=210, g=210, b=210}}
}

local BoxIcon = {
	{icon = "__deadlock-beltboxes-loaders__/graphics/icons/beltbox-icon-base-128.png" },
	{icon = "__deadlock-beltboxes-loaders__/graphics/icons/beltbox-icon-mask-128.png", tint = {r=210, g=210, b=210}}
}

local _, _, is_06 = string.find( mods['space-exploration'], "^%d-.(%d-).%d-$" )
is_06 = tonumber ( is_06 ) >= 6

local function cond_06 ( inp1, inp2 )
	if is_06 then
		return inp1
	else
		return inp2
	end
end



local short = {
	rocket			= data_util.mod_prefix.."rocket-science-pack",
	space				= cond_06 ( "space-science-pack", ( data.raw.technology[data_util.mod_prefix.."rocket-science-pack"] and data_util.mod_prefix.."rocket-science-pack" ) ),
	astro				= data_util.mod_prefix.."astronomic-science-pack-",
	bio					= data_util.mod_prefix.."biological-science-pack-",
	ener				= data_util.mod_prefix.."energy-science-pack-",
	mate				= data_util.mod_prefix.."material-science-pack-",
	deep				= data_util.mod_prefix.."deep-space-science-pack-2"
}
local deep_pre = {
	tech = {
		{
			"deadlock-stacking-space-astronomic",
			"deadlock-stacking-space-biological",
			"deadlock-stacking-space-energy",
			"deadlock-stacking-space-material",
			data_util.mod_prefix.."deep-space-transport-belt"
		},
		{
			"deadlock-crating-space-astronomic",
			"deadlock-crating-space-biological",
			"deadlock-crating-space-energy",
			"deadlock-crating-space-material",
			data_util.mod_prefix.."deep-space-transport-belt"
		}
	},
	pack = {
		short.astro.."4",
		short.bio.."4",
		short.ener.."4",
		short.mate.."4",
		short.deep
	}
}
--[[
local function make_pre (name, discipline, extra)
	local list = {}
	for _, item in pairs (discipline) do
		table.insert(list, string.format("%s%s", name, item))
	end
	for _, item in pairs (extra) do
		table.insert(list, item)
	end
	return list
end
]]
local Tech={
--   		name									stacking prereq																														boxing prereq																												packs												beaker for icon
	{ name = "space"     , stacking_prereqs = { short.space							, "deadlock-stacking-2" }	, boxing_prereqs = { short.space							, "deadlock-crating-2" } 																								},
	{ name = "astronomic", stacking_prereqs = { "deadlock-stacking-space", short.astro.."1" 			}	, bocing_prereqs = { "deadlock-crating-space"	, short.astro.."1"	 	}	, packs = {short.astro.."1"} , icon = "blue" 		},
	{ name = "biological", stacking_prereqs = { "deadlock-stacking-space", short.bio.."1" 				}	, bocing_prereqs = { "deadlock-crating-space"	, short.bio.."1"		 	}	, packs = {short.bio.."1"}   , icon = "green" 	},
	{ name = "energy"    , stacking_prereqs = { "deadlock-stacking-space", short.ener.."1" 			} , bocing_prereqs = { "deadlock-crating-space"	, short.ener.."1" 		}	, packs = {short.ener.."1"}  , icon = "magenta" },
	{ name = "material"  , stacking_prereqs = { "deadlock-stacking-space", short.mate.."1" 			} , bocing_prereqs = { "deadlock-crating-space"	, short.mate.."1" 		}	, packs = {short.mate.."1"}  , icon = "orange" 	},
	{ name = "deep"      , stacking_prereqs = deep_pre.tech[1]                             				, bocing_prereqs = deep_pre.tech[2]                            				, packs = deep_pre.pack      , icon = cond_06 ( "cosmic", "space" ) }
}
--	{"", data_util.mod_prefix.." -science-pack", ""}

local function make_unit (list)
	local ingredients = {
		{ name = "automation-science-pack", amount = 1, type = "item" },
		{ name = "logistic-science-pack", amount = 1, type = "item" },
		{ name = "chemical-science-pack", amount = 1, type = "item" },
		{ name = short.space, amount = 1, type = "item" }
	}
	if list then
		for _, pack in pairs (list) do
			table.insert(ingredients, {pack, 1})
		end
	end
	return ingredients
end

if deadlock_stacking then
  if settings.startup["deadlock-enable-beltboxes"].value then

		data_util.tech_remove_ingredients ( "deadlock-stacking-3", {"production-science-pack"} )
		data_util.tech_add_ingredients ( "deadlock-stacking-3", { "space-science-pack" } )

		for _, item in pairs (Tech) do

			local name, icon
			if item.name == "space" then
				name = "deadlock-stacking-space"
			else
				name = "deadlock-stacking-space-" .. item.name
			end

			icon = {
				{ icon = "__deadlock-beltboxes-loaders__/graphics/icons/square/beltbox-icon-base-128.png" },
				{ icon = "__deadlock-beltboxes-loaders__/graphics/icons/square/beltbox-icon-mask-128.png", tint = item.name == "deep" and colors.deep_space or colors.space }
			}
			if item.icon then
				table.insert(  icon,{ icon = "__space-exploration-graphics__/graphics/technology/beaker/" .. item.icon .. ".png", icon_size = cond_06 ( 256, 128 ), scale = cond_06 ( 0.25, 0.5 ), shift = {40,40}, icon_mipmaps = 4 } )
			end

			data:extend { {
				type 					= "technology",
				name 					= name,
				effects 			= {},
				icons 				= icon,
				icon_size			= 128,
				order 				= "e-stacking-"..item.name,
				prerequisites = item.stacking_prereqs,
				unit = {
					ingredients = make_unit( item.packs ),
					count 			= item.packs and 15 or 150,
					time 				= 15
				},
			} }
		end
  end
end

if deadlock_crating then
	for _, item in pairs (Tech) do

		local name, icon
		if item.name == "space" then
				name = "deadlock-crating-space"
		else
			name = "deadlock-crating-space-"..item.name
		end

		icon = {
			{ icon     = "__DeadlockCrating__/graphics/icons/square/crating-icon-base-128.png" },
			{ icon     = "__DeadlockCrating__/graphics/icons/square/crating-icon-mask-128.png", tint = item.name == "deep" and colors.deep_space or colors.space }
		}
		if item.icon then
			table.insert( icon, { icon = "__space-exploration-graphics__/graphics/technology/beaker/" .. item.icon .. ".png", icon_size = cond_06 ( 256, 128 ), scale = cond_06 ( 0.25, 0.5 ), shift = { 40,40 } } )
		end

		data:extend { {
			type 			= "technology",
			name 			= name,
			effects 	= {},
			icons 		= icon,
			icon_size	= 128,
			order 		= "e-crating-"..item.name,
			prerequisites = item.boxing_prereqs,
			unit = {
				ingredients = make_unit(item.packs),
				count 			= item.packs and 15 or 150,
				time 				= 15
			},
		} }
	end
end
