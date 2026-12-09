-- ==========================================================================================
-- TSM DEFINES: INDUSTRY, PRODUCTION, BUILDINGS, RESEARCH, DOCTRINES & SPECIAL PROJECTS
-- Buzzwords / Keywords: Industry, Industrie, Production, Produktion, Factories, Fabriken, Mil, Civ, Dockyards, Werften, Consumer Goods, Konsumgüter, Conversion, Umrüstung, Refit, Designer XP Cost, Module Cost, License, Lizenz, Coal, Kohle, Energy, Energie, Buildings, Gebäude, Slots, Airbase, Flugplatz, Repair, Reparatur, Infrastructure, Infrastruktur, Resources, Ressourcen, Research, Forschung, Tech, Ahead of Time, Mastery, Doctrines, Doktrinen, Special Projects, Spezialprojekte, Scientists, Wissenschaftler, Breakthrough
-- ==========================================================================================

-- ------------------------------------------------------------------------------------------
-- PRODUCTION LINES, FACTORY SPEED, CONSUMER GOODS & RESOURCES
-- Tags: Mil Factories, Dockyards, Nav Factories, Convoys, Capital Ships, Floating Harbor, Railway Gun, Factory Speed, Consumer Goods, Resource Lack, Coherency, Efficiency, Training Manpower, Capitulate Stockpile
-- ------------------------------------------------------------------------------------------
NDefines.NProduction.CAPITULATE_STOCKPILES_RATIO = 0.001
NDefines.NProduction.BASE_FACTORY_EFFICIENCY_ARCHETYPE_CHANGE_FACTOR = 30
NDefines.NProduction.MINIMUM_NUMBER_OF_FACTORIES_TAKEN_BY_CONSUMER_GOODS_VALUE = 1		-- The minimum number of factories we have to put on consumer goods, by value.
NDefines.NProduction.MINIMUM_NUMBER_OF_FACTORIES_TAKEN_BY_CONSUMER_GOODS_PERCENT = 0.1	-- The minimum number of factories we have to put on consumer goods, in percent.
NDefines.NProduction.FLOATING_HARBOR_MAX_NAV_FACTORIES_PER_LINE = 10
NDefines.NProduction.RAILWAY_GUN_MAX_MIL_FACTORIES_PER_LINE = 10
NDefines.NProduction.MIN_POSSIBLE_TRAINING_MANPOWER = 5000000
NDefines.NProduction.RAILWAY_GUN_REPAIR_SPEED = 8.0		-- Railway gun strength repair speed per factory
NDefines.NProduction.BASE_FACTORY_SPEED_MIL = 4.5
NDefines.NProduction.MILITARY_FACTORY_COHERENCY_BONUS = 0							-- Value we add to the weight of a production line already in progress, if we only have one military factory. (to reduce fluctuating AI production)
NDefines.NProduction.MAX_MIL_FACTORIES_PER_LINE = 300
NDefines.NProduction.PRODUCTION_RESOURCE_LACK_PENALTY = -0.005			-- Penalty decrease while lack of resource per factory
NDefines.NProduction.DEFAULT_MAX_NAV_FACTORIES_PER_LINE = 50
NDefines.NProduction.CONVOY_MAX_NAV_FACTORIES_PER_LINE = 150
NDefines.NProduction.CAPITAL_SHIP_MAX_NAV_FACTORIES_PER_LINE = 50

