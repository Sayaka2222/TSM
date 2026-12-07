-- ==========================================================================================
-- TSM DEFINES: ARMY, LAND COMBAT, DIVISION DESIGNER, GENERALS & RAILWAY GUNS
-- Buzzwords / Keywords: Army, Armee, Land Combat, Bodenkampf, Division Designer, Template, Regimental Support, Combat Width, Gefechtsbreite, Org, Organisation, Damage, Schaden, Soft Attack, Hard Attack, Armor, Panzerung, Piercing, Planning, Planung, Entrenchment, Eingrabung, Speed, Geschwindigkeit, River Crossing, Flussüberquerung, Retreat, Rückzug, Attrition, Verschleiß, Supply Penalty, Reliability, Zuverlässigkeit, Generals, Generäle, Field Marshal, Feldmarschall, Leaders, Traits, Army HQ, Tactics, Taktiken, Paratroopers, Fallschirmjäger, Paradrop, Nukes, Atombomben, Collateral Damage, Training, Deployment, Experience, XP, Equipment Upgrade Cost, Railway Guns, Eisenbahngeschütz, Anti-Air, Flak, Air Superiority
-- ==========================================================================================

-- ------------------------------------------------------------------------------------------
-- DIVISION DESIGNER, REGIMENTAL SUPPORT & TEMPLATES
-- Tags: Division Designer, Template Cost, Brigade Width, Height, Support Companies, Regimental Support, Free Templates
-- ------------------------------------------------------------------------------------------
NDefines.NMilitary.MAX_DIVISION_SUPPORT_HEIGHT = 5		-- Max height of support companies in division designer
NDefines.NMilitary.MAX_DIVISION_BRIGADE_WIDTH = 4		-- Max width (columns) of regiments in division designer
NDefines.NMilitary.MAX_DIVISION_BRIGADE_HEIGHT = 7		-- Max height of regiments in division designer
NDefines.NMilitary.BASE_DIVISION_BRIGADE_GROUP_COST = 0
NDefines.NMilitary.BASE_DIVISION_BRIGADE_CHANGE_COST = 0
NDefines.NMilitary.BASE_DIVISION_SUPPORT_SLOT_COST = 0
NDefines.NMilitary.MAX_REGIMENTAL_SUPPORT_WIDTH = 4
NDefines.NMilitary.MAX_REGIMENTAL_SUPPORT_HEIGHT = 1
NDefines.NMilitary.REGIMENTAL_SUPPORT_REQUIRED_BATTALIONS = { 3 }
NDefines.NMilitary.REGIMENTAL_SUPPORT_SLOT_COST_MULTIPLIER = 0.0

