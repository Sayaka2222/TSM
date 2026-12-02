-- ==========================================================================================
-- TSM DEFINES: NAVY, NAVAL COMBAT, SUBMARINES, CONVOYS, INVASIONS & DOMINANCE
-- Buzzwords / Keywords: Navy, Marine, Fleet, Flotte, Ships, Schiffe, Screening, Geleitschutz, Capitals, Großkampfschiffe, Carriers, Flugzeugträger, Submarines, U-Boote, Subs, Convoy Raiding, Convoy Escort, Konvois, Naval Combat, Seekampf, Hit Profile, Armor Piercing, Durchschlag, Critical Hits, Kritische Treffer, Naval AA, Flak, Positioning, Positionierung, Repair, Reparatur, Dockyards, Naval Invasion, Seeinvasion, Amphibious, Spotting, Aufklärung, Detection, Naval Dominance, Supremacy, Seeherrschaft, Admirals, Mines, Seeminen, Pride of the Fleet, Shore Bombardment, Küstenbeschuss, Fuel
-- ==========================================================================================

-- ------------------------------------------------------------------------------------------
-- FLEET COMPOSITION, SCREENING, POSITIONING & ADMIRALS
-- Tags: Screening, Capitals, Carriers, Positioning, Ship Ratio, Admiral Cap, Leader XP, Leader Level, Pride of the Fleet, Org While Moving, Manual Move Org
-- ------------------------------------------------------------------------------------------
NDefines.NNavy.PRIDE_OF_THE_FLEET_UNASSIGN_COST = 0 -- cost to unassign/replace pride of the fleet
NDefines.NNavy.ADMIRAL_TASKFORCE_CAP = 20
NDefines.NNavy.NEW_NAVY_LEADER_LEVEL_CHANCES = {									-- chances for new navy leaders to start at a given level
	0.95, -- 95% for level one
	0.05  -- 5% for level two
	-- 0% for level three to ten
}
NDefines.NNavy.LEADER_EXPERIENCE_SCALE = 0.0
NDefines.NNavy.SCREEN_RATIO_FOR_FULL_SCREENING_FOR_CAPITALS = 2
NDefines.NNavy.CAPITAL_RATIO_FOR_FULL_SCREENING_FOR_CARRIERS = 1
NDefines.NNavy.HIGHER_SHIP_RATIO_POSITIONING_PENALTY_FACTOR	= 0.5 -- if one side has more ships than the other, that side will get this penalty for each +100% ship ratio it has
NDefines.NNavy.MAX_POSITIONING_PENALTY_FROM_HIGHER_SHIP_RATIO = 0.66  -- maximum penalty to get from larger fleets
NDefines.NNavy.MAX_POSITIONING_PENALTY_FOR_NEWLY_JOINED_SHIPS = 0.0  -- the accumulated penalty from new ships will be clamped to this value
NDefines.NNavy.DAMAGE_PENALTY_ON_MINIMUM_POSITIONING = 0.9	-- damage penalty at 0% positioning
NDefines.NNavy.SCREENING_EFFICIENCY_PENALTY_ON_MINIMUM_POSITIONING = 0.0   -- screening efficiency (screen to capital ratio) at 0% positioning
NDefines.NNavy.MAX_ORG_ON_MANUAL_MOVE = 1.0	-- org will clamped to this ratio on manual move
NDefines.NNavy.ORG_COST_WHILE_MOVING = { -- org cost while the ships are moving
	0.4, -- HOLD
	0.4, -- PATROL
	0.4, -- STRIKE FORCE
	0.4, -- CONVOY RAIDING
	0.4, -- CONVOY ESCORT
	0.4, -- MINES PLANTING
	0.4, -- MINES SWEEPING
	0.4, -- TRAIN
	0.4, -- RESERVE_FLEET
	0.4, -- NAVAL_INVASION_SUPPORT
}

