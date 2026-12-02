-- ==========================================================================================
-- TSM DEFINES: AI & AI THEATRES (FRONTS, LEADERS, DESIGNER, DEFENSE & SUPPLY)
-- Buzzwords / Keywords: AI, KI, Artificial Intelligence, Theatres, Fronts, Fronten, Leader Assignment, Generäle KI, Area Defense, Küstenschutz, Naval Invasions AI, Tank/Ship/Air Designer AI, Variants, XP Spending AI, Wanted Divisions, Supply Bottlenecks, Railway Guns AI, Army HQ AI (1.20), Garrison Template, Diplomacy AI
-- ==========================================================================================

-- ------------------------------------------------------------------------------------------
-- GENERAL AI, DIPLOMACY, HQS (1.20) & UPDATES
-- Tags: AI HQ, Max Deployed Army HQs, Diplomacy, Attache, Expeditionary, Give State Control, Chain Calls, Repair Prio, Update Frequency, Preferred Tactic
-- ------------------------------------------------------------------------------------------
NDefines.NAI.GIVE_STATE_CONTROL_MIN_CONTROLLED = 0       -- WAS 1
NDefines.NAI.GIVE_STATE_CONTROL_MIN_CONTROL_DIFF = 0     -- WAS 2
NDefines.NAI.DIPLOMACY_SEND_EXPEDITIONARY_BASE = 0
NDefines.NAI.DIPLOMACY_REJECTED_WAIT_MONTHS_BASE = 24                --up from 4 | should cut down on AI spam
NDefines.NAI.DIPLOMACY_ACCEPT_ATTACHE_OPINION_PENALTY = 0
NDefines.NAI.PLAN_FRONTUNIT_DISTANCE_FACTOR	= 30 --- closer units move first but domino is not possible
NDefines.NAI.CONSTRUCTION_PRIO_FACTOR_REPAIRING = 10
NDefines.NAI.AI_UPDATE_ROLES_FREQUENCY_HOURS = 48               -- Update the roles for a country AI this often (affects performance)
NDefines.NAI.AI_CHAIN_CALLS_ALLIES = true				-- with this enabled the AI will automatically call AI allies when called into a war (which in turn generates a single popup, this circumvents some potential modfiable scripts with the call ally diplo action, which might be a cause to disable it in some mods
NDefines.NAI.AI_PREFERRED_TACTIC_WEEKLY_CHANGE_CHANCE = 0.05 	-- Chance for AI to select a new preferred tactic if they don't have one selected
NDefines.NAI.MAX_DEPLOYED_ARMY_HQS = 0
NDefines.NAI.ARMY_LEADER_MIN_DIVISIONS_FOR_HQ = 9999

-- ------------------------------------------------------------------------------------------
-- AI THEATRES & THEATRE DISTRIBUTION
-- Tags: AITheatre, Home Theatre, Border Size, Merge, Breakdown, Supply Crisis, Front Demand
-- ------------------------------------------------------------------------------------------
NDefines.NAITheatre.AI_THEATRE_GENERATION_HOME_THEATRE_DEPTH_RESTRICTION = 2			-- The home theatre is generated based off a initial depth restriction
NDefines.NAITheatre.AI_THEATRE_GENERATION_BORDER_SIZE_RESTRICTION = 7				-- Theatres are generated based off borders, Higher value means larger theatres
NDefines.NAITheatre.AI_THEATRE_GENERATION_DEPTH_TO_START_CONSIDERING_BORDERSTATES = 2	-- Distance from capital in terms of states
NDefines.NAITheatre.AI_THEATRE_GENERATION_MINIMUM_STATE_COUNT = 3					-- Small Theatres - Minimum state count for a theatre
NDefines.NAITheatre.AI_THEATRE_GENERATION_MAX_DISTANCE_TO_MERGE = 200					-- Small Theatres - Dont merge with too far away theatres, higher value means less merging will occur
NDefines.NAITheatre.AI_THEATRE_GENERATION_MAX_DISTANCE_TO_FILL = 350					-- Final generation step - Max distance to fill states, higher values means less theatres
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_SAME_THEATRE_SCORE_MODIFIER = 0.25			-- Value that affects the score of units when distributing to fronts within the same theatre, its a percentage multiplier, the higher it is the higher the chance of units staying in close proximity
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_MAX_SCORE = 250000						-- Max Score that a unit can have when being distributed to ai fronts, higher value means more granularity in score changes, lower values means less variation in where units can go
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_PERCENTAGE_OF_MINIMUM_UNITS_TO_KEEP = 1.0	-- How much should a frontline adheer to its minimum unit demand, when removing/reassigning units
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_MAX_PERCENT_UNMET_DEMAND_PER_FRONT = 0.5   -- Percentage of how much fronts should request from other lower priority fronts, 0 means once a front gets hold of a unit it stays there forever until its demand is reduced, controlls shuffling of units.
NDefines.NAITheatre.AI_THEATRE_STATE_UPDATE_MAX_STATE_COUNT_TO_EXPAND = 25			-- Max theatre size
NDefines.NAITheatre.AI_THEATRE_BREAKDOWN_MIN_STATE_COUNT = 3							-- Theatres below this size will break and merge with others
NDefines.NAITheatre.AI_THEATRE_BREAKDOWN_MAX_DISTANCE_TO_MERGE = 200					-- Dont merge with too far away theatres, higher value means less merging will occur
NDefines.NAITheatre.AI_THEATRE_PERCENTAGE_OF_UNITS_TO_KEEP_IN_NEIGHBOR_DEFENSIVE_ORDERS = 0.05 -- Percentage of units to keep in neighbor defensive orders from war fronts
NDefines.NAITheatre.AI_THEATRE_SEARCH_SUPPLY_NODE_MAX_DEPTH = 5					-- Max depth of breadth-first search while looking for supply nodes when out of supply
NDefines.NAITheatre.AI_THEATRE_SUPPLY_CRISIS_LIMIT = 0.1                               -- If a unit is standing in an area with this supply ratio it will try to escape
NDefines.NAITheatre.AI_THEATRE_AI_FRONT_MIN_DESIRED_RATIO = 0.18						-- Fronts are sorted based on priority, we nudge unit demand based on this sorting, the higher the value the more units the most important front gets

-- ------------------------------------------------------------------------------------------
-- FRONT ASSIGNMENT, TERRAIN SCORING & NAVAL INVASIONS
-- Tags: Tanks Front, Mountaineers, Jungle, Mountains, Soft/Hard Attack, Breakthrough, Defense, Terrain Scoring, Reassign, Encirclement, Naval Invasion AI, Floating Harbors AI, Anti Logistics, Strat Bomb Supply Hub
-- ------------------------------------------------------------------------------------------
NDefines.NAI.ASSIGN_TANKS_TO_NON_WAR_FRONT = 0.4                       -- Scoring factor for assigning tank divisions to non-war fronts
NDefines.NAI.ASSIGN_TANKS_TO_WAR_FRONT = 4.0                          -- Scoring factor for assigning tank divisions to active war fronts
NDefines.NAI.ASSIGN_INVASION_AMPHIBIOUS_ATTACK_FACTOR = 50.0            -- Importance of unit's amphibious attack adjuster when assigning to an invasion order
NDefines.NAI.HOURS_BETWEEN_ENCIRCLEMENT_DISCOVERY = 72	-- Per army, interval in hours between refresh of which provinces it considers make up potential encirclement points
NDefines.NAI.MIN_INVASION_AREA_SIZE_FOR_FLOATING_HARBORS = 15   -- AI will consider using floating harbors for naval invasion if invasion area is larger than this many provinces
NDefines.NAI.MAX_DISTANCE_NAVAL_INVASION = 200.0				-- AI is extremely unwilling to plan naval invasions above this naval distance limit.
NDefines.NAI.LAND_DEFENSE_SUPPLY_HUB_IMPORTANCE = 4             -- Strategic importance of supply hubs
NDefines.NAI.LAND_COMBAT_ANTI_LOGISTICS_PER_ENEMY_ARMY = 5     -- Amount of CAS planes requested per enemy army for anti-logistics
NDefines.NAI.STR_BOMB_SUPPLY_HUB_IMPORTANCE = 4                 -- Strategic importance of enemy supply hubs
NDefines.NAI.STR_BOMB_PLANES_PER_SUPPLY_HUB = 20                -- Amount of planes requested per enemy supply node
NDefines.NAI.ASSIGN_FRONT_ARMY_SOFT_ATTACK_FACTOR = 0.1                 -- Importance of unit's ARMY_SOFT_ATTACK stat when assigning to a front
NDefines.NAI.ASSIGN_FRONT_ARMY_HARD_ATTACK_FACTOR = 0.1                -- Importance of unit's ARMY_HARD_ATTACK stat when assigning to a front
NDefines.NAI.ASSIGN_FRONT_ARMY_BREAKTHROUGH_FACTOR = 0.2               -- Importance of unit's ARMY_BREAKTHROUGH stat when assigning to a front
NDefines.NAI.ASSIGN_DEFENSE_ARMY_DEFENSE_FACTOR = 3.0                   -- Importance of unit's ARMY_DEFENSE stat when assigning to an area defense order
NDefines.NAI.ASSIGN_DEFENSE_ARMY_ENTRENCHMENT_FACTOR = 2.0              -- Importance of unit's ARMY_ENTRENCHMENT stat when assigning to an area defense order
NDefines.NAI.ASSIGN_DEFENSE_TEMPLATE_CLASS_SCORE = 3.0                  -- Importance of unit's AI template class (AREA_DEFENSE, CAVALRY) when assigning to an area defense order
NDefines.NAI.REVISITED_PROV_BOOST_FACTOR = 4                            -- When the AI picks units for a front, it prioritises units already nearby.
NDefines.NAI.UNIT_ASSIGNMENT_STATS_IMPORTANCE = 3.0                     -- Stats score for units are multiplied by this when the AI is deciding which front they should be assigned to
NDefines.NAI.ASSIGN_FRONT_TERRAIN_ATTACK_FACTOR = 3.0                   -- Importance of unit's terrain adjusted attack stat when assigning to a front
NDefines.NAI.ASSIGN_FRONT_TERRAIN_DEFENSE_FACTOR = 1.0                  -- Importance of unit's terrain adjusted defense stat when assigning to a front
NDefines.NAI.ASSIGN_FRONT_TERRAIN_MOVEMENT_FACTOR = 2.0                 -- Importance of unit's terrain adjusted movement stat when assigning to a front
NDefines.NAI.ASSIGN_DEFENSE_TERRAIN_ATTACK_FACTOR = 0.5                 -- Importance of unit's terrain adjusted attack stat when assigning to an area defense order
NDefines.NAI.ASSIGN_DEFENSE_TERRAIN_DEFENSE_FACTOR = 4.0               -- Importance of unit's terrain adjusted defense stat when assigning to an area defense order
NDefines.NAI.ASSIGN_DEFENSE_TERRAIN_MOVEMENT_FACTOR = 0.5               -- Importance of unit's terrain adjusted movement stat when assigning to an area defense order
NDefines.NAI.ASSIGN_MOUNTAINEERS_TO_MOUNTAINS = 10.0                    -- factor for assigning mountaineer divisions to fronts with mountains (proportional to how much of that terrain type)
NDefines.NAI.ASSIGN_TANKS_TO_MOUNTAINS = -4.0                          -- factor for assigning tank divisions to fronts with mountains (proportional to how much of that terrain type)
NDefines.NAI.ASSIGN_TANKS_TO_JUNGLE = -6.0                              -- factor for assigning tank divisions to fronts with jungle (proportional to how much of that terrain type)
NDefines.NAI.REASSIGN_TO_ANOTHER_FRONT_FACTOR = 0.5                    -- Factor for reassigning to another front. 0.0 < X < 1.0 means reluctant, X > 1.0 means want to.
NDefines.NAI.REASSIGN_TO_ANOTHER_FRONT_IF_IN_COMBAT_FACTOR = 0.2       -- Factor for reassigning to another front if in combat. 0.0 < X < 1.0 means reluctant, X > 1.0 means want to.
NDefines.NAI.FRONT_EVAL_UNIT_AIR_SUP_IMPACT = 0.5						-- scale how good the AI thinks air superiority is for units
NDefines.NAI.FRONT_EVAL_PERCENT_TO_ASSIST_ALLY_FRONT = 0.5 				-- percentage of how many units the AI thinks it should have compared to an ally before considering sending units
NDefines.NAI.MIN_INVASION_ORG_FACTOR_TO_EXECUTE = 0.75				-- ai will only activate invasions if average org factor is above this)
NDefines.NAI.MIN_UNIT_RATIO_FOR_INVASIONS = 0.1                         -- don't allocate more divisions than this for naval invasions