-- ------------------------------------------------------------------------------------------
-- CORE LAND COMBAT (DAMAGE, ARMOR, WIDTH, AIR/AA & COLLATERAL)
-- Tags: Land Combat, Damage, STR, ORG, Armor, Panzerung, Width, Engagement Width, CAS, Air Superiority, Anti-Air, Flak, Recon, Collateral Damage, Forts, Infra, Casualties
-- ------------------------------------------------------------------------------------------
NDefines.NMilitary.LAND_AIR_COMBAT_MAX_PLANES_PER_ENEMY_WIDTH = 2
NDefines.NMilitary.LAND_COMBAT_ORG_ARMOR_ON_SOFT_DICE_SIZE = 4   --vanilla 6 --> 20% bonus damage instead of 40% extra damage dice if our armor outclasses enemy
NDefines.NMilitary.CASUALTIES_WS_P_PENALTY_DIVISOR = 200							--Divisor for casualties WS penalty
NDefines.NMilitary.CASUALTIES_WS_A_PENALTY_DIVISOR = 600							--Divisor for casualties WS penalty
NDefines.NMilitary.EQUIPMENT_COMBAT_LOSS_FACTOR = 0.36
NDefines.NMilitary.LAND_COMBAT_STR_DAMAGE_MODIFIER = 0.03   -- global damage modifier... but some equipment is returned at end of battles see : EQUIPMENT_COMBAT_LOSS_FACTOR
NDefines.NMilitary.LAND_COMBAT_ORG_DAMAGE_MODIFIER = 0.027
NDefines.NMilitary.LAND_COMBAT_COLLATERAL_FACTOR = 0.003 -- vanilla is 0.005
NDefines.NMilitary.LAND_COMBAT_COLLATERAL_INFRA_FACTOR = 0.0011	-- Factor to scale collateral damage to infra with.
NDefines.NMilitary.LAND_AIR_COMBAT_STR_DAMAGE_MODIFIER = 0.025    -- air global damage modifier
NDefines.NMilitary.LAND_AIR_COMBAT_ORG_DAMAGE_MODIFIER = 0.018    -- global damage modifier
NDefines.NMilitary.ARMOR_VS_AVERAGE = 0.3
NDefines.NMilitary.RECON_SKILL_IMPACT = 7
NDefines.NMilitary.COMBAT_MINIMUM_TIME = 2
NDefines.NMilitary.HARD_ATTACK_TARGETING_FACTOR = 1.2		-- How much we care about potential hard attacks when evaluating priority combat target
NDefines.NMilitary.ENGAGEMENT_WIDTH_PER_WIDTH = 1	-- how much enemy combat width we are allowed to engage per width of our own "seems to be limited to 1 as lower limit"
NDefines.NMilitary.LAND_COMBAT_COLLATERAL_FORT_FACTOR = 0.005		-- Factor to scale collateral damage to forts with.
NDefines.NMilitary.ANTI_AIR_TARGETTING_TO_CHANCE = 0.00875 --linear NDefines.NAir.ANTI_AIR_ATTACK_TO_DAMAGE_REDUCTION_FACTOR*air_attack*thisdefine=casreduction
NDefines.NMilitary.ANTI_AIR_ATTACK_TO_AMOUNT = 0
NDefines.NMilitary.ENEMY_AIR_SUPERIORITY_IMPACT = -0.35          --Vanilla -0.35
NDefines.NMilitary.ENEMY_AIR_SUPERIORITY_DEFENSE_STEEPNESS = 50 --see plot in mod/resources
NDefines.NMilitary.ENEMY_AIR_SUPERIORITY_DEFENSE = 0.333

