-- Dungeon Set Upgrade: the Tier 0.5 (Dungeon Set 2) quest chain.
-- Quests, quest givers, required items and gold: Wowhead /forever/ quest pages.
-- Vendor prices and drop locations: https://www.wowhead.com/forever/guide/tier-05-dungeon-set-2-quest-locations-rewards
-- Rewards are in WildAttuneQuestRewards.lua.
--
-- The chain is the same for every class except the Dungeon Set 1 pieces handed in
-- and the four hand-in quests, so the attunements are built from the tables below.
-- There is one attunement per class, faction and part:
--   1 Bracers, 2 Belt and Gloves, 3 Boots, Legs and Shoulders, 4 Helm and Chest.
-- Parts 2 to 4 start with a TYPE="WildAttune" step for the part before.
-- WildAttune ids are 6CPF: class (1-9, in the order of the table), part (1-4), faction (1 Alliance, 2 Horde).
-- Druid, part 2, Horde is "6122".

local L = WildAttuneLang
local DUNGEON = "dungeon"
local QUEST_ICON = "Interface\\Icons\\inv_scroll_03"

-- Alliance / Horde: An Earnest Proposition, Just Compensation, Anthion's Parting Words, Saving the Best for Last.
-- gear: the Dungeon Set 1 pieces each of those quests takes, as {item id, icon}.
local classes = {
	{ CLASS = "DRUID",
		Alliance = {8905, 8926, 8951, 8999}, Horde = {8913, 8927, 9016, 9007},
		gear = {
			{ {16714, "inv_bracer_09"} }, -- Wildheart Bracers
			{ {16716, "inv_belt_15"}, {16717, "inv_gauntlets_17"} }, -- Wildheart Belt, Wildheart Gloves
			{ {16715, "inv_boots_08"}, {16719, "inv_pants_08"}, {16718, "inv_shoulder_01"} }, -- Wildheart Boots, Wildheart Kilt, Wildheart Spaulders
			{ {16720, "inv_helmet_27"}, {16706, "inv_chest_plate06"} }, -- Wildheart Cowl, Wildheart Vest
		},
	},
	{ CLASS = "HUNTER",
		Alliance = {8906, 8931, 8952, 9000}, Horde = {8914, 8938, 9017, 9008},
		gear = {
			{ {16681, "inv_bracer_17"} }, -- Beaststalker's Bindings
			{ {16680, "inv_belt_28"}, {16676, "inv_gauntlets_10"} }, -- Beaststalker's Belt, Beaststalker's Gloves
			{ {16675, "inv_boots_plate_07"}, {16678, "inv_pants_03"}, {16679, "inv_shoulder_10"} }, -- Beaststalker's Boots, Beaststalker's Pants, Beaststalker's Mantle
			{ {16677, "inv_helmet_24"}, {16674, "inv_chest_chain_03"} }, -- Beaststalker's Cap, Beaststalker's Tunic
		},
	},
	{ CLASS = "MAGE",
		Alliance = {8907, 8932, 8953, 9001}, Horde = {8915, 8939, 9018, 9014},
		gear = {
			{ {16683, "inv_jewelry_ring_23"} }, -- Magister's Bindings
			{ {16685, "inv_belt_08"}, {16684, "inv_gauntlets_17"} }, -- Magister's Belt, Magister's Gloves
			{ {16682, "inv_boots_02"}, {16687, "inv_pants_06"}, {16689, "inv_shoulder_23"} }, -- Magister's Boots, Magister's Leggings, Magister's Mantle
			{ {16686, "inv_crown_02"}, {16688, "inv_chest_cloth_25"} }, -- Magister's Crown, Magister's Robes
		},
	},
	-- Horde paladins use Forever quests 97411-97414. Each offers a choice of three rewards.
	{ CLASS = "PALADIN",
		Alliance = {8908, 8933, 8954, 9002}, Horde = {97411, 97412, 97413, 97414},
		gear = {
			{ {16722, "inv_bracer_14"} }, -- Lightforge Bracers
			{ {16723, "inv_belt_11"}, {16724, "inv_gauntlets_19"} }, -- Lightforge Belt, Lightforge Gauntlets
			{ {16725, "inv_boots_plate_03"}, {16728, "inv_pants_04"}, {16729, "inv_shoulder_10"} }, -- Lightforge Boots, Lightforge Legplates, Lightforge Spaulders
			{ {16727, "inv_helmet_08"}, {16726, "inv_chest_plate03"} }, -- Lightforge Helm, Lightforge Breastplate
		},
	},
	{ CLASS = "PRIEST",
		Alliance = {8909, 8934, 8955, 9003}, Horde = {8916, 8940, 9019, 9009},
		gear = {
			{ {16697, "inv_belt_31"} }, -- Devout Bracers
			{ {16696, "inv_belt_10"}, {16692, "inv_gauntlets_14"} }, -- Devout Belt, Devout Gloves
			{ {16691, "inv_boots_05"}, {16694, "inv_pants_08"}, {16695, "inv_shoulder_02"} }, -- Devout Sandals, Devout Skirt, Devout Mantle
			{ {16693, "inv_crown_01"}, {16690, "inv_chest_cloth_11"} }, -- Devout Crown, Devout Robe
		},
	},
	{ CLASS = "ROGUE",
		Alliance = {8910, 8935, 8956, 9004}, Horde = {8917, 8941, 9020, 9010},
		gear = {
			{ {16710, "inv_bracer_07"} }, -- Shadowcraft Bracers
			{ {16713, "inv_belt_03"}, {16712, "inv_gauntlets_24"} }, -- Shadowcraft Belt, Shadowcraft Gloves
			{ {16711, "inv_boots_08"}, {16709, "inv_pants_02"}, {16708, "inv_shoulder_07"} }, -- Shadowcraft Boots, Shadowcraft Pants, Shadowcraft Spaulders
			{ {16707, "inv_helmet_41"}, {16721, "inv_chest_leather_07"} }, -- Shadowcraft Cap, Shadowcraft Tunic
		},
	},
	-- Alliance shamans use Forever quests 97447-97450. Each offers a choice of three rewards.
	{ CLASS = "SHAMAN",
		Alliance = {97447, 97448, 97449, 97450}, Horde = {8918, 8942, 8957, 9011},
		gear = {
			{ {16671, "inv_bracer_02"} }, -- Bindings of Elements
			{ {16673, "inv_belt_16"}, {16672, "inv_gauntlets_11"} }, -- Cord of Elements, Gauntlets of Elements
			{ {16670, "inv_boots_wolf"}, {16668, "inv_pants_03"}, {16669, "inv_shoulder_29"} }, -- Boots of Elements, Kilt of Elements, Pauldrons of Elements
			{ {16667, "inv_helmet_04"}, {16666, "inv_chest_chain_11"} }, -- Coif of Elements, Vest of Elements
		},
	},
	{ CLASS = "WARLOCK",
		Alliance = {8911, 8936, 8958, 9005}, Horde = {8919, 8943, 9021, 9012},
		gear = {
			{ {16703, "inv_bracer_13"} }, -- Dreadmist Bracers
			{ {16702, "inv_belt_12"}, {16705, "inv_gauntlets_32"} }, -- Dreadmist Belt, Dreadmist Wraps
			{ {16704, "inv_boots_05"}, {16699, "inv_pants_08"}, {16701, "inv_misc_bone_taurenskull_01"} }, -- Dreadmist Sandals, Dreadmist Leggings, Dreadmist Mantle
			{ {16698, "inv_helmet_29"}, {16700, "inv_chest_cloth_49"} }, -- Dreadmist Mask, Dreadmist Robe
		},
	},
	{ CLASS = "WARRIOR",
		Alliance = {8912, 8937, 8959, 9006}, Horde = {8920, 8944, 9022, 9013},
		gear = {
			{ {16735, "inv_bracer_18"} }, -- Bracers of Valor
			{ {16736, "inv_belt_34"}, {16737, "inv_gauntlets_26"} }, -- Belt of Valor, Gauntlets of Valor
			{ {16734, "inv_boots_plate_03"}, {16732, "inv_pants_04"}, {16733, "inv_shoulder_30"} }, -- Boots of Valor, Legplates of Valor, Spaulders of Valor
			{ {16731, "inv_helmet_02"}, {16730, "inv_chest_plate03"} }, -- Helm of Valor, Breastplate of Valor
		},
	},
}