-- ------------------------------------------------------------------------------------------
-- AI AREA DEFENSE SETTINGS & WEIGHTS
-- Tags: Area Defense, Ports, Coastlines, Capital Defense, Home Area, VP Weight, Coast Weight, Base Weight
-- ------------------------------------------------------------------------------------------
NDefines.NAI.AREA_DEFENSE_IMPORTANCE_FACTOR = 1.0               -- used to balance defensive area importance vs other fronts
NDefines.NAI.AREA_DEFENSE_SETTING_VP = false
NDefines.NAI.AREA_DEFENSE_SETTING_PORTS = true
NDefines.NAI.AREA_DEFENSE_SETTING_AIRBASES = false
NDefines.NAI.AREA_DEFENSE_SETTING_FORTS = false
NDefines.NAI.AREA_DEFENSE_SETTING_COASTLINES = true
NDefines.NAI.AREA_DEFENSE_SETTING_RAILWAYS = false
NDefines.NAI.AREA_DEFENSE_MINCAP_MAX_CAPITAL_DEFENSE = 100              -- MaxUnits for capital defense is at least this. (basically use capital defense as a buffer if we have "too many units")
NDefines.NAI.AREA_DEFENSE_MINCAP_DESIRED_CAPITAL_DEFENSE = 5            -- DesiredUnits for capital defense is at least this.
NDefines.NAI.AREA_DEFENSE_MINCAP_MAX_HOME_AREA = 10                    -- MaxUnits for home area is at least this.
NDefines.NAI.AREA_DEFENSE_MINCAP_DESIRED_HOME_AREA = 3                  -- DesiredUnits for home area is at least this.
NDefines.NAI.AREA_DEFENSE_CAPITAL_PEACE_VP_WEIGHT = { 1.0, 1.0, 1.0 }
NDefines.NAI.AREA_DEFENSE_CAPITAL_VP_WEIGHT = { 0.0, 1.0, 2.0 }
NDefines.NAI.AREA_DEFENSE_HOME_VP_WEIGHT = { 0.0, 0.5, 1.0 }
NDefines.NAI.AREA_DEFENSE_OTHER_VP_WEIGHT = { 0.0, 0.0, 1.0 }
NDefines.NAI.AREA_DEFENSE_CAPITAL_PEACE_COAST_WEIGHT = { 0.0, 0.0, 0.0 }
NDefines.NAI.AREA_DEFENSE_CAPITAL_COAST_WEIGHT = { 0.0, 0.2, 0.7 }
NDefines.NAI.AREA_DEFENSE_HOME_COAST_WEIGHT = { 0.0, 0.1, 0.5 }
NDefines.NAI.AREA_DEFENSE_OTHER_COAST_WEIGHT = { 0.0, 0.0, 0.0 }
NDefines.NAI.AREA_DEFENSE_CAPITAL_PEACE_BASE_WEIGHT = { 0.0, 0.0, 0.0 }
NDefines.NAI.AREA_DEFENSE_CAPITAL_BASE_WEIGHT = { 0.5, 1.0, 1.5 }
NDefines.NAI.AREA_DEFENSE_HOME_BASE_WEIGHT = { 0.5, 1.0, 1.0 }
NDefines.NAI.AREA_DEFENSE_OTHER_BASE_WEIGHT = { 0.5, 0.5, 1.0 }