-- ------------------------------------------------------------------------------------------
-- MOVEMENT, SPEED, RIVER CROSSINGS, RETREAT, SUPPLY & RELIABILITY
-- Tags: Speed, Slowest Speed, Strategic Redeployment, Rail Speed, River Crossing, Fluss, Retreat, Withdrawing, Org Movement, Out of Supply, Attrition, Reliability, Fuel, Encircled Disband, Reinforce Chance
-- ------------------------------------------------------------------------------------------
NDefines.NMilitary.RETREAT_SPEED_FACTOR = 0.2
NDefines.NMilitary.WITHDRAWING_SPEED_FACTOR = 0.25
NDefines.NMilitary.HOURLY_ORG_MOVEMENT_IMPACT = -0.15
NDefines.NMilitary.ZERO_ORG_MOVEMENT_MODIFIER = -0.6
NDefines.NMilitary.ARMY_FUEL_COST_MULT = 0.11 --0.5
NDefines.NMilitary.SLOWEST_SPEED = 2 --back to 4
NDefines.NMilitary.REINFORCEMENT_REQUEST_DAYS_FREQUENCY = 10
NDefines.NMilitary.REINFORCEMENT_REQUEST_MAX_WAITING_DAYS = 20
NDefines.NMilitary.ATTRITION_EQUIPMENT_LOSS_CHANCE = 0.005
NDefines.NMilitary.ATTRITION_EQUIPMENT_PER_TYPE_LOSS_CHANCE = 1
NDefines.NMilitary.ENCIRCLED_DISBAND_MANPOWER_FACTOR = 0.0
NDefines.NMilitary.RIVER_CROSSING_PENALTY_LARGE = -0.4
NDefines.NMilitary.RIVER_CROSSING_SPEED_PENALTY_LARGE = -0.4     -- large river crossing
NDefines.NMilitary.RIVER_CROSSING_PENALTY = -0.3
NDefines.NMilitary.STRATEGIC_SPEED_INFRA_BASE = 5.0             -- Base speed of strategic redeployment when not on railways
NDefines.NMilitary.STRATEGIC_SPEED_INFRA_MAX = 10.0             -- Additional speed of strategic redeployment on max-level infrastructure
NDefines.NMilitary.STRATEGIC_SPEED_RAIL_BASE = 15.0             -- Base speed of strategic redeployment when on railways
NDefines.NMilitary.STRATEGIC_SPEED_RAIL_MAX = 25.0             -- Additional speed of strategic redeployment on max-level railways
NDefines.NMilitary.COMBAT_SUPPLY_LACK_DEFENDER_ATTACK = -0.50    -- attack combat penalty for defender if out of supply
NDefines.NMilitary.COMBAT_SUPPLY_LACK_DEFENDER_DEFEND = -0.15    -- defend combat penalty for defender if out of supply
NDefines.NMilitary.COMBAT_SUPPLY_LACK_ATTACKER_DEFEND = -0.70    -- defend combat penalty for attacker if out of supply
NDefines.NMilitary.COMBAT_SUPPLY_LACK_ATTACKER_ATTACK = -0.20    -- attack combat penalty for attacker if out of supply
NDefines.NMilitary.SUPPLY_ORG_MAX_CAP = 0.30      -- Max organization is factored by this if completely out of supply
NDefines.NMilitary.RELIABILITY_ORG_REGAIN = -0.3                -- how much reliability affects org regain
NDefines.NMilitary.RELIABILITY_ORG_MOVING = -1.0                -- how much reliability affects org loss on moving
NDefines.NMilitary.RELIABILITY_WEATHER = 3.0                     -- how much reliability is afffecting weather impact
NDefines.NMilitary.RELIABILTY_RECOVERY = 0.2                       -- factor affecting how much equipment is returned "from the dead"
NDefines.NMilitary.USE_MULTIPLICATIVE_ORG_LOSS_WHEN_MOVING = true -- whether to apply org_loss_when_moving modifiers additively or multiplicatively (hardcoded multiplicative pre-2021)
NDefines.NMilitary.ENEMY_AIR_SUPERIORITY_SPEED_IMPACT = -0.2   --Vanilla 0.3
NDefines.NMilitary.ARMY_INITIATIVE_REINFORCE_FACTOR = 0.45		-- scales initiative for reinforce chance
NDefines.NMilitary.REINFORCE_CHANCE = 0.04