-- Quests that differ by faction, and the sample An Earnest Proposition asks for.
-- sample: {item id, icon, zone}
local factions = {
	{ FACTION = "Alliance", index = 1, city = L["Ironforge"],
		sample = {21928, "spell_shadow_lifedrain", L["Winterspring"]}, -- Winterspring Blood Sample
		device = 8922,    -- A Supernatural Device
		back = 8977,      -- Return to Deliana
		anthion = 8929,   -- In Search of Anthion
		beginning = 8997, -- Back to the Beginning
	},
	{ FACTION = "Horde", index = 2, city = L["Orgrimmar"],
		sample = {22381, "inv_misc_slime_01", L["Silithus"]}, -- Silithus Venom Sample
		device = 8923,    -- A Supernatural Device
		back = 8978,      -- Return to Mokvar
		anthion = 8930,   -- In Search of Anthion
		beginning = 8998, -- Back to the Beginning
	},
}

-- Bodley gives each player one version of these four quests. Wowhead limits some versions to
-- certain classes, and lists no class on the others. Each class gets the versions limited to it
-- plus the versions open to everyone, drawn side by side as OR steps.
-- {quest id, where the objective is, classes (nil for everyone)}
local components = {
	{8962, L["Silithus"], {WARRIOR = true, MAGE = true}},            -- Druidical Remains, Hive'Regal
	{8963, L["Winterspring"], {WARLOCK = true, DRUID = true}},       -- Starbreeze Village Relic, Frostwhisper Gorge
	{8964, L["Eastern Plaguelands"], {HUNTER = true, ROGUE = true}}, -- Brilliant Sword of Zealotry, Tyr's Hand
	{8965, L["Hillsbrad Foothills"]},                                -- Soul Ashes of the Banished, Purgation Isle
}
local leftPiece = {
	{8966, L["Lower Blackrock Spire"]},                     -- Mor Grayhoof
	{8967, L["Dire Maul"]},                                 -- Isalien, Dire Maul East
	{8968, L["Stratholme"], {HUNTER = true, ROGUE = true}}, -- Jarien and Sothos
	{8969, L["Scholomance"]},                               -- Kormok
}
local moreComponents = {
	{8985, L["Winterspring"], {WARRIOR = true, ROGUE = true}}, -- Starbreeze Village Relic
	{8986, L["Silithus"]},                                     -- Druidical Remains
	{8987, L["Eastern Plaguelands"]},                          -- Brilliant Sword of Zealotry
	{8988, L["Hillsbrad Foothills"]},                          -- Soul Ashes of the Banished
}
local rightPiece = {
	{8989, L["Lower Blackrock Spire"], {PALADIN = true, SHAMAN = true, DRUID = true}}, -- Mor Grayhoof
	{8990, L["Dire Maul"], {WARRIOR = true, ROGUE = true}},                           -- Isalien, Dire Maul East
	{8991, L["Stratholme"]},                                                          -- Jarien and Sothos
	{8992, L["Scholomance"]},                                                         -- Kormok
}

