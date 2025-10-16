local data_util = require("__space-exploration__/data_util")
local pre = data_util.mod_prefix
local external = {
  {"sand"																, "sand-stacked"                          , 1                 , 64},
	{"glass"																, "glass-stacked"                         , 1                 , 64},
	{pre.."heat-shielding"									, "heat-shielding-stacked"                , "space"           , 64},
	{pre.."water-ice"											, "water-ice-stacked"                     , "space"           , 64},
	{pre.."methane-ice"										, "methane-ice-stacked"                   , "space"           , 64},
	{pre.."scrap"													, "scrap-stacked"                         , "space"           , 64},
	{pre.."contaminated-scrap"							, "contaminated-scrap-stacked"            , "space"           , 64},
	{pre.."data-storage-substrate"					, "data-storage-substrate-stacked"        , "space"           , 64},
	{pre.."data-storage-substrate-cleaned"	, "data-storage-substrate-cleaned-stacked", "space"           , 64},
	{pre.."empty-data"											, "data/empty-stacked"                    , "space"           , 64},
	{pre.."junk-data"											, "data/junk-stacked"                     , "space"           , 64},
	{pre.."broken-data"										, "data/broken-stacked"                   , "space"           , 64},
	{pre.."significant-data"								, "data/significant-stacked"              , "space"           , 64},
	{pre.."space-mirror"										, "space-mirror-stacked"                  , "space"           , 64},
	{pre.."material-testing-pack"					, "crate-stacked"                         , "space"           , 64},
	{pre.."astronomic-insight"							, "catalogue/astronomic-insight-stacked"  , "space-astronomic", 64},
	{pre.."observation-frame-blank"				, "observation-frame-blank-stacked"       , "space-astronomic", 64},
	{pre.."gammaray-detector"							, "gammaray-detector-stacked"             , "space-astronomic", 64},
	{pre.."biological-insight"							, "catalogue/biological-insight-stacked"  , "space-biological", 64},
	{pre.."energy-insight"									, "catalogue/energy-insight-stacked"      , "space-energy"    , 64},
  {pre.."superconductive-cable"					, "superconductive-cable-stacked"         , "space-energy"    , 64},
	{pre.."material-insight"								, "catalogue/material-insight-stacked"    , "space-material"  , 64},
  {pre.."cryonite"												, "cryonite-stacked"                      , "space"           , 64},
	{pre.."cryonite-rod"										, "cryonite-rod-stacked"                  , "space"           , 64},
  {pre.."vulcanite"											, "vulcanite-stacked"                     , "space"           , 64},
	{pre.."vulcanite-block"								, "vulcanite-block-stacked"               , "space"           , 64},
  {pre.."beryllium-ore"									, "beryllium-ore-stacked"                 , "space-astronomic", 64},
  {pre.."beryllium-plate"								, "beryllium-plate-stacked"               , "space-astronomic", 64},
	{pre.."aeroframe-pole"									, "aeroframe-pole-stacked"                , "space-astronomic", 64},
  {pre.."vitamelange"										, "vitamelange-stacked"                   , "space-biological", 64},
  {pre.."vitamelange-extract"						, "vitamelange-extract-stacked"           , "space-biological", 64},
  {pre.."holmium-ore"										, "holmium-ore-stacked"                   , "space-energy"    , 64},
  {pre.."holmium-plate"									, "holmium-plate-stacked"                 , "space-energy"    , 64},
	{pre.."holmium-cable"									, "holmium-cable-stacked"                 , "space-energy"    , 64},
  {pre.."iridium-ore"										, "iridium-ore-stacked"                   , "space-material"  , 64},
  {pre.."iridium-plate"									, "iridium-plate-stacked"                 , "space-material"  , 64},
  {pre.."naquium-ore"										, "naquium-ore-stacked"                   , "space-deep"      , 64},
	{pre.."naquium-plate"									, "naquium-plate-stacked"                 , "space-deep"      , 64},
	{pre.."cryonite-ion-exchange-beads"		, false                                   , "space"           , false},
	{pre.."vulcanite-ion-exchange-beads"		, false                                   , "space"           , false},
--  {" ", " ", " ", },
}

