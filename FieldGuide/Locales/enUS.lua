-- FieldGuide - English (default) locale
local L = LibStub("AceLocale-3.0"):NewLocale("FieldGuide", "enUS", true)
local _, ns = ...

-- English node names are also kept apart, to spot the ones not translated in the client language
ns.NODE_EN = {}
local function Node(key, name)
    L["NODE_" .. key] = name
    ns.NODE_EN[key] = name
end

-- Profession names as shown in the skill list (used to read skill levels)
L["PROF_herb"] = "Herbalism"
L["PROF_ore"] = "Mining"
L["PROF_skin"] = "Skinning"
L["PROF_fish"] = "Fishing"

-- Tooltip lines
L["Req"] = "Req:"
L["CURRENT_herb"] = "Your current Herbalism: %d/%d"
L["CURRENT_ore"] = "Your current Mining: %d/%d"
L["CURRENT_skin"] = "Your current Skinning: %d/%d"
L["CURRENT_fish"] = "Your current Fishing: %d/%d"
L["Skill gain: %s"] = "Skill gain: %s"
L["You are missing %d points"] = "You are missing %d points"
L["Max skinnable level: %d"] = "Max skinnable level: %d"
L["Not learned"] = "Not learned"

-- Difficulty / gain
L["GAIN_red"] = "impossible"
L["GAIN_orange"] = "guaranteed"
L["GAIN_yellow"] = "likely"
L["GAIN_green"] = "rare"
L["GAIN_grey"] = "none"

-- Window
L["Field guide"] = "Field guide"
L["Search..."] = "Search..."
L["All"] = "All"
L["Herbs"] = "Herbs"
L["Ores"] = "Ores"
L["Skinning"] = "Skinning"
L["Fishing"] = "Fishing"
L["East"] = "East"
L["All continents"] = "All continents"
L["Harvestable"] = "Harvestable"
L["Harvestable_tip"] = "Only show what my skill allows"
L["No grey"] = "No grey"
L["No grey_tip"] = "Hide what no longer gives skill points"
L["My zone"] = "My zone"
L["My zone_tip"] = "Only show what can be gathered in: %s"
L["Session"] = "Session"
L["%d gathers"] = "%d gathers"
L["+%d points"] = "+%d points"
L["%d results"] = "%d results"
L["Filter: %s"] = "Filter: %s"
L["Map pin placed: %s. Open the map to see it."] = "Map pin placed: %s. Open the map to see it."
L["No results with these filters."] = "No results with these filters."
L["Required skill"] = "Required skill"
L["Your level"] = "Your level"
L["Skill points"] = "Skill points"
L["What it gives"] = "What it gives"
L["Recipes and where to get them"] = "Recipes and where to get them"
L["Time of day"] = "Time of day"
L["Recommended lure"] = "Recommended lure"
L["None needed"] = "None needed"
L["Day and night"] = "Day and night"
L["It is currently day"] = "It is currently day"
L["It is currently night"] = "It is currently night"
L["Also on creatures"] = "Also on creatures"
L["Gathering zones"] = "Gathering zones"
L["Zones for these beasts"] = "Zones for these beasts"
L["Fishing zones"] = "Fishing zones"
L["Level %s"] = "Level %s"
L["Fishing min. %d"] = "Fishing min. %d"
L["Recorded by you"] = "Recorded by you"
L["Beasts level %d-%d"] = "Beasts level %d-%d"
L["Creatures (mining)"] = "Creatures (mining)"
L["Creatures (herbalism)"] = "Creatures (herbalism)"
L["Creatures you have seen that can be gathered."] = "Creatures you have seen that can be gathered."
L["Next target"] = "Next target"
L["none"] = "none"
L["rare"] = "rare"
L["Options"] = "Options"
L["Close"] = "Close"
L["Used in alchemy"] = "Used in alchemy"

-- Recipe sources
L["SRC_ALCHEMY_TRAINER"] = "Alchemy trainers"

-- Progression / trainer reminders
L["Missing tool: %s"] = "Missing tool: %s"
L["TRAINER_75"] = "Journeyman: visit a trainer in a capital (level 10)"
L["TRAINER_150"] = "Expert: visit a trainer in a capital (level 20)"
L["TRAINER_225"] = "Artisan: visit an artisan trainer (level 35)"
L["TRAINER_300"] = "Master: visit a trainer in Hellfire Peninsula (level 50)"
L["TRAINER_FISH_150"] = "Expert: book %s, sold by Old Man Heming in Booty Bay"
L["TRAINER_BOOK_150"] = "Expert: book %s, sold by %s (%s)"
L["TRAINER_FISH_225"] = "Artisan: quest from Nat Pagle, Dustwallow Marsh (skill 225)"