-------------------------------------------------------------------------
-- Step builders
-------------------------------------------------------------------------

local function icon(name)
	return "Interface\\Icons\\" .. name
end

-- kind: "Quest", "Pick Up" or "Turn In"
local function quest(kind, id, location, marker)
	return {TYPE = kind, STEP = "", LOCATION = location, ID_WOWHEAD = tostring(id), ICON = QUEST_ICON, MARKER = marker}
end

-- ANYTIME: owning the item does not mark the steps above it done. Most of these can be
-- bought, crafted or farmed before the quest (the armor to trade in above all), and the
-- quest steps are tracked from the quest log anyway.
local function item(id, iconName, count, location, marker)
	local s = {TYPE = "Item", STEP = "", LOCATION = location or "", ID_WOWHEAD = tostring(id), ICON = icon(iconName), MARKER = marker, ANYTIME = true}
	if count ~= nil and count > 1 then s.COUNT = count end
	return s
end

-- A Dungeon Set 1 piece from the class table.
local function piece(entry)
	return item(entry[1], entry[2])
end

-- copper: 10000 is one gold. pays: the item this gold buys, for a vendor price.
local function gold(copper, note, pays)
	local s = {TYPE = "Gold", STEP = note, LOCATION = "", ID_WOWHEAD = tostring(copper), ICON = icon("inv_misc_coin_01")}
	if pays ~= nil then s.PAYS = tostring(pays) end
	return s
end

local function level(n)
	return {TYPE = "Level", STEP = L["Reach level"] .. " " .. n, LOCATION = "", ID_WOWHEAD = tostring(n), ICON = icon("spell_holy_innerfire")}