-- ------------------------------------------------------------------------------------------
-- NAVAL COMBAT, HIT PROFILES, ARMOR PIERCING & CRITICAL HITS
-- Tags: Combat Duration, Hit Chance, Hit Profile, Speed Factor, Gun Cooldowns, Armor Piercing, Piercing Thresholds, Critical Chance, Critical Damage, Torpedo Crit, Damage to STR/ORG, Activate Time
-- ------------------------------------------------------------------------------------------
NDefines.NNavy.NAVAL_COMBAT_RESULT_TIMEOUT_YEARS = 5
NDefines.NNavy.COMBAT_INITIAL_DURATION = 12
NDefines.NNavy.COMBAT_TORPEDO_CRITICAL_CHANCE = 0.15 -- chance for critical hit from torpedo.
NDefines.NNavy.COMBAT_BASE_CRITICAL_CHANCE = 0.1 -- Base chance for receiving a critical chance. It get's scaled down with ship reliability.
NDefines.NNavy.COMBAT_CRITICAL_DAMAGE_MULT = 5.0 -- Multiplier for the critical damage. Scaled down with the ship reliability.
NDefines.NNavy.COMBAT_ARMOR_PIERCING_CRITICAL_BONUS = 0.05 -- Bonus to critical chance when shooter armor piercing is higher then target armor.
NDefines.NNavy.COMBAT_BASE_HIT_CHANCE = 0.1									-- base chance for hit
NDefines.NNavy.COMBAT_MIN_HIT_CHANCE = 0.025									-- never less hit chance then this?
NDefines.NNavy.HIT_PROFILE_SPEED_FACTOR	= 1		-- factors speed value when determining it profile (Vis * HIT_PROFILE_MULT * Ship Hit Profile Mult) prev: vis/speed now: vis/(speed*HIT_PROFILE_SPEED_FACTOR+HIT_PROFILE_SPEED_BASE). wird immer noch gesquared
NDefines.NNavy.GUN_HIT_PROFILES = { -- hit profiles for guns, if target ih profile is lower the gun will have lower accuracy
	75.0,	-- big guns
	150.0,	-- torpedos
	40.0,	-- small guns
}
NDefines.NNavy.BASE_GUN_COOLDOWNS = { -- number of hours for a gun to be ready after shooting
	1.0,	-- big guns
	2.0,	-- torpedos
	1.0,	-- small guns
}
NDefines.NNavy.CARRIER_ONLY_COMBAT_ACTIVATE_TIME = 0
NDefines.NNavy.CAPITAL_ONLY_COMBAT_ACTIVATE_TIME = 12
NDefines.NNavy.ALL_SHIPS_ACTIVATE_TIME = 24
NDefines.NNavy.COMBAT_ARMOR_PIERCING_DAMAGE_REDUCTION = -0.75 --vanilla -0.9
NDefines.NNavy.COMBAT_MIN_DURATION = 12
NDefines.NNavy.COMBAT_DAMAGE_TO_STR_FACTOR = 0.3 -- casting damage value to ship strength multiplier. Use it ot balance the game difficulty.
NDefines.NNavy.COMBAT_DAMAGE_TO_ORG_FACTOR = 0.5	--- casting damage value to ship organisation multiplier. Use it to balance the game difficulty.
NDefines.NNavy.NAVY_PIERCING_THRESHOLDS = {					-- Our piercing / their armor must be this value to deal damage fraction equal to the index in the array below [higher number = higher penetration]. If armor is 0, 1.00 will be returned.
	1.00,
	0.80,
	0.50,
	0.30,
	0.15,
	0.00 --there isn't much point setting this higher than 0
}
NDefines.NNavy.NAVY_PIERCING_THRESHOLD_CRITICAL_VALUES = {	-- 0 armor will always receive maximum damage (so add overmatching at your own peril). the system expects at least 2 values, with no upper limit.
	3.00,
	1.25,
	0.75,
	0.50,
	0.25,
	0.00 -- For criticals, you could reduce crit chance unlike damage in army combat, but we do not for now.
}
NDefines.NNavy.NAVY_PIERCING_THRESHOLD_DAMAGE_VALUES = {	-- 0 armor will always receive maximum damage (so add overmatching at your own peril). the system expects at least 2 values, with no upper limit.
	1.00,
	0.85,
	0.55,
	0.35,
	0.20,
	0.1 --
}
NDefines.NNavy.CHANCE_TO_DAMAGE_PART_ON_CRITICAL_HIT = 0.1	-- the game will roll between 0-1 and will damage a random part if below this val on naval critical hits