-- ------------------------------------------------------------------------------------------
-- EQUIPMENT CONVERSION, SHIP REFITTING & DESIGNER MODULE XP COSTS
-- Tags: Conversion, Umrüstung, Refit, Land Conversion, Naval Conversion, Equipment Designer, Module Add/Replace/Convert/Remove XP
-- ------------------------------------------------------------------------------------------
NDefines.NProduction.MIN_LAND_EQUIPMENT_CONVERSION_IC_COST_FACTOR = 7.2      -- 8x old 0.9; makes tank conversion uneconomical (cancelled out by +3100% Air MIO conversion speed)
NDefines.NProduction.CONVERSION_SPEED_BONUS = 0                              -- Vanilla 0 (was 3); Air MIOs carry compensating conversion speed
NDefines.NProduction.BASE_LAND_EQUIPMENT_CONVERSION_IC_COST_FACTOR = 0.8     -- 8x old 0.1; cancelled out by +3100% Air MIO conversion speed
NDefines.NProduction.MIN_LAND_EQUIPMENT_CONVERSION_RESOURCE_COST_FACTOR = 1
NDefines.NProduction.MIN_NAVAL_EQUIPMENT_CONVERSION_IC_COST_FACTOR = 0.05		-- Minimum fraction of an equipment type's base industry capacity cost to use when converting a naval equipment, such as through ship refitting.
NDefines.NProduction.MIN_NAVAL_EQUIPMENT_CONVERSION_RESOURCE_COST_FACTOR = 0.2	-- Minimum fraction of an equipment type's base strategic resource cost to use when converting a naval equipment, such as through ship refitting.
NDefines.NProduction.EQUIPMENT_MODULE_ADD_XP_COST = 0.0			-- XP cost for adding a new equipment module in an empty slot when creating an equipment variant.
NDefines.NProduction.EQUIPMENT_MODULE_REPLACE_XP_COST = 0.0		-- XP cost for replacing one equipment module with an unrelated module when creating an equipment variant.
NDefines.NProduction.EQUIPMENT_MODULE_CONVERT_XP_COST = 0.0		-- XP cost for converting one equipment module to a related module when creating an equipment variant.
NDefines.NProduction.EQUIPMENT_MODULE_REMOVE_XP_COST = 0.0		-- XP cost for removing an equipment module and leaving the slot empty when creating an equipment variant.

-- ------------------------------------------------------------------------------------------
-- COAL & ENERGY DEFINES (DISABLED / TUNED)
-- Tags: Coal, Kohle, Energy, Energie, Trade Export Energy
-- ------------------------------------------------------------------------------------------
NDefines.NProduction.ENERGY_SCALE_PER_TRADE_FACTORY_EXPORT = 0 -- Factor of how many of the factories gained from trade is affects the energy cost scaling
NDefines.NProduction.ENERGY_COST_CAP = 0						-- Maximum energy cost per factory
NDefines.NProduction.RESOURCE_TO_ENERGY_COEFFICIENT = 1		-- How much energy per coal produces
NDefines.NProduction.BASE_COUNTRY_ENERGY_PRODUCTION = 0.01 		 	-- The base energy production of a country
NDefines.NProduction.ENERGY_SCALING_COST_BY_FACTORY_COUNT = 0.0 -- Scales energy cost based on the total number of factories
NDefines.NProduction.BASE_ENERGY_COST = 0.0

-- ------------------------------------------------------------------------------------------
-- LICENSE PRODUCTION
-- Tags: License, Lizenz, License IC Cost, Tech Bonus
-- ------------------------------------------------------------------------------------------
NDefines.NProduction.MIN_LICENSE_ACTIVE_DAYS = 1                 -- License can be cancelled at any time now, down from 30 |                  -- Was 1, reduced to counter early game boosting, particularly cancerous Germany builds that force Bulgaria players to build a battleship in the black sea for "shore bombardment" via license and imported steel from Germany
NDefines.NTechnology.LICENSE_PRODUCTION_TECH_BONUS = 0	-- License production tech bonus
NDefines.NProduction.BASE_LICENSE_IC_COST = 0.4			-- Base IC cost for lended license
NDefines.NProduction.LICENSE_IC_COST_YEAR_INCREASE = 0	-- IC cost equipment for every year of equipment after 1936

-- ------------------------------------------------------------------------------------------
-- BUILDINGS, SLOTS, AIRBASES, NAVAL BASES, INFRA & AA
-- Tags: Shared Slots, Building Levels, Airbase Capacity, Flugplatz, Navalbase Repair, Infra, Infrastructure, Mud, Resource Bonus, Supply Route, Anti Air Superiority
-- ------------------------------------------------------------------------------------------
NDefines.NBuildings.MAX_SHARED_SLOTS = 99 --max building slots in a state
NDefines.NBuildings.OWNER_CHANGE_EXTRA_SHARED_SLOTS_FACTOR = 1
NDefines.NBuildings.MAX_BUILDING_LEVELS = 99
NDefines.NBuildings.BASE_FACTORY_REPAIR = 0.3 --doesnt work
NDefines.NBuildings.AIRBASE_CAPACITY_MULT = 100
NDefines.NBuildings.NAVALBASE_REPAIR_MULT = 0.075
NDefines.NBuildings.SUPPLY_ROUTE_RESOURCE_BONUS = 0  -- multiplicative resource bonus for having a railway/naval connection to the capital
NDefines.NBuildings.INFRASTRUCTURE_RESOURCE_BONUS = 0.1
NDefines.NBuildings.INFRASTRUCTURE_MUD_EFFECT = -0.8 -- multiplicative effect on mud growth for max infra
NDefines.NBuildings.INFRA_TO_SUPPLY = 0.95
NDefines.NBuildings.ANTI_AIR_SUPERIORITY_MULT = 25 --vanilla 5 there are no planes in vanilla :D