end

-- The part before this one. GATE keeps this part out of the Next window until that part is complete.
local function previousPart(a)
	return {TYPE = "WildAttune", STEP = a.PART, LOCATION = "", ID_WOWHEAD = a.ID, ICON = a.ICON, GATE = true}
end

local function finish(a)
	return {TYPE = "End", STEP = "Attuned", LOCATION = "", ID_WOWHEAD = "0", ICON = a.ICON}
end

-- One row of OR steps: the versions of a quest this class can be given.
local function versions(list, class)
	local row = {OR = true}
	for _, v in ipairs(list) do
		if v[3] == nil or v[3][class] then
			local marker = nil
			if list == leftPiece or list == rightPiece then marker = DUNGEON end
			row[#row + 1] = quest("Quest", v[1], v[2], marker)
		end
	end
	return row
end

local setAttunes = {}
local setSteps = {}

-- Rows run top to bottom, so the chain is one column that widens where several things are needed at once.
-- Every step follows all the steps of the row above. When that row is an OR row, any one of them is enough.
-- The first step listed in a row is drawn on the left (the layout puts the lowest ID on the right).
local function addChain(a, rows)
	local above, aboveIsOr = nil, false
	for r, row in ipairs(rows) do
		local follows = "0"
		if above ~= nil then
			follows = table.concat(above, aboveIsOr and "|" or "&")
		end
		local n = #row
		local isOr = (row.OR and n > 1) and true or false
		local ids = {}
		for i, s in ipairs(row) do
			s.ID_ATTUNE = a.ID
			s.ID = tostring(r * 10 + (n - i))
			s.STAGE = tostring(r)
			s.FOLLOWS = follows
			if isOr then s.OR = true end
			ids[#ids + 1] = s.ID
			setSteps[#setSteps + 1] = s
		end
		above, aboveIsOr = ids, isOr
	end
end

-------------------------------------------------------------------------
-- The four parts
-------------------------------------------------------------------------

local parts = {
	{ name = L["DungeonSet_Bracers"], desc = L["DungeonSet_Desc_Bracers"], iconPiece = 1 },
	{ name = L["DungeonSet_BeltGloves"], desc = L["DungeonSet_Desc_BeltGloves"], iconPiece = 2 },
	{ name = L["DungeonSet_BootsLegsShoulders"], desc = L["DungeonSet_Desc_BootsLegsShoulders"], iconPiece = 3 },
	{ name = L["DungeonSet_HelmChest"], desc = L["DungeonSet_Desc_HelmChest"], iconPiece = 1 },
}

-- Part 1: An Earnest Proposition. 20 gold.
parts[1].rows = function(a, class, f, gear, handIn)
	return {
		{ level(58) },
		{ quest("Pick Up", handIn, f.city) },
		{ piece(gear[1]), item(f.sample[1], f.sample[2], 15, f.sample[3]), gold(200000, L["Gold_QuestFee"]) },
		{ quest("Turn In", handIn, f.city) },
		{ finish(a) },
	}
end

-- Part 2: Mux Manascrambler's Ghost Revealer, then Just Compensation. 40 gold fee, 40 gold for the rod.
parts[2].rows = function(a, class, f, gear, handIn, before)
	return {
		{ previousPart(before) },
		{ quest("Quest", f.device, f.city) },
		{ quest("Pick Up", 8921, L["Tanaris"]) }, -- The Ectoplasmic Distiller
		{
			item(16006, "inv_gizmo_07"),                                -- Delicate Arcanite Converter
			item(16203, "inv_enchant_essenceeternallarge", 4),          -- Greater Eternal Essence
			item(13423, "inv_potion_68", 10),                           -- Stonescale Oil
			item(22338, "inv_misc_dust_02", 25, L["Burning Steppes"]),  -- Volcanic Ash
			gold(400000, L["Gold_QuestFee"]),
		},
		{ quest("Turn In", 8921, L["Tanaris"]) },
		{ quest("Pick Up", 8924, L["Tanaris"]) }, -- Hunting for Ectoplasm
		{
			item(21937, "inv_potion_33", 12, L["Silithus"]),            -- Scorched Ectoplasm
			item(21936, "inv_potion_20", 12, L["Winterspring"]),        -- Frozen Ectoplasm
			item(21935, "inv_potion_29", 12, L["Eastern Plaguelands"]), -- Stable Ectoplasm
		},
		{ quest("Turn In", 8924, L["Tanaris"]) },
		{ quest("Pick Up", 8925, L["Tanaris"]) }, -- A Portable Power Source
		{ item(21938, "inv_misc_gem_bloodstone_02", 1, L["Burning Steppes"]) }, -- Magma Core, from Magma Lord Bokk
		{ quest("Turn In", 8925, L["Tanaris"]) },
		{ quest("Pick Up", 8928, L["Tanaris"]) }, -- A Shifty Merchant
		{ gold(400000, L["Gold_VendorPrice"], 21939) },
		{ item(21939, "inv_staff_18", 1, L["Winterspring"]) }, -- Fel Elemental Rod, sold by Vi'el in Darkwhisper Gorge
		{ quest("Turn In", 8928, L["Tanaris"]) },
		{ quest("Quest", f.back, L["Tanaris"]) },
		{ quest("Pick Up", handIn, f.city) },
		{ piece(gear[1]), piece(gear[2]) },
		{ quest("Turn In", handIn, f.city) },
		{ finish(a) },
	}
end

-- Part 3: Anthion Harmon and Falrin Treeshaper, then Anthion's Parting Words. No gold.
parts[3].rows = function(a, class, f, gear, handIn, before)
	return {
		{ previousPart(before) },
		{ quest("Quest", f.anthion, f.city) },
		{ quest("Quest", 8945, L["Eastern Plaguelands"], DUNGEON) }, -- Dead Man's Plea, ends at Ysida Harmon in Stratholme
		{ quest("Quest", 8946, L["Stratholme"], DUNGEON) },          -- Proof of Life
		{ quest("Pick Up", 8947, L["Eastern Plaguelands"]) },        -- Anthion's Strange Request
		{
			item(11371, "inv_ingot_mithril", 3),     -- Dark Iron Bar
			item(12810, "inv_misc_rune_05", 20),     -- Enchanted Leather
			item(14342, "inv_fabric_moonrag_01", 3), -- Mooncloth
			item(15407, "inv_misc_pelt_bear_03", 4), -- Cured Rugged Hide
		},
		{ quest("Turn In", 8947, L["Eastern Plaguelands"]) },
		{ quest("Quest", 8948, L["Eastern Plaguelands"], DUNGEON) }, -- Anthion's Old Friend, ends at Falrin Treeshaper in Dire Maul
		{ quest("Pick Up", 8949, L["Dire Maul"], DUNGEON) },         -- Falrin's Vendetta
		{ item(21982, "inv_jewelry_necklace_19", 25, L["Dire Maul"], DUNGEON) }, -- Ogre Warbeads, also from ogres in Blackrock Spire
		{ quest("Turn In", 8949, L["Dire Maul"], DUNGEON) },
		{ quest("Pick Up", 8950, L["Dire Maul"], DUNGEON) },         -- The Instigator's Enchantment
		{
			item(22224, "inv_poison_mindnumbing", 1, L["Dire Maul"], DUNGEON), -- Jeering Spectre's Essence
			item(20520, "spell_shadow_sealofkings", 4),                        -- Dark Rune
			item(14344, "inv_enchant_shardbrilliantlarge", 8),                 -- Large Brilliant Shard
		},
		{ quest("Turn In", 8950, L["Dire Maul"], DUNGEON) },
		{ quest("Pick Up", 9015, L["Dire Maul"], DUNGEON) },         -- The Challenge
		{ item(22047, "inv_jewelry_necklace_28", 1, L["Blackrock Depths"], DUNGEON) }, -- Top Piece of Lord Valthalak's Amulet, Ring of the Law
		{ quest("Turn In", 9015, L["Eastern Plaguelands"]) },
		{ quest("Pick Up", handIn, L["Eastern Plaguelands"]) },
		{ piece(gear[1]), piece(gear[2]), piece(gear[3]) },
		{ quest("Turn In", handIn, f.city) },
		{ finish(a) },
	}
end

-- Part 4: Bodley and Lord Valthalak, then Saving the Best for Last. 120 gold for the Hallowed Brazier.
parts[4].rows = function(a, class, f, gear, handIn, before)
	return {
		{ previousPart(before) },
		-- Bodley's Unfortunate Fate. Forever lists 8960 for both factions, started by Deliana or Mokvar.
		-- Classic's Horde version is 9032; its Forever page has no quest giver.
		{ quest("Quest", 8960, f.city) },
		{ quest("Pick Up", 8961, L["Blackrock Mountain"]) }, -- Three Kings of Flame
		-- The Argent Dawn quartermasters sell the Hallowed Brazier at Honored.
		{
			{TYPE = "Rep", STEP = L["Honored with"] .. " " .. L["Argent Dawn"], LOCATION = "529", ID_WOWHEAD = "9000", ICON = icon("inv_jewelry_talisman_07"), ANYTIME = true},
			gold(1200000, L["Gold_VendorPrice"], 22014),
		},
		{
			item(22014, "inv_misc_enggizmos_21"),                                    -- Hallowed Brazier
			item(21987, "inv_ore_thorium_01", 1, L["Blackrock Depths"], DUNGEON),    -- Incendicite of Incendius, from Lord Incendius
			item(21988, "inv_ammo_firetar", 1, L["Upper Blackrock Spire"], DUNGEON), -- Ember of Emberseer, from Pyroguard Emberseer
			item(279415, "inv_misc_ashenpigment", 1, L["Burning Steppes"]),          -- Ash of Asharell, from Executor Asharell (Forgotten Brazier)
		},
		{ quest("Turn In", 8961, L["Blackrock Mountain"]) },
		versions(components, class),     -- Components of Importance
		versions(leftPiece, class),      -- The Left Piece of Lord Valthalak's Amulet
		{ quest("Pick Up", 8970, L["Blackrock Mountain"]) }, -- I See Alcaz Island In Your Future...
		{ item(22094, "inv_misc_herb_11a", 20, L["Dustwallow Marsh"]) }, -- Bloodkelp, from the Strashaz naga on Alcaz Island
		{ quest("Turn In", 8970, L["Blackrock Mountain"]) },
		versions(moreComponents, class), -- More Components of Importance
		versions(rightPiece, class),     -- The Right Piece of Lord Valthalak's Amulet
		{ quest("Pick Up", 8994, L["Blackrock Mountain"]) }, -- Final Preparations
		{
			item(22138, "inv_bracer_15", 40, L["Lower Blackrock Spire"], DUNGEON), -- Blackrock Bracer, from orcs in either half of Blackrock Spire
			item(13512, "inv_potion_41"),                                          -- Flask of Supreme Power
		},
		{ quest("Turn In", 8994, L["Blackrock Mountain"]) },
		{ quest("Quest", 8995, L["Blackrock Mountain"], DUNGEON) },    -- Mea Culpa, Lord Valthalak, ends at his spirit in Upper Blackrock Spire
		{ quest("Quest", 8996, L["Upper Blackrock Spire"], DUNGEON) }, -- Return to Bodley
		{ quest("Quest", f.beginning, L["Blackrock Mountain"]) },
		{ quest("Pick Up", handIn, f.city) },
		{ piece(gear[1]), piece(gear[2]) },
		{ quest("Turn In", handIn, f.city) },
		{ finish(a) },
	}
end

-------------------------------------------------------------------------
-- Quest info and quest givers
-------------------------------------------------------------------------

-- {required level, group size}. The hand-in quests are added per class below.
local setQuestInfo = {
	[8922] = {58, 1}, [8923] = {58, 1}, [8921] = {58, 1}, [8924] = {58, 1}, [8925] = {58, 1},
	[8928] = {58, 2}, [8977] = {58, 1}, [8978] = {58, 1},
	[8929] = {58, 1}, [8930] = {58, 1}, [8945] = {58, 5}, [8946] = {58, 5}, [8947] = {58, 1},
	[8948] = {58, 5}, [8949] = {58, 5}, [8950] = {58, 5}, [9015] = {58, 5},
	[8960] = {58, 1}, [8961] = {58, 10},
	[8962] = {58, 2}, [8963] = {58, 2}, [8964] = {58, 2}, [8965] = {58, 2},
	[8966] = {58, 5}, [8967] = {58, 5}, [8968] = {58, 5}, [8969] = {58, 5},
	[8970] = {58, 3},
	[8985] = {58, 2}, [8986] = {58, 2}, [8987] = {58, 2}, [8988] = {58, 2},
	[8989] = {58, 5}, [8990] = {58, 5}, [8991] = {58, 5}, [8992] = {58, 5},
	[8994] = {58, 5}, [8995] = {58, 10}, [8996] = {58, 10},
	[8997] = {58, 1}, [8998] = {58, 1},
}

-- {uiMapID, x, y, NPC}. Givers inside a dungeon are stored at its entrance, like WildAttuneQuestGivers.lua.
local setQuestGivers = {
	[8922] = {1455, 43.4, 52.2, "Deliana"}, -- Deliana, Ironforge; shamans: Deliana (npc 230319) at 43.4, 51.4. Ends at Mux Manascrambler, Tanaris
	[8923] = {1454, 34.8, 38.0, "Mokvar"}, -- Mokvar, Orgrimmar; paladins: Mokvar (npc 230317), same spot. Ends at Mux Manascrambler, Tanaris
	[8921] = {1446, 52.4, 27.2, "Mux Manascrambler"}, -- Mux Manascrambler, Tanaris
	[8924] = {1446, 52.4, 27.2, "Mux Manascrambler"}, -- Mux Manascrambler, Tanaris
	[8925] = {1446, 52.4, 27.2, "Mux Manascrambler"}, -- Mux Manascrambler, Tanaris
	[8928] = {1446, 52.4, 27.2, "Mux Manascrambler"}, -- Mux Manascrambler, Tanaris
	[8977] = {1446, 52.4, 27.2, "Mux Manascrambler"}, -- Mux Manascrambler, Tanaris; turn in to Deliana, Ironforge
	[8978] = {1446, 52.4, 27.2, "Mux Manascrambler"}, -- Mux Manascrambler, Tanaris; turn in to Mokvar, Orgrimmar
	[8929] = {1455, 43.4, 52.2, "Deliana"}, -- Deliana, Ironforge; shamans: Deliana (npc 230319) at 43.4, 51.4. Ends at Anthion Harmon, Eastern Plaguelands
	[8930] = {1454, 34.8, 38.0, "Mokvar"}, -- Mokvar, Orgrimmar; paladins: Mokvar (npc 230317), same spot. Ends at Anthion Harmon, Eastern Plaguelands
	[8945] = {1423, 26.0, 11.6, "Anthion Harmon"}, -- Anthion Harmon, Eastern Plaguelands; turn in to Ysida Harmon inside Stratholme
	[8946] = {1423, nil, nil, "Ysida Harmon"}, -- Ysida Harmon, inside Stratholme. Wowhead lists no coordinates. Turn in to Anthion Harmon
	[8947] = {1423, 26.0, 11.6, "Anthion Harmon"}, -- Anthion Harmon, Eastern Plaguelands
	[8948] = {1423, 26.0, 11.6, "Anthion Harmon"}, -- Anthion Harmon, Eastern Plaguelands; turn in to Falrin Treeshaper inside Dire Maul
	[8949] = {1444, 62.0, 33.3, "Falrin Treeshaper"}, -- Falrin Treeshaper (entrance); in the Athenaeum, Dire Maul
	[8950] = {1444, 62.0, 33.3, "Falrin Treeshaper"}, -- Falrin Treeshaper (entrance); in the Athenaeum, Dire Maul
	[9015] = {1444, 62.0, 33.3, "Falrin Treeshaper"}, -- Falrin Treeshaper (entrance); turn in to Anthion Harmon, Eastern Plaguelands
	[8960] = {1455, 43.4, 52.2, "Deliana"}, -- Deliana, Ironforge; also Mokvar, Orgrimmar 34.8, 38.0 (set per faction below). Ends at Bodley, Blackrock Mountain
	[8961] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain (Burning Steppes map)
	[8962] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8963] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8964] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8965] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8966] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8967] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8968] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8969] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8970] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8985] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8986] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8987] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8988] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8989] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8990] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8991] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8992] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8994] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain
	[8995] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain; turn in to the Spirit of Lord Valthalak inside Upper Blackrock Spire
	[8996] = {1428, 33.0, 25.2, "Spirit of Lord Valthalak"}, -- Spirit of Lord Valthalak (entrance); turn in to Bodley
	[8997] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain; turn in to Deliana, Ironforge
	[8998] = {1428, 32.2, 25.6, "Bodley"}, -- Bodley, Blackrock Mountain; turn in to Mokvar, Orgrimmar
}