-- ------------------------------------------------------------------------------------------
-- PLANNING, TACTICS, BATTLEPLANS, FRONTS & AREA DEFENSE
-- Tags: Planning, Planung, Battleplan, Front, Area Defense, Preferred Tactic, Cohesion, Naval Invasion Planning, VP Importance, Port, Airfield, Fort, Redeploy
-- ------------------------------------------------------------------------------------------
NDefines.NMilitary.PLANNING_MAX = 0.25
NDefines.NMilitary.PLAN_EXECUTE_CAREFUL_LIMIT = 100                -- When looking for an attack target, this score limit is required in the battle plan to consider province for attack
NDefines.NMilitary.PLAN_EXECUTE_BALANCED_LIMIT = 50                -- When looking for an attack target, this score limit is required in the battle plan to consider province for attack
NDefines.NMilitary.PLAN_EXECUTE_RUSH = 25                       -- When looking for an attack target, this score limit is required in the battle plan to consider province for attack
NDefines.NMilitary.COHESION_IMMOBILE_PLANNING_SPEED_MULTIPLIER = 1	-- If using the 'immobile' cohesion setting, factor ALL planning speed growth by this
NDefines.NMilitary.MIN_BALANCE_SCORE_TO_PROCEED_ATTACK = 0.2		--A combat balance score of less than this will prevent auto attacking
NDefines.NMilitary.DYNAMIC_MODIFIER_ATTACK_BIAS = 1.0			--This factors the weighting bias of dynamic attack modifiers
NDefines.NMilitary.PLAN_EXECUTE_SUPPLY_CHECK = { 1.0, 0.0, 0.0, 1.0, 0.0 } -- for each execution mode how careful should we be with supply (1.0 means full required supply available, zero is no limit).
NDefines.NMilitary.PLAN_AREA_DEFENSE_HAS_SUPPLY_NODE = 20.0		-- Used when calculating the value of defense area provinces for the battle plan system
NDefines.NMilitary.PLAN_AREA_DEFENSE_HAS_RAIL_IMPORTANCE = 1.5	-- Used when calculating the value of defense area provinces for the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_VP_PORT_FACTOR = 0.25
NDefines.NMilitary.NAVAL_INVASION_PLANNING_BONUS_MALUS = -1		-- Malus in percentage for the planning bonus gain for naval invasions
NDefines.NMilitary.NAVAL_INVASION_PLANNING_BONUS_GAIN = 0.02		-- Planning Bonus gain per day for naval invasions
NDefines.NMilitary.PREFERRED_TACTIC_COMMAND_POWER_COST = 20	   -- command point cost for changing preferred tactic
NDefines.NMilitary.PREFERRED_TACTIC_CHARACTER_SKILL_LEVEL_REQUIRED = 5 -- Which level a field marhal or general has to be before they can pick their preferred tactic
NDefines.NMilitary.PLAN_NEIGHBORING_ENEMY_PROVINCE_FACTOR = 0.7	-- When calculating the importance of provinces, it takes number of enemy provinces into account, factored by this
NDefines.NMilitary.PLAN_PROVINCE_LOW_VP_IMPORTANCE_AREA = 1     -- Used when calculating the value of defense area in the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_MEDIUM_VP_IMPORTANCE_AREA =1  -- Used when calculating the value of defense area in the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_HIGH_VP_IMPORTANCE_AREA = 1   -- Used when calculating the value of defense area in the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_CAPITAL_IMPORTANCE_AREA = 1	-- Used when calculating the balue of defense area in the battle plan system
NDefines.NMilitary.MIN_VP_NEEDED_FOR_DEFENSE_ORDER_ASSIGNMENTS = 1.0 -- If a province has more than this VP unit controller will try to assign units that prov
NDefines.NMilitary.PLAN_PROVINCE_LOW_VP_IMPORTANCE_FRONT = 1    -- Used when calculating the calue of fronts in the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_MEDIUM_VP_IMPORTANCE_FRONT = 1 -- Used when calculating the calue of fronts in the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_HIGH_VP_IMPORTANCE_FRONT = 1  -- Used when calculating the calue of fronts in the battle plan system
NDefines.NMilitary.PLAN_SHARED_FRONT_PROV_IMPORTANCE_FACTOR = 0.5	-- doesnt really change a lot-- If fornt orders share end provinces they should each have a somewhat reduced prio due to it being shared.
NDefines.NMilitary.PLAN_PORVINCE_PORT_BASE_IMPORTANCE = 1		-- Added importance for area defense province with a port
NDefines.NMilitary.PLAN_PORVINCE_PORT_LEVEL_FACTOR = 1			-- Bonus factor for port level
NDefines.NMilitary.PLAN_PORVINCE_AIRFIELD_BASE_IMPORTANCE = 1	-- Added importance for area defense province with air field
NDefines.NMilitary.PLAN_PORVINCE_AIRFIELD_POPULATED_FACTOR = 1	-- Bonus factor when an airfield has planes on it
NDefines.NMilitary.PLAN_PORVINCE_AIRFIELD_LEVEL_FACTOR = 1		-- Bonus factor for airfield level
NDefines.NMilitary.PLAN_PORVINCE_RESISTANCE_BASE_IMPORTANCE = 1 -- Used when calculating the calue of defense area provinces for the battle plan system (factored by resistance level)
NDefines.NMilitary.PLAN_AREA_DEFENSE_FORT_IMPORTANCE = 1	--you need less divs on a city tile/fort and not more --Used when calculating the calue of defense area provinces for the battle plan system works as multipliers on the rest
NDefines.NMilitary.PLAN_AREA_DEFENSE_COASTAL_FORT_IMPORTANCE = 1 -- Used when calculating the calue of defense area provinces for the battle plan system
NDefines.NMilitary.PLAN_AREA_DEFENSE_COAST_NO_FORT_IMPORTANCE = 2 -- Used when calculating the calue of defense area provinces for the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_PRIO_DISTRIBUTION_MIN = 1	--0.8	-- Lowest fraction of divisions that will be distributed based on province priority
NDefines.NMilitary.PLAN_PROVINCE_PRIO_DISTRIBUTION_MAX = 1.0		-- Highest fraction of divisions that will be distributed based on province priority
NDefines.NMilitary.PLAN_PROVINCE_PRIO_DISTRIBUTION_DPP_HIGH = 1 --4-- At what divisions per province should we use PLAN_PROVINCE_PRIO_DISTRIBUTION_MIN
NDefines.NMilitary.PLAN_PROVINCE_PRIO_DISTRIBUTION_DPP_LOW = 1	--2-- At what divisions per province should we use PLAN_PROVINCE_PRIO_DISTRIBUTION_MAX
NDefines.NMilitary.FRONT_MIN_PATH_TO_REDEPLOY = 3				--should really help--	-- If a units path is at least this long to reach its front location it will strategically redeploy.