-- ------------------------------------------------------------------------------------------
-- TECHNOLOGY, RESEARCH & AHEAD-OF-TIME PENALTIES
-- Tags: Research, Forschung, Tech Cost, Ahead of Time, Subtechs, Saved Research Points, XP Research Boost
-- ------------------------------------------------------------------------------------------
NDefines.NTechnology.MAX_SUBTECHS = 4
NDefines.NTechnology.BASE_YEAR_AHEAD_PENALTY_FACTOR = 2.8
NDefines.NTechnology.BASE_TECH_COST = 85           -- Base cost for a tech. multiplied with tech cost and ahead of time penalties
NDefines.NTechnology.BASE_RESEARCH_POINTS_SAVED = 15 -- Was 30, exists to help speed 5 macro
NDefines.NTechnology.DEFAULT_XP_UNLOCK_RESEARCH_COST = 10000			-- default xp cost of a research to unlock directly
NDefines.NTechnology.DEFAULT_XP_BOOST_RESEARCH_COST = 0				-- default xp cost of a research to speed up the process
NDefines.NTechnology.DEFAULT_XP_BOOST_RESEARCH_BONUS = 0			-- default boost research bonus gained when xp is used to research an item

-- ------------------------------------------------------------------------------------------
-- DOCTRINES & MASTERY
-- Tags: Doctrines, Doktrinen, Mastery, Mastery Bank, Target Manpower
-- ------------------------------------------------------------------------------------------
NDefines.NDoctrines.MASTERY_BANK_CONVERSION_RATE = 0.5                    -- The rate at which mastery gained when a track is finished or empty is "banked"
NDefines.NDoctrines.MASTERY_BANK_MAX = 350.0                               -- The maximum amount of mastery that can be banked
NDefines.NDoctrines.BASE_MASTERY_GAIN_TARGET_MANPOWER = 20000.0           -- Beyond this amount of manpower contributing to mastery, mastery gain will start having diminishing returns (see doctrines documentation)

-- ------------------------------------------------------------------------------------------
-- SPECIAL PROJECTS & SCIENTISTS
-- Tags: Special Projects, Spezialprojekte, Scientists, Wissenschaftler, Breakthrough, Recruit Cost, Skill Levels
-- ------------------------------------------------------------------------------------------
NDefines.NProject.SCIENTIST_SKILL_LEVEL_THRESHOLDS = {			-- Threshold for scientist to level up
	100,		-- to go from level 0 to level 1
	200,		-- to go from level 1 to level 2
	400,		-- to go from level 2 to level 3
	800,		-- ...
	1200,		-- Max level = Array size
}
NDefines.NProject.RECRUIT_SCIENTIST_COST = {25, 50, 50, 50}
NDefines.NProject.BREAKTHROUGH_DAILY_SCIENTIST_SKILL_GAIN = 15
NDefines.NProject.BASIC_RESEARCH_TECHNOLOGY_BONUS_DIMINISHING_RETURN_FACTOR = 0.0

-- ------------------------------------------------------------------------------------------
-- MILITARY INDUSTRIAL ORGANIZATIONS (MIO FUND GAIN)
-- Tags: MIO, Military Industrial Organization, Funds, Size Up, Designer, Manufacturer
-- ------------------------------------------------------------------------------------------
NDefines.NIndustrialOrganisation.FUNDS_FROM_MANUFACTURER_PER_IC_PER_DAY = 0.025 -- Vanilla 0.1; tuned for TSM major factory scale (minors get MIO funds spirit)
NDefines.NIndustrialOrganisation.MAX_FUNDS_FROM_MANUFACTURER_PER_DAY = 0        -- Vanilla 100; 0 = unlimited (per-line cap is bypassable by splitting lines)


