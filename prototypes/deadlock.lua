local data_util = require("__space-exploration__/data_util")
local colors    = require("prototypes/colors")

local function backpairs (inp)

  local ret = {}
  for i, field in pairs ( inp ) do

    ret[#ret + 1] = {i, field}

  end
  --log ( serpent.block ( ret ) )
  local i = #ret + 1
  local function f ()
    i = i - 1
    if i ~= 0 then
      return ret[i][1], ret[i][2]
    end
  end
  return f

end

local function remove_tech_pack (tech, packs)

	if not ( tech and tech.name ) then return end

	packs = packs and ( type (packs) == "table" and packs or { packs } )
	for ind, diff in pairs ( { tech, tech.normal, tech.expensive } ) do

		for _, name in pairs ( packs ) do

			for i, pack in backpairs ( diff.unit.ingredients ) do

				if pack == name then
					table.remove ( diff.unit.ingredients, i )
				end

			end

		end

	end
end

local function data_normalize(prototype, data_type, data_value)
	if prototype then
		if prototype[data_type] then
			prototype[data_type] = data_value
		end
	end
end

local function ITEM(name)
	if type(name) == 'string' and data.raw.item[name] then
		return data.raw.item[name]
	end
end

local function ENTITY (name, type)
	if type(type) == 'string' and data.raw[type] then
		if type(name) == 'string' and data.raw[type][name] then
			return data.raw[type][string]
		else 
			merlib.err('bad name for entity')
		end
	else
		merlib.err('bad type for entity')
	end
end

local function RECIPE (name)
	if type(name) == 'string' and data.raw.recipe[name] then
		return data.raw.recipe[name]
	end
end

local function PROTOTYP ( t, name )
	return data.raw[t][name] or {}
end


--BELTBOX
--Add beltbox tier
if deadlock_stacking then
	local DBL = require("__deadlock-beltboxes-loaders__/prototypes/shared")
	require("__deadlock-beltboxes-loaders__/prototypes/create_loader")

	remove_tech_pack ( data.raw.technology["deadlock-stacking-3"], { "production-science-pack" } )

	deadlock.add_tier({
		transport_belt      = data_util.mod_prefix.."space-transport-belt",
		colour              = colors.space,
		underground_belt    = data_util.mod_prefix.."space-underground-belt",
		splitter            = data_util.mod_prefix.."space-splitter",
		technology          = data_util.mod_prefix.."space-belt",
		order               = "e-f",
		loader_ingredients  = {
			{name = "steel-plate"                               , amount = 6, type = "item"},
			{name = data_util.mod_prefix.."space-transport-belt", amount = 6, type = "item"},
			{name = "lubricant", type = "fluid", amount = 30}
		},
		loader_category     = "crafting-with-fluid",
		beltbox_ingredients = {
			{name = "steel-plate"                               , amount = 6, type = "item"},
			{name = data_util.mod_prefix.."space-transport-belt", amount = 6, type = "item"},
			{name = "advanced-circuit"                          , amount = 6, type = "item"},
			{name = "lubricant", type = "fluid", amount = 30}
		},
		beltbox_category   = "crafting-with-fluid",
		beltbox_technology = "deadlock-stacking-space"
	})

		PROTOTYP ( "recipe", data_util.mod_prefix .. "space-transport-belt-beltbox" ).energy_required = 10
		PROTOTYP ( "recipe", data_util.mod_prefix .. "space-transport-belt-loader" ).energy_required  = 10

	deadlock.add_tier ({
		technology         = data_util.mod_prefix.."deep-space-transport-belt",
		transport_belt     = data_util.mod_prefix.."deep-space-transport-belt-black",
		colour             = colors.deep_space,
		underground_belt   = data_util.mod_prefix.."deep-space-underground-belt-black",
		splitter           = data_util.mod_prefix.."deep-space-splitter-black",
		order              = "e-g",
		loader             = data_util.mod_prefix.."deep-space-transport-belt-loader-black",
		loader_ingredients = {
			{ name = data_util.mod_prefix .. "naquium-plate", amount = 15, type = "item" },
			{ name = data_util.mod_prefix .. "space-transport-belt-loader", amount = 1, type = "item" },
			{ name = data_util.mod_prefix .. "deep-space-transport-belt-black", amount = 4, type = "item" },
			{ name = data_util.mod_prefix .. "superconductive-cable", amount = 1, type = "item" },
			{ name = data_util.mod_prefix .. "aeroframe-scaffold", amount = 5, type = "item" },
			{ name = data_util.mod_prefix .. "heavy-composite", amount = 4, type = "item" },
			{ name = "lubricant", type = "fluid", amount = 60 }
		},
		loader_category     = "space-manufacturing",
		beltbox             = data_util.mod_prefix.."deep-space-transport-belt-beltbox",
		beltbox_ingredients = {
			{name = data_util.mod_prefix.."naquium-plate"                   , amount = 15, type = "item"},
			{name = data_util.mod_prefix.."space-transport-belt-beltbox"    , amount = 1, type = "item"},
			{name = data_util.mod_prefix.."deep-space-transport-belt-black" , amount = 2, type = "item"},
			{name = data_util.mod_prefix.."superconductive-cable"           , amount = 2, type = "item"},
			{name = data_util.mod_prefix.."heavy-assembly"                  , amount = 1, type = "item"},
			{name = data_util.mod_prefix.."holmium-solenoid"                , amount = 1, type = "item"},
			{name = data_util.mod_prefix.."quantum-processor"               , amount = 1, type = "item"},
			{name = data_util.mod_prefix.."naquium-cube"					 , amount = 1, type = "item"},
			{name = "lubricant"       , type = "fluid"     , amount = 60}
		},
		beltbox_category    = "space-manufacturing",
		beltbox_technology  = "deadlock-stacking-space-deep"
	})

	PROTOTYP ( "recipe", data_util.mod_prefix .. "deep-space-transport-belt-beltbox" ).energy_required      = 100
	if data.raw.furnace[data_util.mod_prefix.."deep-space-transport-belt-beltbox"] then
		local target = data.raw.furnace[data_util.mod_prefix.."deep-space-transport-belt-beltbox"].animation.layers
	--	log("testing beltbox coloring")
		for _, layer in pairs (target) do
			if layer.filename and string.find(layer.filename, "base", 1, true) then
			--	log("found correct layer")
				layer.tint            = colors.deep_space_bright
				layer.hr_version.tint = colors.deep_space_bright
			end
		end
	--	log(serpent.block(layers))
		ITEM(data_util.mod_prefix.."deep-space-transport-belt-beltbox").icons[1].tint = colors.deep_space_bright
		data.raw.furnace[data_util.mod_prefix.."deep-space-transport-belt-beltbox"].icons[1].tint = colors.deep_space_bright
	end

	PROTOTYP ( "recipe", data_util.mod_prefix .. "deep-space-transport-belt-loader-black") .energy_required	= 100

	if data.raw["loader-1x1"][data_util.mod_prefix.."deep-space-transport-belt-loader-black"] then
		data.raw["loader-1x1"][data_util.mod_prefix.."deep-space-transport-belt-loader-black"].localised_name = {"entity-name.deep-space-loader", {"entity-name.black"}}
		local target = data.raw["loader-1x1"][data_util.mod_prefix.."deep-space-transport-belt-loader-black"].structure
	--	log("testing loader coloring")
		for _, layers in pairs ({target.direction_in.sheets, target.direction_out.sheets}) do
			for _, layer in pairs (layers) do
				if layer.filename and string.find(layer.filename, "base", 1, true) then
	--				log("found correct layer")
					layer.tint            = colors.deep_space_bright
					layer.hr_version.tint = colors.deep_space_bright
				end
			end
	--		log(serpent.block(layers))
		end
	end

	if data.raw.item[data_util.mod_prefix.."deep-space-transport-belt-loader-black"] then
		data.raw.item[data_util.mod_prefix.."deep-space-transport-belt-loader-black"].icons[1].tint = colors.deep_space_bright
	--	data.raw.item[data_util.mod_prefix.."deep-space-transport-belt-loader-black"].icons[2].tint = colors.deep_space_bright
	end
	if data.raw["loader-1x1"][data_util.mod_prefix.."deep-space-transport-belt-loader-black"] then
		data.raw["loader-1x1"][data_util.mod_prefix.."deep-space-transport-belt-loader-black"].icons[1].tint = colors.deep_space_bright
	--	data.raw["loader-1x1"][data_util.mod_prefix.."deep-space-transport-belt-loader-black"].icons[2].tint = colors.deep_space_bright
	end

	--adding colored loaders, on a global condition that loaders are enabled, 
	--and individual condition that the corresponding colored belt is enabled.
	if settings.startup["deadlock-enable-loaders"].value then
		for _, color in pairs (colors.belts) do
			DBL.create_loader({
				technology         = nil,
				transport_belt     = data_util.mod_prefix.."deep-space-transport-belt-"..color[1],
				colour             = color[2],
				loader             = data_util.mod_prefix.."deep-space-transport-belt-loader-"..color[1],
				order              = "e-g",
				loader_ingredients = {
					{name = data_util.mod_prefix.."deep-space-transport-belt-loader-black", amount = 1, type = "item"},
					{name = "small-lamp"                                                  , amount = 1, type = "item"}
				}
			})
			local proto_name									= data_util.mod_prefix.."deep-space-transport-belt-loader-"..color[1]
			data.raw.recipe[proto_name].enabled 				= false
			data.raw.recipe[proto_name].energy_required    		= 0.5
			data.raw["loader-1x1"][proto_name].localised_name   = {"entity-name.deep-space-loader", {"entity-name."..color[1]}}
			data.raw.item[proto_name].icons[1].tint = colors.deep_space_bright
--			data.raw.item[proto_name].icons[2].tint = color[2]
			data.raw["loader-1x1"][proto_name].icons[1].tint = colors.deep_space_bright
--			data.raw["loader-1x1"][proto_name].icons[2].tint = color[2]
			local target = data.raw["loader-1x1"][proto_name].structure
	--		log("testing loader coloring")
			for _, layers in pairs ({target.direction_in.sheets, target.direction_out.sheets}) do
				for _, layer in pairs (layers) do
					if layer.filename and string.find(layer.filename, "base", 1, true) then
			--			log("found correct layer")
						layer.tint            = colors.deep_space_bright
						layer.hr_version.tint = colors.deep_space_bright
			--[[	elseif layer.filename and string.find(layer.filename, "mask", 1, true) then
						log("found correct layer")
						layer.tint            = color[2]
						layer.hr_version.tint = color[2] ]]
					end
				end
		--		log(serpent.block(layers))
			end
			if (not settings.startup[data_util.mod_prefix.."deep-space-belt-"..color[1]]) or settings.startup[data_util.mod_prefix.."deep-space-belt-"..color[1]].value ~= false then
				table.insert(data.raw.technology[data_util.mod_prefix.."deep-space-transport-belt"].effects, {type = "unlock-recipe", recipe = proto_name})
			end
		end
	end
end

--------------------------------------------------------------------------------------------------
--CRATING

if deadlock_crating then
--	copies the original crating tech, and reapplies it after tier is called,
--	because crating doesn't know how to not overwrite techs and is stupid like that.

	remove_tech_pack ( data.raw.technology["deadlock-crating-3"], { "production-science-pack" } )

	local function make_copy (name)
		return table.deepcopy(data.raw.technology[name])
	end

	local function return_copy (copy)
		local eff, tech
		if copy.name and data.raw.technology[copy.name] then
			eff  = table.deepcopy(data.raw.technology[copy.name].effects)
			tech = copy
			tech.effects = eff
			return tech
		end
	end

	--adds crating tier 
	local copy = make_copy ("deadlock-crating-space")
	deadlock_crating.add_tier({
		tier          = "space",
		ingredients   = {
		 {"low-density-structure"               , 30},
		 {"electric-engine-unit"                ,  5},
		 {data_util.mod_prefix.."heat-shielding",  5},
		 {"stack-inserter"                      ,  5}
		},
		colour        = colors.space,
		speed         = 3,
		pollution     = 2,
		energy        = "1.2MW",
		drain         = "120kW",
		prerequisites = {
			"space-science-pack", 
			"deadlock-crating-2"
		},
		unit = {
			ingredients   =  {
				{"automation-science-pack", 1}, 
				{"logistic-science-pack",   1}, 
				{"chemical-science-pack",   1}, 
				{"space-science-pack",      1},
			},
			count         = 300,
			time          = 30,
		},
		health            = 400
	})
	data.raw.technology["deadlock-crating-space"] = return_copy (copy)
	copy                   = make_copy ("deadlock-crating-space-deep")
	deadlock_crating.add_tier({
		tier          = "space-deep",
		ingredients   = {
			{data_util.mod_prefix.."heavy-assembly"       , 5},
			{data_util.mod_prefix.."heavy-composite"      , 5},
			{data_util.mod_prefix.."aeroframe-bulkhead"   , 10},
			{data_util.mod_prefix.."superconductive-cable", 15},
			{data_util.mod_prefix.."heavy-bearing"        , 5},
			{data_util.mod_prefix.."quantum-processor"    , 1},
			{data_util.mod_prefix.."naquium-cube"		  , 1},
			{data_util.mod_prefix.."naquium-plate"        , 25},
			{"deadlock-crating-machine-space"             ,1}
		},
		colour        = colors.deep_space,
		speed         = 4.26666667,
		pollution     = 1,
		energy        = "1.7MW",
		drain         = "170KW",
		prerequisites = {
			"deadlock-crating-space-astronomic",
			"deadlock-crating-space-biological",
			"deadlock-crating-space-energy",
			"deadlock-crating-space-material",
			data_util.mod_prefix.."deep-space-transport-belt"
		},
		unit = {
			ingredients = {
					{"automation-science-pack"                        , 1}, 
					{"logistic-science-pack"                          , 1}, 
					{"chemical-science-pack"                          , 1}, 
					{"space-science-pack"                             , 1},
					{data_util.mod_prefix.."astronomic-science-pack-4", 1},
					{data_util.mod_prefix.."biological-science-pack-4", 1},
					{data_util.mod_prefix.."energy-science-pack-4"    , 1},
					{data_util.mod_prefix.."material-science-pack-4"  , 1},
					{data_util.mod_prefix.."deep-space-science-pack"  , 1}
				},
			count = 300,
			time  = 30
		},
		health    = 500
	})
	data.raw.technology["deadlock-crating-space-deep"] = return_copy (copy)

	if settings.startup["dl-se-move-crating-machines"].value then
		data.raw["item-subgroup"]["production-machine"].group = "logistics"
		data.raw["item-subgroup"]["production-machine"].order = "bbaa"
	end
	--[[
	if data.raw["assembling-machine"]["deadlock-crating-machine-space-deep"] then
		local target = data.raw["assembling-machine"]["deadlock-crating-machine-space-deep"].animation.layers
	--	log("testing beltbox coloring")
		for _, layer in pairs (target) do
			if layer.filename and string.find(layer.filename, "base", 1, true) then
			--	log("found correct layer")
				layer.tint            = colors.deep_space_bright
				layer.hr_version.tint = colors.deep_space_bright
			end
		end
	--	log(serpent.block(layers))
	end
	]]
	--data.raw["assembling-machine"]["deadlock-crating-machine-space-deep"].icons[1].tint = colors.deep_space_bright
	--ITEM("deadlock-crating-machine-space-deep").icons[1].tint						  = colors.deep_space_bright
--[[
	if settings.startup["dl-se-hide-crates"].value then
		for _, recipe in pairs (data.raw.recipe) do
			if string.find(recipe.name, "deadlock-packrecipe-", 1, true) or string.find(recipe.name, "deadlock-unpackrecipe-", 1, true) then
				recipe.hide_from_player_crafting = true
			end
		end
		for _, character in pairs (data.raw.character) do
			if character.crafting_categories then
				data_util.remove_from_table (character.crafting_categories, "packing")
			end
		end
	end
]]

	--"deadlock-packrecipe-"
	--"deadlock-unpackrecipe-"

	--[[no longer needed, since I make all techs now
	for _, tech in pairs ({"astronomic", "biological", "energy", "material"}) do
		data_util.tech_remove_prerequisites("deadlock-crating-space-"..tech             ,{"deadlock-stacking-space"})
		table.insert(data.raw.technology["deadlock-crating-space-"..tech].prerequisites ,"deadlock-crating-space")
	end
	]]
end

--log(serpent.block(mods))