-- ------------------------------------------------------------------------------------------
-- GENERALS, FIELD MARSHALS, LEADER XP & ARMY HQS (1.20)
-- Tags: Generals, Generäle, Field Marshal, Feldmarschall, Divisions Cap, Leader XP, Traits, Army HQ, No HQ Scaling, Cooldown
-- ------------------------------------------------------------------------------------------
NDefines.NMilitary.UNIT_LEADER_ASSIGN_TRAIT_COST = 0.1
NDefines.NMilitary.COMMANDER_LEVEL_UP_STAT_COUNT = 0
NDefines.NMilitary.FIELD_MARSHAL_XP_RATIO = 0
NDefines.NMilitary.UNIT_LEADER_INITIAL_TRAIT_SLOT={1, 1, 1, 0}
NDefines.NMilitary.LEADER_EXPERIENCE_SCALE = 0.0
NDefines.NMilitary.ARMY_LEADER_XP_GAIN_PER_UNIT_IN_COMBAT = 0
NDefines.NMilitary.CONSTANT_XP_RATIO_FOR_MULTIPLE_LEADERS_IN_SAME_COMBAT = 0
NDefines.NMilitary.BASE_LEADER_TRAIT_GAIN_XP = 0
NDefines.NMilitary.CORPS_COMMANDER_DIVISIONS_CAP = 50
NDefines.NMilitary.FIELD_MARSHAL_DIVISIONS_CAP = 50
NDefines.NMilitary.FIELD_MARSHAL_PREFERRED_TACTIC_WEIGHT_FACTOR = 0.25 -- extra weight multiplier for the field marhsal preferred tactic when doing weighted random
NDefines.NMilitary.UNIT_LEADER_USE_NONLINEAR_XP_GAIN = true      -- Whether unit leader XP gain is scaled by 1/<nr_of_traits>
NDefines.NMilitary.UNIT_LEADER_MODIFIER_COOLDOWN_ON_GROUP_CHANGE = 0
NDefines.NMilitary.PLANNING_CAP_NO_HQ_SCALING = 1.0
NDefines.NMilitary.PLANNING_SPEED_NO_HQ_SCALING = 1.0
NDefines.NMilitary.LEADER_MOD_NO_HQ_SCALING = 1.0
NDefines.NMilitary.ABILITY_NO_HQ_SCALING = 1.0