-- ------------------------------------------------------------------------------------------
-- NAVAL ANTI-AIR, AIR TARGETING & CARRIER PLANE STACKING
-- Tags: Naval AA, Flak, Incoming Air Damage, Air Target Scoring, Sub/Screen/Capital/Carrier/Convoy Target, Plane Stacking Penalty, Air Crit
-- ------------------------------------------------------------------------------------------
NDefines.NNavy.ANTI_AIR_TARGETING = 0.7
NDefines.NNavy.ANTI_AIR_POW_ON_INCOMING_AIR_DAMAGE = 0.8 --- (0.2 -> 0.8)
NDefines.NNavy.SHIP_TO_FLEET_ANTI_AIR_RATIO = 0.1 --- (0.2 -> 0.05)
NDefines.NNavy.ANTI_AIR_MULT_ON_INCOMING_AIR_DAMAGE = 0.05 --- (0.15 -> 0.05)
NDefines.NNavy.MAX_ANTI_AIR_REDUCTION_EFFECT_ON_INCOMING_AIR_DAMAGE = 0.6 --- (0.5 -> 0.75)
NDefines.NNavy.ANTI_AIR_TARGETTING_TO_CHANCE = 0.08				--Vanilla 0,2
NDefines.NNavy.AA_EFFICIENCY_PENALTY_ON_MINIMUM_POSITIONING	= 0.5  -- AA penalty at 0% positioning
NDefines.NNavy.NAVAL_COMBAT_AIR_SCREEN_TARGET_BASE = 5
NDefines.NNavy.NAVAL_COMBAT_AIR_CAPITAL_TARGET_BASE = 50
NDefines.NNavy.NAVAL_COMBAT_AIR_CARRIER_TARGET_BASE = 250
NDefines.NNavy.NAVAL_COMBAT_AIR_SCREEN_TARGET_SCALE = 10
NDefines.NNavy.NAVAL_COMBAT_AIR_CAPITAL_TARGET_SCALE = 10
NDefines.NNavy.NAVAL_COMBAT_AIR_CARRIER_TARGET_SCALE = 10
NDefines.NNavy.NAVAL_COMBAT_AIR_STRENGTH_TARGET_SCORE = 10                         -- how much score factor from low health (scales between 0->this number)
NDefines.NNavy.NAVAL_COMBAT_AIR_LOW_AA_TARGET_SCORE = 2.5                           -- how much score factor from low AA guns (scales between 0->this number)
NDefines.NNavy.NAVAL_COMBAT_PLANE_MIN_STACKING_PENALTY = 100						-- How many planes flying in a naval combat before penalties are introduced
NDefines.NNavy.NAVAL_COMBAT_PLANE_STACKING_PENALTY_EFFECT = 0.005					-- Each plane above the optimal amount decreases the amount of airplanes being able to takeoff by such %. Subject to diminishing returns
NDefines.NNavy.ANTI_AIR_ATTACK_TO_AMOUNT = 0.005	-- Balancing value to convert equipment stat anti_air_attack to the random % value of airplanes being hit.
NDefines.NNavy.CHANCE_TO_DAMAGE_PART_ON_CRITICAL_HIT_FROM_AIR = 0.2	-- the game will roll between 0-1 and will damage a random part if below this val on air critical hits