-- Alerts
L["New node available"] = "New node available"
L["%s: %s %d reached"] = "%s: %s %d reached"
L["Turned grey"] = "Turned grey"
L["%s no longer gives skill points"] = "%s no longer gives skill points"
L["Missing tool"] = "Missing tool"
L["No %s in your bags"] = "No %s in your bags"
L["Next skill tier"] = "Next skill tier"

-- Minimap
L["Left-click"] = "Left-click"
L["Right-click"] = "Right-click"
L["Drag"] = "Drag"
L["open the window"] = "open the window"
L["options"] = "options"
L["move the icon"] = "move the icon"

-- Options
L["Tooltips"] = "Tooltips"
L["Show on herbs and ores"] = "Show on herbs and ores"
L["Show on creatures"] = "Show on creatures"
L["Show the required skill"] = "Show the required skill"
L["Show the skill gain"] = "Show the skill gain"
L["Alerts"] = "Alerts"
L["New harvestable node"] = "New harvestable node"
L["Node turned grey"] = "Node turned grey"
L["Trainer reminder (skill tiers)"] = "Trainer reminder (skill tiers)"
L["Play a sound"] = "Play a sound"
L["Display time (seconds)"] = "Display time (seconds)"
L["Minimap"] = "Minimap"
L["Show the icon"] = "Show the icon"
L["Lock the position"] = "Lock the position"
L["Window and session"] = "Window and session"
L["Scale"] = "Scale"
L["Opacity"] = "Opacity"
L["Show session statistics"] = "Show session statistics"
L["Reset the session"] = "Reset the session"
L["Test alerts"] = "Test alerts"
L["Session reset."] = "Session reset."
L["Usage: /fg [options | reset]"] = "Usage: /fg [options | reset]"

-- Creature type returned by UnitCreatureType for beasts
L["CREATURE_BEAST"] = "Beast"