-- Hand-in quests. Parts 1, 2 and 4 start and end at Deliana (Ironforge) or Mokvar (Orgrimmar).
-- Part 3, Anthion's Parting Words, starts at Anthion Harmon and ends in the city.
-- Alliance shamans talk to a second Deliana (npc 230319) and Horde paladins to a second Mokvar (npc 230317).
-- Wowhead has no start pin for 8952, 8955, 9000, 9012, 9014 and 9021, on /forever/ or /classic/.
-- They get the giver every other class has for the same quest.
local function handInGiver(class, f, part)
	if part == 3 then
		return {1423, 26.0, 11.6, "Anthion Harmon"}
	elseif f.FACTION == "Alliance" then
		if class == "SHAMAN" then return {1455, 43.4, 51.4, "Deliana"} end
		return {1455, 43.4, 52.2, "Deliana"}
	end
	return {1454, 34.8, 38.0, "Mokvar"}
end

-------------------------------------------------------------------------
-- Build the attunements
-------------------------------------------------------------------------

for classIndex, c in ipairs(classes) do
	for _, f in ipairs(factions) do
		local before = nil
		for partIndex, part in ipairs(parts) do
			local gear = c.gear[partIndex]
			local handIn = c[f.FACTION][partIndex]
			local a = {
				ID = "6" .. classIndex .. partIndex .. f.index,
				NAME = part.name, -- WildAttune_DungeonSetForPlayer adds the class for other classes
				PART = part.name,
				EXPAC = L["World of Warcraft"],
				GROUP = L["DUNGEONSET"],
				CLASS = c.CLASS,
				FACTION = f.FACTION,
				ICON = icon(gear[part.iconPiece][2]),
				DESC = L["DungeonSet_Desc"] .. "\n\n" .. part.desc,
				GROUPSIZE = 5,
				LEVELS = "58-60",
			}
			setAttunes[#setAttunes + 1] = a
			addChain(a, part.rows(a, c.CLASS, f, gear, handIn, before))
			setQuestInfo[handIn] = {58, 1}
			setQuestGivers[handIn] = handInGiver(c.CLASS, f, partIndex)
			before = a
		end
	end
end

-- Bodley's Unfortunate Fate is one quest for both factions, with a giver in each city.
local fateGivers = {
	Alliance = {1455, 43.4, 52.2, "Deliana"},
	Horde = {1454, 34.8, 38.0, "Mokvar"},
}
local ownsFateGiver = WildAttune_Data.questGivers[8960] == nil

-- Two things depend on who is playing:
--   the other classes' parts carry their class ("Warrior: Bracers"); they are only listed
--   with "Show class quests for all classes" on;
--   the Horde see Mokvar as the giver of Bodley's Unfortunate Fate.
-- Runs when this file loads, and again from WildAttune:OnEnable in case the client could not answer yet.
function WildAttune_DungeonSetForPlayer()
	local _, playerClass = UnitClass("player")
	local classNames = LOCALIZED_CLASS_NAMES_MALE or {}
	for _, a in ipairs(setAttunes) do
		if playerClass ~= nil and a.CLASS ~= playerClass then
			a.NAME = (classNames[a.CLASS] or L["CLASS_" .. a.CLASS]) .. ": " .. a.PART
		else
			a.NAME = a.PART
		end
	end
	local giver = fateGivers[UnitFactionGroup("player") or ""]
	if giver ~= nil and ownsFateGiver then
		WildAttune_Data.questGivers[8960] = giver
	end
end

-- After Keys, before Raids.
local insertAt = #WildAttune_Data.attunes + 1
for i, a in ipairs(WildAttune_Data.attunes) do
	if a.GROUP == L["RAIDS"] then
		insertAt = i
		break
	end
end
for _, a in ipairs(setAttunes) do
	table.insert(WildAttune_Data.attunes, insertAt, a)
	insertAt = insertAt + 1
end
for _, s in ipairs(setSteps) do
	table.insert(WildAttune_Data.steps, s)
end
for id, info in pairs(setQuestInfo) do
	if WildAttune_Data.quests[id] == nil then
		WildAttune_Data.quests[id] = info
	end
end
for id, giver in pairs(setQuestGivers) do
	if WildAttune_Data.questGivers[id] == nil then
		WildAttune_Data.questGivers[id] = giver
	end
end
WildAttune_DungeonSetForPlayer()