-- ------------------------------------------------------------------------------------------
-- AI ARMY LEADER ASSIGNMENT SCORING
-- Tags: Leader Assign, Field Marshal, General Skill, Defense, Invasion, Armor, Traits, Exiled, Overcapacity
-- ------------------------------------------------------------------------------------------
NDefines.NAI.NEW_LEADER_EXTRA_CP_FACTOR = 2.0					-- Country must have at least this many times extra command power to get new admirals or army leaders
NDefines.NAI.COMMAND_POWER_BEFORE_SPEND_ON_TRAITS = 30.0				--
NDefines.NAI.ARMY_LEADER_ASSIGN_FIELD_MARSHAL_TO_ARMY = -500            -- Score for assigning a field marshal to a normal army (want to use them for army groups)
NDefines.NAI.ARMY_LEADER_ASSIGN_KEEP_LEADER = 500                       -- Score for keeping the leader if already assigned
NDefines.NAI.ARMY_LEADER_ASSIGN_EMPTYNESS_MALUS = 0.2                   -- Factor for avoiding assigning leaders that can lead large armies to small armies (a value of 0.2 reduces the score by max 20 %)
NDefines.NAI.ARMY_LEADER_ASSIGN_OVERCAPACITY = -200                    -- Score for assigning leader to a too large army
NDefines.NAI.ARMY_LEADER_ASSIGN_OVERALL_SKILL_FACTOR = 50              -- This times general's overall skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_OVERALL_SKILL_FACTOR = 10       -- If defensive army, this times general's overall skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_ATTACK_SKILL_FACTOR = 3         -- If defensive army, this times general's attack skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_DEFENSE_SKILL_FACTOR = 20       -- If defensive army, this times general's defense skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_LOGISTICS_SKILL_FACTOR = 3      -- If defensive army, this times general's logistics skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_PLANNING_SKILL_FACTOR = 3      -- If defensive army, this times general's planning skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_INVASION_ATTACK_SKILL_FACTOR = 10       -- If invasion army, this times general's attack skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_INVASION_DEFENSE_SKILL_FACTOR = 10      -- If invasion army, this times general's defense skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_INVASION_LOGISTICS_SKILL_FACTOR = 20    -- If invasion army, this times general's logistics skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_INVASION_PLANNING_SKILL_FACTOR = 20     -- If invasion army, this times general's planning skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_ATTACK_SKILL_FACTOR = 20                -- This times general's attack skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_SKILL_FACTOR = 10               -- This times general's defense skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_LOGISTICS_SKILL_FACTOR = 7              -- This times general's logistics skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_PLANNING_SKILL_FACTOR = 7               -- This times general's planning skill is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_NR_TRAITS = 5                          -- This times general's nr of active traits is added to score
NDefines.NAI.ARMY_LEADER_ASSIGN_EXILED_LEADS_EXILED_TROOPS = 10         -- If exiled leader, increase chance of leading army with exiled troops
NDefines.NAI.ARMY_LEADER_ASSIGN_EXILED_LEADS_OWN_EXILED_TROOPS = 100    -- If exiled leader, increase chance of leading army with exiled troops from same country as the leader
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_MAX_DIG_IN_FACTOR = 1.0         -- If defensive army, importance of general's MAX_DIG_IN_FACTOR modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_ARMY_ARMOR_DEFENCE_FACTOR = 1.0 -- If defensive army, importance of general's ARMY_ARMOR_DEFENCE_FACTOR modifier (proportional to armor ratio in the army)
NDefines.NAI.ARMY_LEADER_ASSIGN_PLANNING_SPEED = 0.1                    -- Importance of general's PLANNING_SPEED modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_MAX_PLANNING = 0.1                      -- Importance of general's MAX_PLANNING modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_RECON_FACTOR = 2.0                     -- Importance of general's RECON_FACTOR modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_OUT_OF_SUPPLY_FACTOR = 1.0             -- Importance of general's OUT_OF_SUPPLY_FACTOR modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_WINTER_ATTRITION_FACTOR = 1.0           -- Importance of general's WINTER_ATTRITION_FACTOR modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_ARMY_ARMOR_SPEED_FACTOR = 20.0          -- Importance of general's ARMY_ARMOR_SPEED_FACTOR modifier (proportional to armor ratio in the army)
NDefines.NAI.ARMY_LEADER_ASSIGN_ARMY_ARMOR_ATTACK_FACTOR = 20.0         -- Importance of general's ARMY_ARMOR_ATTACK_FACTOR modifier (proportional to armor ratio in the army)
NDefines.NAI.ARMY_LEADER_ASSIGN_BOOST_ARMOR_SKILL = 20.0               -- Importance of general's trait where armor skill is boosted, e.g. armor_officer which boosts panzer_leader (proportional to armor ratio in the army)
NDefines.NAI.ARMY_LEADER_ASSIGN_ARMOR_LEADER_IF_NO_ARMOR = -0.5        -- Avoid assigning a general with armor skills to an army with no armor (can be negative)
NDefines.NAI.ARMY_LEADER_ASSIGN_AMPHIBIOUS_INVASION = 1.0             -- If involved in invasion, importance of general's AMPHIBIOUS_INVASION modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_NAVAL_INVASION_PREPARATION = 1.0        -- If involved in invasion, importance of general's NAVAL_INVASION_PREPARATION modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_XP_GAIN_FACTOR = 2.0                    -- Importance of general's XP_GAIN_FACTOR modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_SUPPLY_CONSUMPTION_FACTOR = 1.0         -- Importance of general's SUPPLY_CONSUMPTION_FACTOR modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_LAND_REINFORCE_RATE = 1.0               -- Importance of general's LAND_REINFORCE_RATE modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_ARMY_MORALE_FACTOR = 1.0                -- Importance of general's ARMY_MORALE_FACTOR modifier
NDefines.NAI.ARMY_LEADER_ASSIGN_TERRAIN_FACTOR = 0.2                  -- Importance of general's terrain skills