-- ------------------------------------------------------------------------------------------
-- TRAINING, DEPLOYMENT, UNIT EXPERIENCE & EQUIPMENT UPGRADE XP
-- Tags: Training, Deployment, Unit Experience, XP Levels, Field Experience, Lend Lease XP, Max Army/Air/Navy XP, Equipment Upgrade Cost
-- ------------------------------------------------------------------------------------------
NDefines.NMilitary.UNIT_EXPERIENCE_PER_TRAINING_DAY = 0.0
NDefines.NMilitary.XP_GAIN_PER_OVERRUN_UNIT = 0
NDefines.NMilitary.XP_GAIN_FOR_SHATTERING = 0
NDefines.NMilitary.BATALION_CHANGED_EXPERIENCE_DROP = 0.0
NDefines.NMilitary.BATALION_NOT_CHANGED_EXPERIENCE_DROP = 0.0
NDefines.NMilitary.LAND_EQUIPMENT_BASE_COST = 10					-- Cost in XP to upgrade a piece of equipment one level is base + ( total levels * ramp )
NDefines.NMilitary.LAND_EQUIPMENT_RAMP_COST = 4
NDefines.NMilitary.NAVAL_EQUIPMENT_BASE_COST = 5
NDefines.NMilitary.NAVAL_EQUIPMENT_RAMP_COST = 2
NDefines.NMilitary.AIR_EQUIPMENT_BASE_COST = 25
NDefines.NMilitary.AIR_EQUIPMENT_RAMP_COST = 5
NDefines.NMilitary.UNIT_EXP_LEVELS = { 0.2, 0.3, 0.4, 0.6 }
NDefines.NMilitary.LEND_LEASE_FIELD_EXPERIENCE_SCALE = 0.1
NDefines.NMilitary.FIELD_EXPERIENCE_SCALE = 0.005
NDefines.NMilitary.FIELD_EXPERIENCE_MAX_PER_DAY = 3
NDefines.NMilitary.EXPERIENCE_COMBAT_FACTOR = 0.1
NDefines.NMilitary.EXPERIENCE_LOSS_FACTOR = 0.01
NDefines.NMilitary.TRAINING_ATTRITION = 0.0
NDefines.NMilitary.MAX_NAVY_EXPERIENCE = 9999
NDefines.NMilitary.MAX_AIR_EXPERIENCE = 9999
NDefines.NMilitary.MAX_ARMY_EXPERIENCE = 9999
NDefines.NMilitary.TRAINING_MAX_DAILY_COUNTRY_EXP = 0.08		-- Maximum army XP gained per day from training
NDefines.NMilitary.DEPLOY_TRAINING_MAX_LEVEL = 2
NDefines.NDeployment.BASE_DEPLOYMENT_TRAINING = 2.5

-- ------------------------------------------------------------------------------------------
-- NUKES, PARATROOPERS & MISC MILITARY
-- Tags: Nukes, Atombomben, Paradrop, Paratroopers, Fallschirmjäger, Ship Morale Regain, History Entries
-- ------------------------------------------------------------------------------------------
NDefines.NMilitary.NUKE_MIN_DAMAGE_PERCENT =0
NDefines.NMilitary.NUKE_MAX_DAMAGE_PERCENT =0.2
NDefines.NMilitary.NUKE_DELAY_HOURS =12
NDefines.NMilitary.PARADROP_HOURS = 72
NDefines.NMilitary.PARADROP_PENALTY = -0.25
NDefines.NMilitary.PARACHUTE_COMPLETE_ORG = 0.25
NDefines.NMilitary.CASUALTY_COUNT_FOR_HISTORY_ENTRY = 15000
NDefines.NMilitary.VPS_FOR_HIGH_HISTORY_ENTRY = 800
NDefines.NMilitary.SHIP_MORALE_TO_ORG_REGAIN_BASE = 0.5 --vanilla 0.2