-- ------------------------------------------------------------------------------------------
-- SUBMARINES, ASW, DETECTION & SPOTTING
-- Tags: Submarines, U-Boote, Depth Charges, Reveal Chance, Hide Timeout, Escape Speed, Escape Ratios, Sub Detection, Air Superiority Detection
-- ------------------------------------------------------------------------------------------
NDefines.NNavy.NAVAL_COMBAT_AIR_SUB_TARGET_BASE = 10                             -- base scoring for target picking for planes inside naval combat based on screening efficency, one define per ship typ
NDefines.NNavy.NAVAL_COMBAT_AIR_SUB_TARGET_SCALE = 10                             -- scaled scoring for target picking for planes inside naval combat, max value when zero screening efficency, one define per ship typ
NDefines.NNavy.SUBMARINE_ESCAPE_RATIOS = { -- subs will escape battle in convoy raid if there are enemies that can attack
	1000,     -- do not engage
	15,   -- low
	3.0,   -- medium
	3.0,   -- high
	3.0,   -- I am death incarnate!
}
NDefines.NNavy.DEPTH_CHARGES_HIT_PROFILE = 70.0
NDefines.NNavy.SUBMARINE_REVEAL_POW = 1.8		-- A scaling factor that is applied to the reveal chance in order to make large differences in detection vs visibility more pronounced
NDefines.NNavy.NAVAL_COMBAT_SUB_DETECTION_FACTOR = 5.0      -- balance value for sub detection in combat by ships
NDefines.NNavy.SUBMARINE_HIDE_TIMEOUT = 12		-- Amount of in-game-hours that takes the submarine (with position unrevealed), to hide.
NDefines.NNavy.SUBMARINE_REVEALED_TIMEOUT = 16		-- Amount of in-game-hours that makes the submarine visible if it is on the defender side.
NDefines.NNavy.SUBMARINE_REVEAL_BASE_CHANCE = 30		-- Base factor for submarine detection. It's modified by the difference of a spotter's submarines detection vs submarine visibility. Use this variable for game balancing. setting this too low will cause bad spotting issues.
NDefines.NNavy.ESCAPE_SPEED_HIDDEN_SUB = 0.5									-- hidden subs get faster escape speed
NDefines.NNavy.ESCAPE_SPEED_SUB_BASE = -0.20
NDefines.NNavy.NAVAL_COMBAT_AIR_SUB_DETECTION_FACTOR = 0.1
NDefines.NNavy.DETECTION_CHANCE_MULT_AIR_SUPERIORITY_BONUS = 0.2

-- ------------------------------------------------------------------------------------------
-- CONVOYS, CONVOY DEFENSE, RAIDING & RESOURCE PRIORITY
-- Tags: Convoys, Konvois, Convoy Hit Profile, Convoy Defense Ratio, Convoy Efficiency, Sinking Spillover, Convoy Blocked, Convoy Loss History, Resource Priority
-- ------------------------------------------------------------------------------------------
NDefines.NNavy.CONVOY_LOSS_HISTORY_TIMEOUT_MONTHS = 3
NDefines.NNavy.RESOURCE_EXPORT_PRIORITY = 3 --swapped prio so imports go first
NDefines.NNavy.RESOURCE_LENDLEASE_PRIORITY = 3
NDefines.NNavy.RESOURCE_ORIGIN_PRIORITY = 3
NDefines.NNavy.CONVOY_DEFENSE_MAX_CONVOY_TO_SHIP_RATIO = 20.0		-- each ship in convoy defense mission can at most cover this many convoys without losing efficiency
NDefines.NNavy.NAVAL_COMBAT_AIR_CONVOY_TARGET_BASE = 1.0
NDefines.NNavy.NAVAL_COMBAT_AIR_CONVOY_TARGET_SCALE = 1.0
NDefines.NNavy.CONVOY_HIT_PROFILE = 207 -- vanilla 120
NDefines.NNavy.CONVOY_ROUTE_SIZE_CONVOY_SCALE = 0.4     -- scales impact of convoy route size (0 to turn off)
NDefines.NNavy.CONVOY_EFFICIENCY_MIN_VALUE = 0.25
NDefines.NNavy.CONVOY_EFFICIENCY_REGAIN_BASE_SPEED = 0.12
NDefines.NNavy.CONVOY_EFFICIENCY_REGAIN_AFTER_DAYS = 3
NDefines.NNavy.CONVOY_SINKING_SPILLOVER = 0.25
NDefines.NNavy.CONVOY_BLOCKED_BY_ENEMY_CONTROLLED_REGION = true				-- If an enemy control a sea region, consider that region as blocked