-- ------------------------------------------------------------------------------------------
-- AI EQUIPMENT DESIGN, VARIANTS, DOCTRINES & XP SPENDING
-- Tags: Tank Designer AI, Variant XP Cutoff, XP Reserve, Land Design Weight, Desire Use XP, Doctrine, Template, Equipment, Spirit, Theorist, Modular Upgrade
-- ------------------------------------------------------------------------------------------
NDefines.NAI.RESEARCH_NEW_DOCTRINE_RANDOM_FACTOR = 0.05	-- How much randomness is allowed to contribute to do new research expressed as a factor of total tech weights. Higher means more random exploration.
NDefines.NAI.DEFAULT_MODULE_VARIANT_CREATION_XP_CUTOFF_LAND = 50	-- Army XP needed before attempting to create a variant of a type that uses the tank designer (the tank designer DLC feature must be active).
NDefines.NAI.DEFAULT_MODULE_VARIANT_CREATION_XP_CUTOFF_NAVY = 50	-- Same as above but for the ship designer.
NDefines.NAI.DEFAULT_LEGACY_VARIANT_CREATION_XP_CUTOFF_LAND = 10	-- Army XP needed before attempting to create a variant of a type that uses the legacy upgrades system. ai_strategy supports land_xp_spend_priority upgrade_xp_cutoff. If none is set, this define is used instead.
NDefines.NAI.DEFAULT_LEGACY_VARIANT_CREATION_XP_CUTOFF_NAVY = 25	-- Same as above but for navy XP and navy_xp_spend_priority.
NDefines.NAI.DEFAULT_LEGACY_VARIANT_CREATION_XP_CUTOFF_AIR  = 25	-- Same as above but for air XP and air_xp_spend_priority.
NDefines.NAI.VARIANT_CREATION_XP_RESERVE_LAND = 50					-- If the AI lacks army XP to create a variant it will reserve this much XP for variant creation so that it will eventually be able to create a variant.
NDefines.NAI.VARIANT_CREATION_XP_RESERVE_NAVY = 50				-- Same as above but for navy XP.
NDefines.NAI.VARIANT_CREATION_XP_RESERVE_AIR  = 50				-- Same as above but for air XP.
NDefines.NAI.LAND_DESIGN_ALTERNATIVE_ABSENT = 1000000
NDefines.NAI.LAND_DESIGN_ALTERNATIVE_OF_LESSER_TECH = 10000
NDefines.NAI.LAND_DESIGN_ALTERNATIVE_OF_EQUAL_TECH = 100
NDefines.NAI.LAND_DESIGN_ALTERNATIVE_OF_GREATER_TECH = 1
NDefines.NAI.LAND_DESIGN_DEMAND_FIELD_DIVISION = 20
NDefines.NAI.LAND_DESIGN_DEMAND_TRAINING_DIVISION = 15
NDefines.NAI.LAND_DESIGN_DEMAND_GARRISON_DIVISION = 10
NDefines.NAI.LAND_DESIGN_DEMAND_UNUSED_TEMPLATE = 1
NDefines.NAI.LAND_DESIGN_DEMAND_ABSENT = 0
NDefines.NAI.LAND_DESIGN_CUTOFF_AS_PERCENTAGE_OF_MAX = 0.25
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_LAND_DOCTRINE = 0.5    -- How quickly is desire to unlock land doctrines accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_NAVAL_DOCTRINE = 0.5   -- How quickly is desire to unlock naval doctrines accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_AIR_DOCTRINE = 0.5     -- How quickly is desire to unlock air doctrines accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UPDATE_LAND_TEMPLATE = 2.0    -- How quickly is desire to update/create templates accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UPGRADE_LAND_EQUIPMENT = 1.0  -- How quickly is desire to update/create land equipment variants accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UPGRADE_NAVAL_EQUIPMENT = 1.0 -- How quickly is desire to update/create naval equipment variants accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UPGRADE_AIR_EQUIPMENT = 1.0   -- How quickly is desire to update/create air equipment variants accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_ARMY_SPIRIT = 0.4    -- How quickly is desire to unlock army spirits accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_NAVY_SPIRIT = 0.4   -- How quickly is desire to unlock naval spirits accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_AIR_SPIRIT = 0.4     -- How quickly is desire to unlock air spirits accumulated?
NDefines.NAI.DAYS_BETWEEN_CHECK_BEST_DOCTRINE = 7       -- Recalculate desired best doctrine to unlock with this many days inbetween.
NDefines.NAI.DAYS_BETWEEN_CHECK_BEST_TEMPLATE = 7       -- Recalculate desired best template to upgrade with this many days inbetween.
NDefines.NAI.DAYS_BETWEEN_CHECK_BEST_EQUIPMENT = 7      -- Recalculate desired best equipment to upgrade with this many days inbetween.
NDefines.NAI.THEORIST_SCALING_WEIGHT_FACTOR_PER_NON_POLITICAL_ADVISORS = 0.15 --Scale theorist weight by this * num non political advisors
NDefines.NAI.MAX_MODULAR_EQUIPMENT_EQUIPMENT_UPGRADE_COUNT_PER_PASS = 4 -- the maximum number of level AI will try to add to an equipment upgrade of an equipment defined in common/ai_equipment in one pass
NDefines.NAI.EQUIPMENT_UPGRADE_VARIANT_MATCH_SCORE_FACTOR = 0.2 -- the weight of equipment upgrade level when computing the match score of a variant to an ai equipment design.
NDefines.NAI.MILITARY_ADVISOR_ADDED_WEIGHT_FACTOR = 1.2	-- Weight multiplier for military advisors over other chosen advisor or idea types