-- Ore node names (other languages are learned automatically after the first gather)
Node("copper", "Copper Vein")
Node("tin", "Tin Vein")
Node("silver", "Silver Vein")
Node("silverOoze", "Ooze Covered Silver Vein")
Node("iron", "Iron Deposit")
Node("gold", "Gold Vein")
Node("goldOoze", "Ooze Covered Gold Vein")
Node("mithril", "Mithril Deposit")
Node("mithrilOoze", "Ooze Covered Mithril Deposit")
Node("truesilver", "Truesilver Deposit")
Node("truesilverOoze", "Ooze Covered Truesilver Deposit")
Node("darkiron", "Dark Iron Deposit")
Node("smallthorium", "Small Thorium Vein")
Node("thoriumOoze", "Ooze Covered Thorium Vein")
Node("richthorium", "Rich Thorium Vein")
Node("heavythorium", "Heavy Thorium Vein")
Node("richthoriumOoze", "Ooze Covered Rich Thorium Vein")
L["Reset all settings"] = "Reset all settings"
L["Reset all settings?"] = "Reset every FieldGuide setting to its default value?"
L["Settings reset."] = "Settings reset."
L["Default window size and position"] = "Default window size and position"
L["Reset"] = "Reset"
L["Recipe: %s"] = "Recipe: %s"
L["Rare drop"] = "Rare drop"
L["Found in the world"] = "Cart (pick up)"
L["Special leathers and scales"] = "Special leathers and scales"
L["Dungeons and raids"] = "Dungeons and raids"
L["SKIN_BONUS_HINT"] = "Above 300 you need Skinning bonuses: glove enchant Skinning (+5) or Advanced Skinning (+10, new), Keen Skinning Knife (+3, Horde quest), plus a few items (+2 to +4). Pip's Skinner and the Zulian Slicer are not in Forever. \"Your level\" shows your bonus in green."
L["BOSS_CORE_HOUNDS"] = "Core Hounds"
L["BOSS_BEAST"] = "The Beast"
L["FISH_BONUS_HINT"] = "Above 300, requirements include pole and lure bonuses: 330 = skill 300 + at least 30 bonus (lure, pole). \"Your level\" shows your current bonus in green."
L["Click to place a map pin."] = "Click to place a map pin."
L["Nat Pagle quest"] = "Nat Pagle quest"
L["Raid loot"] = "Raid loot"
L["Sold by vendors"] = "Sold by vendors"
L["Where to buy"] = "Where to buy"
L["Sells %s"] = "Sells %s"
L["%d spawn points"] = "%d spawn points"
L["%d places skinned"] = "%d places skinned"
L["SPAWN_NONE_SKIN"] = "No point yet: every place where you skin a beast is recorded and will show here and on the world map."
L["SPAWN_NONE"] = "No reported fishing spot for this fish yet: the places where you catch it are recorded and will show here."
L["Instance entrance: %s"] = "Instance entrance: %s"
L["SPAWN_SRC_entrance"] = "Instance entrance"
L["no known point"] = "no known point"
L["SPAWN_CLICK_ZONE"] = "Click a zone to show its points on the world map."
L["SPAWN_SHOWN_ZONE"] = "%d points shown on the world map: %s (open it with M)."
L["SPAWN_STATUS_ZONE"] = "%s: %d points added to the world map (%s)."
L["Click to show these points on the world map."] = "Click to show these points on the world map."
L["Click to hide these points from the world map."] = "Click to hide these points from the world map."
L["%d fishing spots"] = "%d fishing spots"
L["SPAWN_SRC_catch"] = "Catch reported on Wowhead (via GatherLite)"
L["Hide from the map"] = "Hide from the map"
L["Show on the map"] = "Show on the map"
L["Spawn points hidden from the world map."] = "Spawn points hidden from the world map."
L["Middle-click or Shift-click"] = "Middle-click or Shift-click"
L["Click"] = "Click"
L["Hide the spawn points"] = "Hide the spawn points"
L["Show the spawn points"] = "Show the spawn points"
L["Click to open its sheet and show its spawn points on the map."] = "Click to open its sheet and show its spawn points on the map."
L["none shown"] = "none shown"
L["hide the spawn points"] = "hide the spawn points"
L["show the spawn points again"] = "show the spawn points again"
L["SPAWN_SRC_own"] = "Gathered by you"
L["SPAWN_SRC_bundled"] = "FieldGuide database (from GatherLite)"
L["SPAWN_SRC_gatherlite"] = "Recorded by GatherLite"
L["SPAWN_SRC_gathermate"] = "Recorded by GatherMate2"
L["Spawn points on the world map"] = "Spawn points on the world map"
L["Show the spawn points of the selected herb or ore"] = "Show the spawn points of the selected herb or ore"
L["Use the bundled database"] = "Use the bundled database"
L["Use the nodes I gathered"] = "Use the nodes I gathered"
L["Vendor"] = "Vendor"
L["Creatures"] = "Creatures"
L["Creatures and dungeons"] = "Creatures and dungeons"
L["ZONE_RIVERGLADES"] = "Riverglades"
L["BOSS_HYJAL_BEASTS"] = "Mount Hyjal beasts (level 55-60)"
L["BOSS_SCALE_MOBS"] = "Murlocs, nagas, crustaceans and crawlers (level 19-44)"
L["BOSS_MUTANUS"] = "Mutanus the Devourer"
L["BOSS_COOKIE"] = "Cookie"
L["Fishing spot"] = "Fishing spot"
L["Only caught while the quest is active. Click to place a map pin."] = "Only caught while the quest is active. Click to place a map pin."
L["Quest: level %d and Fishing %d. Unlocks Artisan Fishing."] = "Quest: level %d and Fishing %d. Unlocks Artisan Fishing."
L["Quest status"] = "Quest status"
L["Completed"] = "Completed"
L["In progress"] = "In progress"
L["Not taken"] = "Not taken"
L["Caught"] = "Caught"
L["Nat Pagle quest fish in this zone"] = "Nat Pagle quest fish in this zone"
L["Nat Pagle quest fish"] = "Nat Pagle quest fish"
L["%s: fish at %s"] = "%s: fish at %s"
L["Mostly at night"] = "Mostly at night"
L["Not between 00:00 and 06:00"] = "Not between 00:00 and 06:00"
L["Spring to autumn (seasonal)"] = "Spring to autumn (seasonal)"
L["Autumn to spring (seasonal)"] = "Autumn to spring (seasonal)"
L["Reagents needed"] = "Reagents needed"
L["Label the reagents in recipe tooltips"] = "Label the reagents in recipe tooltips"
L["All factions"] = "All factions"
L["No vendor for this faction."] = "No vendor for this faction."
Node("incendicite", "Incendicite Mineral Vein")
Node("bloodstone", "Lesser Bloodstone Deposit")
Node("indurium", "Indurium Mineral Vein")
Node("hakkarithorium", "Hakkari Thorium Vein")
Node("amber", "Chunk of Amber")
Node("largeamber", "Large Chunk of Amber")
Node("coldiron", "Cold Iron Deposit")
Node("foolsgold", "Fool's Gold Vein")
Node("starsilver", "Starsilver Vein")
Node("moonstoneformation", "Greater Moonstone Formation")
Node("smallobsidian", "Small Obsidian Chunk")
Node("largeobsidian", "Large Obsidian Chunk")