-- ------------------------------------------------------------------------------------------
-- NAVAL INVASIONS, AMPHIBIOUS LANDINGS & UNIT TRANSFERS
-- Tags: Naval Invasion, Seeinvasion, Amphibious Penalty, Shore Bombardment, Prepare Days, Plan Cap, Division Cap, Unit Transfer Speed, Invasion Spotting
-- ------------------------------------------------------------------------------------------
NDefines.NNavy.SHORE_BOMBARDMENT_CAP=0.15
NDefines.NNavy.AMPHIBIOUS_LANDING_PENALTY = -0.65 --vanilla
NDefines.NNavy.NAVAL_TRANSFER_BASE_SPEED = 12
NDefines.NNavy.UNIT_TRANSFER_DETECTION_CHANCE_BASE = 1.0  -- unit transfer and naval invasion base chance detection percentage (if this fails, no detection is done on that tick)
NDefines.NNavy.UNIT_TRANSFER_SPOTTING_SPEED_MULT = 1.0
NDefines.NNavy.NAVAL_INVASION_SPOTTING_SPEED_MULT = 10.0	-- spotting speed mult against naval invasion armies
NDefines.NNavy.BASE_SPOTTING_EFFECT_FOR_INITIAL_UNIT_TRANSFER_SPOTTING = 2		-- same as BASE_SPOTTING_EFFECT_FOR_INITIAL_CONVOY_SPOTTING, but for naval transfer convoys
NDefines.NNavy.BASE_SPOTTING_EFFECT_FOR_INITIAL_NAVAL_INVASION_SPOTTING = 2	-- same as BASE_SPOTTING_EFFECT_FOR_INITIAL_CONVOY_SPOTTING, but for naval invasion convoys
NDefines.NNavy.NAVAL_INVASION_PREPARE_DAYS = 7								-- base days needed to prepare a naval invasion
NDefines.NNavy.NAVAL_INVASION_PLAN_CAP = 100									-- base cap of naval invasions can be planned at the same time
NDefines.NNavy.BASE_NAVAL_INVASION_DIVISION_CAP = 100							-- base cap of divisions that can be assigned in a naval invasion

