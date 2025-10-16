local type 								= "loader-1x1"
local name 								= "se-space-transport-belt-loader"
local collision_mask_util = require("__space-exploration__/collision-mask-util-extended/control/collision-mask-util-control")

function is_space (zone)
	return zone.type == "orbit" or 
	zone.type == "star" or 
	zone.type == "asteroid-belt" or 
	zone.type == "asteroid-field" or 
	zone.type == "anomaly" or
	zone.type == "spaceship"
end

function get_zone_index ()
	return remote.call ("space-exploration", "get_zone_index", {})
end

function find_collision_layer (entity)
	local space_collision = global.named_collision_masks.space_collision_layer
	if entity.collision_mask then
		if entity.collision_mask[space_collision] then
			return true
		end
	end
	return false
end

function replace_structure (entity, name)
	local surface = entity.surface
	local para = {
		position			= entity.position,
		force					= entity.force,
		direction			= entity.direction,
		operable			= entity.operable,
		active				= entity.active,
		destructible	= entity.destructible,
		rotatable			= entity.rotatable,
		loader_type		= entity.loader_type,
		filter = {},
	}
	if para.loader_type == "output" then
		para.direction = (para.direction + 4) % 8
	end
	if entity.filter_slot_count > 0 then -- copy filter slots
		for i = 1,entity.filter_slot_count,1 do
			table.insert(para.filter, entity.get_filter(i))
		end
	end

--	log(serpent.block(para))

	entity.destroy()
	local repl 		= surface.create_entity{ -- create copy entity
		name 			= name,
		position 	= para.position,
		force			= para.force,
		direction	= para.direction
	} 
	repl.operable			= para.operable
	repl.active				= para.active
	repl.destructible = para.destructible
	repl.rotatable		= para.rotatable
	repl.loader_type	= para.loader_type
	repl.rotatable		= para.rotatable
	repl.update_connections ()
	for i, slot in pairs (para.filter) do
		repl.set_filter (i, slot)
	end
	return repl
end

function update_loaders ()
	local zones = get_zone_index () -- get all zones
	for _, zone in pairs (zones) do
		if is_space (zone) then  -- is this a space surface?
			local surface = game.surfaces[zone.name] 
			if surface then
				local entities = surface.find_entities_filtered {type = type} -- find a list of all loaders
				if entities then 

					for _, luaentity in pairs (entities) do
						local entity = luaentity.prototype
						if entity and entity.order:find("deadlock") then -- is this a deadlock loader? may not work if other mods mess with orders without preserving the original string.
							if find_collision_layer(entity) then -- does this entity collide with space layer?
								replace_structure (luaentity, name)
							end
						end
					end

				end
			end
		end
	end
end

function on_init ()
	global.named_collision_masks = global.named_collision_masks or {} 
	global.named_collision_masks.space_collision_layer = collision_mask_util.get_named_collision_mask("space-tile")
	
	if settings.startup["dl-se-loader-update"].value == "on-init" then
		update_loaders ()
	end
end

function on_configuration_changed ()
	global.named_collision_masks = global.named_collision_masks or {} 
	global.named_collision_masks.space_collision_layer = collision_mask_util.get_named_collision_mask("space-tile")

	if settings.startup["dl-se-loader-update"].value == "on-configuration-changed" then
		update_loaders ()
	end
end

script.on_init(on_init)
script.on_configuration_changed(on_configuration_changed)