if settings.startup["dl-se-extended-stacking"].value and mods["deadlock_stacked_recipes"] then
	local extra = {
		-- Vulk intermediates
		{pre .. "vulcanite-crushed"					, false, "space"						, false, remove_extra_layers = "vulcanite"},
		{pre .. "vulcanite-enriched"					, false, "space"						, false, remove_extra_layers = "vulcanite"},
		--legecy
		{pre .. "vulcanite-washed"						, false, "space"						, false, remove_extra_layers = "vulcanite"},

		-- Cryo intermediates
		{pre .. "cryonite-powder"						, false, "space"						, false, remove_extra_layers = "cryonite"},
		{pre .. "cryonite-crystal"						, false, "space"						, false, remove_extra_layers = "cryonite"},
		--legecy
		{pre .. "cryonite-crushed"						, false, "space"						, false, remove_extra_layers = "cryonite"},
		{pre .. "cryonite-washed"						, false, "space"						, false, remove_extra_layers = "cryonite"},

		-- Beryl intermediates
		{pre .. "beryllium-sulfate"					, false, "space-astronomic"	, false, remove_extra_layers = "beryllium"},
		{pre .. "beryllium-powder"						, false, "space-astronomic"	, false, remove_extra_layers = "beryllium"},
		{pre .. "beryllium-ingot"						, false, "space-astronomic"	, false, remove_extra_layers = "beryllium"},
		--legecy
		{pre .. "beryllium-ore-crushed"			, false, "space-astronomic"	, false, remove_extra_layers = "beryllium"},


		-- Vita intermediates
		{pre .. "vitamelange-nugget"					, false, "space-biological"	, false, remove_extra_layers = "vitamelange"},
		{pre .. "vitamelange-bloom"					, false, "space-biological"	, false, remove_extra_layers = "vitamelange"},
		{pre .. "vitamelange-spice"					, false, "space-biological"	, false, remove_extra_layers = "vitamelange"},
		{pre .. "vitamelange-spice"					, false, "space-biological"	, false, remove_extra_layers = "vitamelange"},
		{pre .. "vitalic-reagent"						, false, "space-biological"	, false, remove_extra_layers = "vitamelange"},
		{pre .. "vitalic-epoxy"							, false, "space-biological"	, false, remove_extra_layers = "vitamelange"},
		{pre .. "self-sealing-gel"						, false, "space-biological"	, false, remove_extra_layers = "vitamelange"},
		--legecy
		{pre .. "vitamelange-roast"					, false, "space-biological"	, false, remove_extra_layers = "vitamelange"},

		-- Holmium intermediates
		{pre .. "holmium-ore-crushed"				, false, "space-energy"			, false, remove_extra_layers = "holmium"},
		{pre .. "holmium-chloride"						, false, "space-energy"			, false, remove_extra_layers = "holmium"},
		{pre .. "holmium-powder"							, false, "space-energy"			, false, remove_extra_layers = "holmium"},
		{pre .. "holmium-ingot"							, false, "space-energy"			, false, remove_extra_layers = "holmium"},
		--legecy
		{pre .. "holmium-ore-washed"					, false, "space-energy"			, false, remove_extra_layers = "holmium"},

		-- Iridium intermediates
		{pre .. "iridium-ore-crushed"				, false, "space-material"		, false, remove_extra_layers = "iridium"},
		{pre .. "iridium-blastcake"					, false, "space-material"		, false, remove_extra_layers = "iridium"},
		{pre .. "iridium-powder"							, false, "space-material"		, false, remove_extra_layers = "iridium"},
		{pre .. "iridium-ingot"							, false, "space-material"		, false, remove_extra_layers = "iridium"},
		--legecy
		{pre .. "iridium-ore-washed"					, false, "space-material"		, false, remove_extra_layers = "iridium"},

		-- Naq intermediates
		{pre .. "naquium-ore-crushed"				, false, "space-deep"				, false, remove_extra_layers = "naquium"},
		{pre .. "naquium-refined"						, false, "space-deep"				, false, remove_extra_layers = "naquium"},
		{pre .. "naquium-powder"							, false, "space-deep"				, false, remove_extra_layers = "naquium"},
		{pre .. "naquium-crystal"						, false, "space-deep"				, false, remove_extra_layers = "naquium"},
		{pre .. "naquium-ingot"							, false, "space-deep"				, false, remove_extra_layers = "naquium"},
		--legecy
		{pre .. "naquium-ore-washed"					, false, "space-deep"				, false, remove_extra_layers = "naquium"},

		-- Bio stuff
		{pre .. "genetic-data"								, false, "space-biological"	, false, remove_extra_layers = "data"},
		{pre .. "experimental-genetic-data"	, false, "space-biological"	, false, remove_extra_layers = "data"},
		{pre .. "bioelectrics-data"					, false, "space-biological"	, false, remove_extra_layers = "data"},
		{pre .. "biomechanical-data"					, false, "space-biological"	, false, remove_extra_layers = "data"},

		-- Non-space materials
		{pre .. "iron-ingot"									, false, "space"						, false, remove_extra_layers = "ingot"},
		{pre .. "copper-ingot"								, false, "space"						, false, remove_extra_layers = "ingot"},
		{pre .. "steel-ingot"								, false, "space"						, false, remove_extra_layers = "ingot"},
	--	{pre.."enriched-naquium"			, false, "space-deep"				, false},
  --{" ", false, " ", nil, remove_extra_layers = ""},

	}
	for _, item in pairs (extra) do
		table.insert(external, item)
	end
	--log("adding extra items")

	if mods["Krastorio2"] then
		local extra2 = {
			{"se-kr-fine-imersite-powder", false, 3, nil, remove_extra_layers = "imersite"},
			--{" ", false, " ", nil, remove_extra_layers = ""},
			--{" ", false, " ", nil, remove_extra_layers = ""},
		}

		for _, item in pairs (extra2) do

			table.insert(external, item)

		end

	end

	--stacking for core fragments
	for _, fragment in pairs (data.raw.item) do
		if string.find (fragment.name, "core-fragment", 1, true) and not string.find (fragment.name, "delivery-cannon-package", 1, true) then
			table.insert (external, {fragment.name, false, 3, false, remove_extra_layers = "core-fragment"})
		--else
			--log ("didn't find "..pre .. "core-fragment-" .. name)
		end
	end
end

return external

--Crushed cryonite
--Crushed vulcanite
--Crushed beryl
--Crushed holminte
--Crushed iridite
--Crushed naquitite
--Vitamelange nugget
--Washed cryonite
--Washed vulcanite
--Beryllium sulfate
--Washed holminte
--Washed iridite
--Washed naquitite
--Enriched naquium
--Anion Ion Exchange Beads
--Cation Ion Exchange Beads
--Beryllium powder
--Holmium powder
--Naquium powder
--Iridium powder
--Vitamelange roast
--Beryllium ingot
--Holmium ingot
--Iridium ingot
--Naquium ingot