-- Crafting professions, window themes
L["PROF_cook"] = "Cooking" -- replaced by the client's own name at load
L["PROF_alch"] = "Alchemy" -- replaced by the client's own name at load
L["PROF_bs"] = "Blacksmithing" -- replaced by the client's own name at load
L["PROF_tail"] = "Tailoring" -- replaced by the client's own name at load
L["PROF_ench"] = "Enchanting" -- replaced by the client's own name at load
L["PROF_eng"] = "Engineering" -- replaced by the client's own name at load
L["PROF_lw"] = "Leatherworking" -- replaced by the client's own name at load
L["PROF_fa"] = "First Aid" -- replaced by the client's own name at load
L["Continent"] = "Continent"
L["Show"] = "Show"
L["Vendor faction"] = "Vendor faction"
L["Gathering"] = "Gathering"
L["Crafting"] = "Crafting"
L["Click to open its sheet."] = "Click to open its sheet."
L["Next recipe"] = "Next recipe"
L["%d of %d recorded recipes known"] = "%d of %d recorded recipes known"
L["At vendors"] = "At vendors"
L["Loot and world objects"] = "Loot and world objects"
L["No recipe known yet for this profession. Open the vendors who sell recipes: FieldGuide records them."] = "No recipe known yet for this profession. Open the vendors who sell recipes: FieldGuide records them."
L["Open in %s"] = "Open in %s"
L["View in %s"] = "View in %s"
L["Click: open in FieldGuide"] = "Click: open in FieldGuide"
L["Specialization"] = "Specialization"
L["choose one (final)"] = "choose one (final)"
L["%s: quest \"%s\", %s, %s (level %d)"] = "%s: quest \"%s\", %s, %s (level %d)"
L["Required object"] = "Required object"
L["%d known places"] = "%d known places"
L["No known place yet."] = "No known place yet."
L["Object you can place yourself"] = "Object you can place yourself"
L["Used by your professions"] = "Used by your professions"
L["Known"] = "Known"
L["Not known"] = "Not known"
L["Recipe"] = "Recipe"
L["Where to get it"] = "Where to get it"
L["Limited stock"] = "Limited stock"
L["Seen on %s"] = "Seen on %s"
L["%d vendors of the other faction (Vendor faction filter)."] = "%d vendors of the other faction (Vendor faction filter)."
L["Ingredients to gather"] = "Ingredients to gather"
L["Window theme"] = "Window theme"
L["Sidebar"] = "Sidebar"
L["Two sidebars"] = "Two sidebars"
L["Classic"] = "Classic"
L["%d recipes noted at %s."] = "%d recipes noted at %s."
L["Quest rewards"] = "Quest rewards"
L["Drop"] = "Drop"
L["Chest"] = "Chest"
L["Quest"] = "Quest"
L["Pickpocketing"] = "Pickpocketing"
L["Crafted by an engineer"] = "Crafted by an engineer"
L["Gift to returning engineers"] = "Gift to returning engineers"
L["Sold by a vendor not visited yet: FieldGuide records it when you open their window."] = "Sold by a vendor not visited yet: FieldGuide records it when you open their window."
L["Sources"] = "Sources"
L["Reagents"] = "Reagents"
L["Vendor not visited yet"] = "Vendor not visited yet"
L["RECIPE_LEARN_HINT"] = "Every recipe comes from the built-in catalogue. Vendors (name, zone, position, price, stock) are recorded when you open their window; the recipes you know are read from your profession windows."
L["Source not known yet"] = "Source not known yet"
L["ARTISAN_TRAINER"] = "Artisan: %s, %s (level 35)"
L["ARTISAN_QUEST"] = "Artisan: quest from %s, %s (level 35)"
L["ARTISAN_INSIDE"] = "Artisan: %s, inside Uldaman, %s back entrance (level 35)"
L["Chest or object"] = "Chest or object"
L["not known yet"] = "not known yet"
L["Given by %s"] = "Given by %s"
L["Drops %s"] = "Drops %s"
L["Quest not recorded yet: FieldGuide records it when a quest offers this recipe."] = "Quest not recorded yet: FieldGuide records it when a quest offers this recipe."
L["Drop not recorded yet: FieldGuide records the monster or chest when you loot this recipe."] = "Drop not recorded yet: FieldGuide records the monster or chest when you loot this recipe."
L["Next rank"] = "Next rank"
L["At your profession trainer"] = "At your profession trainer"
L["Open your profession window once so trainer recipes are taken into account."] = "Open your profession window once so trainer recipes are taken into account."
L["World drop"] = "World drop"
L["%d monsters, level %d to %d"] = "%d monsters, level %d to %d"
L["Orange at %d"] = "Orange at %d"
L["Chance of a point"] = "Chance of a point"