-- ------------------------------------------------------------------------------------------
-- AI WANTED DIVISIONS, GARRISON, SUPPLY BUFFERS & RAILWAY GUNS
-- Tags: Wanted Units, Divisions, Threat, Manpower, Garrison Template, Truck Buffer, Train Need, Supply Bottlenecks, Motorization, Railway Gun AI
-- ------------------------------------------------------------------------------------------
NDefines.NAI.WANTED_UNITS_INDUSTRY_FACTORY = 1.5                        -- How many units a country wants is partially based on how much military industry that is available
NDefines.NAI.WANTED_UNITS_THREAT_MAX = 25.0                            -- Normalized threat is clamped to this
NDefines.NAI.WANTED_UNITS_WAR_THREAT_FACTOR = 1.5                       -- Factor threat with this if country are fascist, communist or at war
NDefines.NAI.WANTED_UNITS_MILFACTORY_MIN = 0.5                          -- Military factory factor is min-clamped to this
NDefines.NAI.WANTED_UNITS_MANPOWER_MIN = 0.5                           -- Manpower factor is min-clamped to this
NDefines.NAI.WANTED_UNITS_DANGEROUS_NEIGHBOR_FACTOR = 1.25             -- Factor if has dangerous neighbor
NDefines.NAI.WANTED_UNITS_MANPOWER_DIVISOR = 500000                     -- Normalizing divisor for AI manpower. (below this they will be careful making more divisions, above they want more)
NDefines.NAI.RAILWAY_GUN_PRODUCTION_BASE_DIVISIONS_RATIO_PERCENT = 0	-- Base ratio of desired railway guns to divisions for AI (5 means 5%). Can be modified by railway_guns_divisions_ratio AI strategy value
NDefines.NAI.RAILWAY_GUN_PRODUCTION_MIN_DIVISONS = 20					-- Minimum required number of divisions for the AI to consider producing railway guns
NDefines.NAI.RAILWAY_GUN_PRODUCTION_MIN_FACTORIES = 10					-- Minimum required number of military factories for the AI to consider producing railway guns
NDefines.NAI.RAILWAY_GUN_PER_ARMY_CAP = 5								-- Maximum railway guns assigned to one army for the AI
NDefines.NAI.RAILWAY_GUN_ASSIGNMENT_SCORE_UNITCOUNT_MULTIPLIER = 10.0	-- Score multiplier for favoring orders groups with more units when assigning railway guns
NDefines.NAI.RAILWAY_GUN_ASSIGNMENT_SCORE_HOLD = 20						-- Score for keeping current assignment when assigning railway guns
NDefines.NAI.GARRISON_TEMPLATE_SCORE_IC_FACTOR = 1.0		-- ai uses these defines while calculating garrison template score of a template.
NDefines.NAI.GARRISON_TEMPLATE_SCORE_MANPOWER_FACTOR = 0.05  -- formula is (template_ic * ic_factor + template_manpower * manpower_factor ) / template_supression (lower is better)
NDefines.NAI.DEFAULT_SUPPLY_TRUCK_BUFFER_RATIO = 1.5	-- ai will set to truck buffer ratio to this. can be modified by wanted_supply_trucks min_wanted_supply_trucks ai strats
NDefines.NAI.DEFAULT_SUPPLY_TRAIN_NEED_FACTOR = 1.5     -- AI multiplies current train usage by this to determine desired nr of wanted trains. Can be modified by wanted_supply_train min_wanted_supply_trains ai strats.
NDefines.NAI.UPDATE_SUPPLY_BOTTLENECKS_FREQUENCY_HOURS = 168     -- Check for and try to fix supply bottlenecks this often. (168 hours = 1 week)
NDefines.NAI.FIX_SUPPLY_BOTTLENECK_SATURATION_THRESHOLD = 0.75  -- Try to fix supply bottlenecks if supply node saturation exceeds this value.
NDefines.NAI.UPDATE_SUPPLY_MOTORIZATION_FREQUENCY_HOURS = 52    -- Check if activating motorization would improve supply situation this often.