-- ------------------------------------------------------------------------------------------
-- RAILWAY GUNS (EISENBAHNGESCHÜTZE)
-- Tags: Railway Gun, Eisenbahngeschütz, Range, Forts, Entrenchment, Bombardment, Distribution, Capture, Annex
-- ------------------------------------------------------------------------------------------
NDefines.NRailwayGun.RAILWAY_GUN_POSSIBLE_RANGES = { 30, 15, 35 }					-- The range of railway guns in pixels
NDefines.NRailwayGun.ATTACK_TO_FORTS_MODIFIER_FACTOR = 1.333		-- Forts modifier is calculated by multiplying railway gun attack value with this and dividing by 100
NDefines.NRailwayGun.ATTACK_TO_ENTRENCHMENT_MODIFIER_FACTOR = 1.0		-- Entrenchment modifier is calculated by multiplying railway gun attack value with this and dividing by 100
NDefines.NRailwayGun.ATTACK_TO_BOMBARDMENT_MODIFIER_FACTOR = 0.2	-- Bombardment modifier is calculated by multiplying railway gun attack value with this and dividing by 100
NDefines.NRailwayGun.DAILY_MANPOWER_GAIN_RATIO = 0.05			-- Railway Guns will be able to gain this ratio of their max manpower daily
NDefines.NRailwayGun.DISBAND_MANPOWER_LOSS = 0.0			-- The ration of manpower lost on disbanding railway guns
NDefines.NRailwayGun.ENCIRCLED_DISBAND_MANPOWER_FACTOR = 0.2		-- The percentage of manpower returned when an encircled unit is disbanded
NDefines.NRailwayGun.OUT_OF_SUPPLY_SPEED = -0.8					-- Max speed reduction from supply for railway guns
NDefines.NRailwayGun.BASE_CAPTURE_CHANCE = 0.8					-- The base chance of railway guns being captured during an overrrun. Will be further modified by the equipment capture chance of the capturing unit.
NDefines.NRailwayGun.ANNEX_RATIO = 1								-- How many railway guns will be transferred on annexation
NDefines.NRailwayGun.HOURS_BETWEEN_REDISTRIBUTION = 24				-- Number of hours between redistribution of attached railway guns, tracked per army
NDefines.NRailwayGun.DISTRIBUTION_RAILWAY_GUN_PRESENCE_SCORE = -250					-- Score for Railway Guns in range from given province when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_OUR_UNITS_PRESENCE_SCORE = 1 					-- Score for our units in province when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_FRIENDLY_UNITS_PRESENCE_SCORE = 0					-- Score for friendly units in province when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_HOSTILE_UNITS_PRESENCE_SCORE = -45				-- Score for hostile units in province when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_COMBATS_PRESENCE_SCORE = -15						-- Score for combats in province when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_COMBATS_INRANGE_SCORE = 15						-- Score for combats in range when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_OUR_UNITS_INRANGE_SCORE = 15						-- Score for our units in range when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_FRIENDLY_UNITS_INRANGE_SCORE = 5					-- Score for friendly units in range when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_HOSTILE_UNITS_INRANGE_SCORE = 2					-- Score for hostile units in range when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_DISTANCE_SCORE = -0.01							-- Score for distance to province when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_PROVINCE_CONTROLLED_BY_ENEMY_SCORE = -3			-- Score for staying in province controlled by enemy
NDefines.NRailwayGun.DISTRIBUTION_PROVINCES_CONTROLLED_BY_ENEMY_INRANGE_SCORE = 15	-- Score for provinces controlled by enemy in range when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_HOLD_POSITION_SCORE = 10							-- Score for staying in the same province when distributing Railway Guns
NDefines.NRailwayGun.DISTRIBUTION_NO_RAILWAY_SCORE = -500							-- Score for provinces with no railways (need to be low, but we allow RG to enter port provinces without railways)
NDefines.NRailwayGun.DISTRIBUTION_SUPPLY_DEFICIT_SCORE = -100						-- Score for provinces without sufficient supply cap

-- ------------------------------------------------------------------------------------------
-- LEGACY / MALFORMED MILITARY PATHS (PRESERVED UNCHANGED)
-- Tags: Legacy, Old HFU, Missing NMilitary Subtable, Preserved
-- ------------------------------------------------------------------------------------------
NDefines.MAX_ESTIMATED_PLAN_UNITS_NOT_IN_PLACE_FACTOR = -0.6 	--Scaled by % of units not in place. Used to be a flat -50%
NDefines.ARMY_GENERAL_PREFERRED_TACTIC_WEIGHT_FACTOR = 0.5   -- extra weight multiplier for the army general preferred tactic when doing weighted random
NDefines.COUNTRY_PREFERRED_TACTIC_WEIGHT_FACTOR = 0.25  -- extra weight multiplier for the country preferred tactic when doing weighted random
NDefines.DAMAGE_SPLIT_ON_FIRST_TARGET = 0.9			--% of damage dealt to the first target in a combat. The rest will be split amongst subsequent targets. Modifiers can affect this up to a maximum of 0.9. That value must not be exposed as a define.
NDefines.NEW_ARMY_LEADER_LEVEL_CHANCES = {				-- chances for new army leaders to start at a given level
	0.95, -- 95% for level one
	0.05  -- 5% for level two
	-- 0% for level three to ten
}
NDefines.SOFT_ATTACK_TARGETING_FACTOR = 1.0		-- How much we care about potential soft attacks when evaluating priority combat target