-- ------------------------------------------------------------------------------------------
-- NAVAL DOMINANCE, SUPREMACY, MISSIONS & HOMEBASES
-- Tags: Naval Dominance, Seeherrschaft, Supremacy, Strike Force, Patrol, Mission Dominance Ratios, Homebase, Naval HQ, Dominance Gain/Loss
-- ------------------------------------------------------------------------------------------
NDefines.NNavy.DOMINANCE_CONTROLLED_THRESHOLD_RATIO = 0.55 -- Percentage of needed dominance control over enemies for you and friendlies to control a strategic sea region
NDefines.NNavy.NAVAL_HEADQUARTERS_FIRST_ADJACENT_FACTOR = 0.0						-- naval dominance from naval headquarters is multiplied by this value for the first adjacent region
NDefines.NNavy.NAVAL_HEADQUARTERS_SECOND_ADJACENT_FACTOR = 0.0					-- naval dominance from naval headquarters is multiplied by this value for the second adjacent region
NDefines.NNavy.MISSION_DOMINANCE_RATIOS = { -- dominance multipliers for different mission types
	0.0, -- HOLD
	1.0, -- PATROL
	1.0, -- STRIKE FORCE
	0.5, -- CONVOY RAIDING
	1.0, -- CONVOY ESCORT
	0.0, -- MINES PLANTING
	0.0, -- MINES SWEEPING
	0.0, -- TRAIN
	0.0, -- RESERVE_FLEET
	1.0, -- NAVAL_INVASION_SUPPORT
}
NDefines.NNavy.SUPREMACY_PER_SHIP_PER_MANPOWER = 0.07						-- supremacy of a ship is calculated using its IC, manpower and a base define
NDefines.NNavy.SUPREMACY_PER_SHIP_BASE = 15.0
NDefines.NNavy.NAVAL_DOMINANCE_STRIKE_FORCE_FRACTION = 0.0006					-- How much dominance points goes into one percent of the multiplier from strike force missions. ( e.g. a taskforce of 1000 dominance generates a 60% multiplier )
NDefines.NNavy.NAVAL_DOMINANCE_STRIKE_FORCE_MULTIREGION_DECAY = 0.025			-- Percentage that the strike force mission's naval dominance multiplier decreases with for each additional assigned region
NDefines.NNavy.NAVAL_DOMINANCE_SPOTTING_BONUS = 0.05
NDefines.NNavy.NAVAL_DOMINANCE_ORG_RECOVERY = 0.1
NDefines.NNavy.NAVAL_DOMINANCE_SHIP_RECOVERY_CHANCE = 0.1
NDefines.NNavy.NAVAL_DOMINANCE_MINES_PLANTING_BONUS = 0.2						-- Naval planting bonus when having naval dominance in the region
NDefines.NNavy.NAVAL_DOMINANCE_MINES_SWEEPING_BONUS = 0.2						-- Naval sweeping bonus when having naval dominance in the region
NDefines.NNavy.NAVAL_DOMINANCE_CHANCE_OF_ACCIDENT_REDUCTION = 0.25			-- The chance to encounter an accident during naval training would be reduced when having naval dominance in the region
NDefines.NNavy.NAVAL_HOMEBASE_CALCULATION_DISTANCE_CUTOFF = 1000				-- Tuning parameter for homebase calculation. Distance to normalize against. Everything above said value will be treated as score = 0.
NDefines.NNavy.NAVAL_HOMEBASE_BUILDING_SCORE_FACTOR = 0.02					-- Tuning parameter for homebase calculation. Multiplier for how much the level of the naval base impacts its total score.
NDefines.NNavy.NAVAL_HOMEBASE_OWNERSHIP_BONUS = 0.04							-- Tuning parameter for homebase calculation. Adds to total score based on if the base is owned by the country doing the calculation.
NDefines.NNavy.DOMINANCE_PER_SHIP_PER_RANGE_NEUTRAL = 2000					-- ship range where there is no penalty nor bonus to naval dominance, below or above this will be scaled accordingly with penalty or bonus, min value is 0
NDefines.NNavy.DOMINANCE_PER_SHIP_PER_SPEED_NEUTRAL = 20						-- ship speed where there is no penalty nor bonus to naval dominance, below or above this will be scaled accordingly with penalty or bonus, min value is 0
NDefines.NNavy.DOMINANCE_PER_SHIP_PER_CARRIER_SIZE = 0.1						-- bonus to dominance based on the carrier size - e.g. regular carrier hangar has carrier_size of 2, so it would be a bonus of 2 * DOMINANCE_PER_SHIP_PER_CARRIER_SIZE, min value is 0
NDefines.NNavy.DOMINANCE_PER_SHIP_PER_HEAVY_GUN_ATTACK = 0.01					-- bonus to dominance based on the heavy attack, min value is 0
NDefines.NNavy.DOMINANCE_DAILY_GAIN_FACTOR = 0.08 							-- Daily dominance gain, as a fraction of target value
NDefines.NNavy.DOMINANCE_DAILY_LOSS_FACTOR = 0.02 							-- Daily dominance loss, as a fraction of previous target value
NDefines.NNavy.NAVAL_BASE_DOMINANCE_FACTOR = 0.0									-- base naval dominance buff based on naval bases in the region

-- ------------------------------------------------------------------------------------------
-- REPAIRS, TRAINING, MINES, FUEL & MISC
-- Tags: Repair, Dockyard Ratio, Visibility on Return, Training Accidents, Training XP, Mines, Seeminen, Fuel, Supply Need, Combat Result Timeout
-- ------------------------------------------------------------------------------------------
NDefines.NNavy.TRAINING_ACCIDENT_CHANCES = 0						-- down from 0.02 | Chances one ship get damage each hour while on training 		 0.0001
NDefines.NNavy.FUEL_COST_MULT = 0.02 --0.1
NDefines.NNavy.NAVAL_MINES_IN_REGION_MAX = 1
NDefines.NNavy.INITIAL_ALLOWED_DOCKYARD_RATIO_FOR_REPAIRS = 1
NDefines.NNavy.NAVY_VISIBILITY_BONUS_ON_RETURN_FOR_REPAIR = 0.2
NDefines.NNavy.TRAINING_EXPERIENCE_FACTOR = 0.6
NDefines.NNavy.SUPPLY_NEED_FACTOR = 0.01