-- Option tooltips
L["OPT_tooltip_nodes"] = "Adds FieldGuide information (required skill, skill-up) to the tooltip of herbs, ore veins and other gathering nodes."
L["OPT_tooltip_mobs"] = "Adds skinning information (required skill, skill-up) to the tooltip of creatures that can be skinned."
L["OPT_tooltip_req"] = "Shows in the tooltip the skill level needed to gather the node or skin the creature."
L["OPT_tooltip_gain"] = "Shows in the tooltip whether gathering still gives skill points (orange, yellow, green or grey). Only shown for professions you know."
L["OPT_tooltip_reagents"] = "In recipe tooltips, puts a \"Reagents needed\" label in front of the reagent list so it is easier to spot."
L["OPT_alerts_newNode"] = "Pops up an alert when your skill becomes high enough to gather a new herb, ore or creature."
L["OPT_alerts_grey"] = "Pops up an alert when a herb, ore or creature turns grey and no longer gives skill points."
L["OPT_alerts_tool"] = "Warns you when the tool of a learned profession (pick, skinning knife, fishing pole) is not in your bags."
L["OPT_alerts_trainer"] = "Reminds you to visit the trainer when you reach the maximum of your current skill tier."
L["OPT_alerts_questFish"] = "While the Nat Pagle quest is active, warns you when you enter the zone of a quest fish you do not have yet."
L["OPT_alerts_sound"] = "Plays a sound together with each alert."
L["OPT_alerts_duration"] = "How long an alert stays on screen before fading out."
L["OPT_alerts_test"] = "Shows sample alerts so you can check their position and appearance."
L["OPT_minimap_show"] = "Shows the FieldGuide button around the minimap. Left-click opens the window, right-click the options."
L["OPT_minimap_lock"] = "Prevents the minimap button from being moved by dragging it."
L["OPT_window_layout"] = "Look of the FieldGuide window: sidebar, two sidebars (filters on the right) or classic (everything in the top bar). Applied immediately."
L["OPT_window_scale"] = "Size of the FieldGuide window."
L["OPT_window_alpha"] = "Opacity of the FieldGuide window background."
L["OPT_window_session"] = "Shows the statistics of the current session (number of gathers, skill points gained) in the window."
L["OPT_window_reset"] = "Sets the session statistics back to zero."
L["OPT_window_default"] = "Puts the FieldGuide window back to its default size and position in the middle of the screen."
L["OPT_spawns_enabled"] = "Shows on the world map where the herb or ore selected in the window can be found."
L["OPT_spawns_bundled"] = "Uses the spawn points shipped with FieldGuide. They include the whole WoW Forever node database of GatherLite: no other addon is needed."
L["OPT_spawns_recorded"] = "Also uses the nodes you gathered yourself, recorded automatically by FieldGuide. If GatherLite or GatherMate2 is installed, the nodes you recorded with it are imported automatically at login."
L["OPT_reset_all"] = "Puts every FieldGuide setting back to its default value, as well as the window size and position."
L["%d nodes imported from GatherLite / GatherMate2. You can now remove these addons."] = "%d nodes imported from GatherLite / GatherMate2. You can now remove these addons."
L["Nearest vendor"] = true
L["Smelting (%s)"] = true
L["Sold by %d vendors"] = true
L["Profession trainer"] = "Profession trainer"
L["Teaches %s"] = "Teaches %s"
L["%d trainers of the other faction."] = "%d trainers of the other faction."
