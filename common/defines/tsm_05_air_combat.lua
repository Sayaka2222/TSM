-- ==========================================================================================
-- TSM DEFINES: AIR COMBAT, AIR WINGS, CAS, LOGISTICS STRIKE & CARRIER AIR
-- Buzzwords / Keywords: Air, Luftwaffe, Planes, Flugzeuge, Fighters, Jäger, CAS, Bombers, Air Wings, Geschwader, Wing Size, Air Superiority, Luftherrschaft, Agility, Wendigkeit, Speed, Disruption, Escort, Anti-Air, AA, Flak, Strat Bombing, Logistics Strike, Logistikschlag, Trains, Trucks, Naval Strike, Carrier Planes, Trägerflugzeuge, Kamikaze, Recon, Aufklärung, Aces, Fliegerasse, Air XP, Accidents, Unfälle, Fuel, Treibstoff, Mission Command Power, Ground Crews
-- ==========================================================================================

-- ------------------------------------------------------------------------------------------
-- AIR WING SIZE, DEPLOYMENT, SPEED, SUPPLY, FUEL & MISSIONS
-- Tags: Air Wing Size, Geschwadergröße, Deployment Days, Flight Speed, Redeploy, Fuel, Supply, Capacity Penalty, Ground Crews, Mission Command Power, Quick Selection, Region Efficiency
-- ------------------------------------------------------------------------------------------
NDefines.NAir.AIR_WING_MAX_SIZE = 100                            -- this can be halved 4 times into 100 stacks (very convinient), up from 1600 |
NDefines.NAir.AIR_WING_AVERAGE_SIZE = 100
NDefines.NAir.AIR_DEPLOYMENT_DAYS = 0                              -- Down from 3 | Makes AC player much more responsive
NDefines.NAir.FUEL_COST_MULT = 0.085 --0.35
NDefines.NAir.SUPPLY_NEED_FACTOR = 0.01				-- How much supply planes need
NDefines.NAir.CAPACITY_PENALTY=0.869
NDefines.NAir.AIR_WING_FLIGHT_SPEED_MULT = 0.2 --makes redeployement of fighters faster vanilla is 0.02
NDefines.NAir.EFFICIENCY_REGION_CHANGE_PENALTY_FACTOR = 1.0				-- Penalty applied for changing region
NDefines.NAir.EFFICIENCY_REGION_CHANGE_DAILY_GAIN_TACTICAL_BOMBER = 0.144	-- How much efficiency to regain per day. Gain applied hourly.
NDefines.NAir.MAX_QUICK_WING_SELECTION	=6
NDefines.NAir.MISSION_COMMAND_POWER_COSTS = {  -- command power cost per plane to create a mission
	0.0, -- AIR_SUPERIORITY
	0.0, -- CAS
	0.0, -- INTERCEPTION
	0.0, -- STRATEGIC_BOMBER
	0.0, -- NAVAL_BOMBER
	0.0, -- DROP_NUKE
	0.0, -- PARADROP
	0.0, -- NAVAL_KAMIKAZE
	0.0, -- PORT_STRIKE
	0.0, -- AIR_SUPPLY
	0.0, -- TRAINING
	0.0, -- NAVAL_MINES_PLANTING
	0.0, -- NAVAL_MINES_SWEEPING
	0.0, -- Mission Recon
}
NDefines.NAir.AIR_MORE_GROUND_CREWS_COST = 400.0

-- ------------------------------------------------------------------------------------------
-- AIR-TO-AIR COMBAT (DAMAGE, AGILITY, SPEED, DISRUPTION, ESCORT & AA)
-- Tags: Air Combat, Luftkampf, Damage Scale, Multiplane Cap, Agility, Better Speed, Disruption, Escort, Anti Air, AA, Flak, CAS Night Attack, Strat Bombing, Bombing Random, Detect Chance
-- ------------------------------------------------------------------------------------------
NDefines.NAir.AIR_WING_BOMB_DAMAGE_FACTOR = 2 --controlls strat bombing damage was too strong on 5 but might need to be high to actually damage something
NDefines.NAir.DETECT_CHANCE_FROM_OCCUPATION = 0.2
NDefines.NAir.COMBAT_BETTER_SPEED_DAMAGE_INCREASE = 0.60
NDefines.NAir.CAS_NIGHT_ATTACK_FACTOR = 0.5
NDefines.NAir.COMBAT_MULTIPLANE_CAP = 2.1                          --vanilla 3
NDefines.NAir.COMBAT_DAMAGE_SCALE = 0.04			--0.11 prev			-- Vanilla 0,10
NDefines.NAir.DISRUPTION_FACTOR = 4
NDefines.NAir.ESCORT_FACTOR = 5  --2.5
NDefines.NAir.BOMBING_TARGETING_RANDOM_FACTOR = 0.75  --0.001 in vanilla
NDefines.NAir.COMBAT_DAMAGE_STATS_MULTILPIER = 1
NDefines.NAir.AA_INDUSTRY_AIR_DAMAGE_FACTOR = -0.13
NDefines.NAir.COMBAT_BETTER_AGILITY_DAMAGE_REDUCTION = 0.6
NDefines.NAir.ANTI_AIR_PLANE_DAMAGE_FACTOR = 0.5                --Vanilla 0.8
NDefines.NAir.ANTI_AIR_ATTACK_TO_DAMAGE_REDUCTION_FACTOR = 1.0
NDefines.NAir.ANTI_AIR_MAXIMUM_DAMAGE_REDUCTION_FACTOR = 0.70	-- Vanilla 0,75

-- ------------------------------------------------------------------------------------------
-- LOGISTICS STRIKE (TRAINS, TRUCKS, RAILWAYS & INFRA SPILL)
-- Tags: Logistics Strike, Logistikschlag, Trucks, LKW, Trains, Züge, Railway Damage, Infra Damage, Disruption, Secondary Damage, Railway Gun Damage
-- ------------------------------------------------------------------------------------------
NDefines.NAir.EXPERIENCE_SCALE_ATTACK_LOGISTICS_NO_TRUCK_CONSUMERS = 0.0001 -- How much country experinence gained by attacking consumers who aren't motorized
NDefines.NAir.EXPERIENCE_SCALE_ATTACK_LOGISTICS_NODE_AND_TRAINS = 0.0002    -- How much country experinence gained by attacking node/trains
NDefines.NAir.EXPERIENCE_SCALE_ATTACK_LOGISTICS_TRUCKS = 0.0002             -- How much country experinence gained by attacking trucks
NDefines.NAir.SECONDARY_DAMAGE_STRAT = 0.2  -- how much damage gets translated to railway guns for strat bombing
NDefines.NAir.SECONDARY_DAMAGE_LOGISTICS = 0.5 -- how much damage gets translated to railway guns for logistic strike
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_NO_TRUCK_DISRUPTION_FACTOR = 0.02 -- If a unit isn't motorized, still disrupt its supply by damage * this
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_TRUCK_DAMAGE_FACTOR = 0.5
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_INFRA_DAMAGE_SPILL_FACTOR = 0.0008 -- Portion of truck damage to additionally deal to infrastructure
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_TRAIN_DAMAGE_FACTOR = 0.075
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_TRAIN_DAMAGE_DISRUPTION_MITIGATION = 6.0 -- Multiply Train Damage by (Smooth / (Smooth + (Disruption * Mitigation)))
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_TRAIN_DAMAGE_DISRUPTION_SMOOTHING = 5.0
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_RAILWAY_DAMAGE_SPILL_FACTOR = 0.006 -- Portion of train damage to additionally deal to railways
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_DISRUPTION_MIN_DAMAGE_FACTOR = 0.1 -- Multiply train damage by this factor, scale from 1.0 at 0 disruption to this at AIR_WING_ATTACK_LOGISTICS_MAX_DISRUPTION_DAMAGE_TO_CONSIDER
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_MAX_DISRUPTION_DAMAGE_TO_CONSIDER = 15.0 -- see above
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_DIRECT_DISRUPTION_DAMAGE_FACTOR = 0.01 -- Disruption damage to supply throughput done by bombing damage, not dependant on killing trains which also causes diruption.
NDefines.NAir.AIR_WING_ATTACK_LOGISTICS_TRUCK_MAX_FACTOR = 0.3 -- max trucks we can destroy in one instance of a logistics strike

-- ------------------------------------------------------------------------------------------
-- NAVAL STRIKE, CARRIER AIR COMBAT & KAMIKAZE
-- Tags: Naval Strike, Carrier, Träger, Carrier Damage Scale, Carrier Hours Delay, External Planes Join, Kamikaze, Surface Visibility, Disruption Carrier
-- ------------------------------------------------------------------------------------------
NDefines.NAir.COMBAT_DAMAGE_SCALE_CARRIER = 5.0    -- same as above but used inside naval combat for carrier battles
NDefines.NAir.DISRUPTION_FACTOR_CARRIER = 1.0
NDefines.NAir.NAVAL_COMBAT_EXTERNAL_PLANES_JOIN_RATIO = 0.015 -- vanilla 0.05
NDefines.NAir.CARRIER_HOURS_DELAY_AFTER_EACH_COMBAT = 2          -- how often carrier planes do battle inside naval combat
NDefines.NAir.NAVAL_STRIKE_DAMAGE_TO_STR = 0.55
NDefines.NAir.NAVAL_KAMIKAZE_DAMAGE_MULT = 5.0  -- vanilla is like 20
NDefines.NAir.NAVAL_STRIKE_DAMAGE_TO_ORG = 0.2
NDefines.NAir.NAVAL_STRIKE_DETECTION_BALANCE_FACTOR = 0.6		-- Value used to scale the surface_visibility stats to balance the gameplay, so 100% detection chance still won't spam the strikes.
NDefines.NAir.NAVAL_STRIKE_CARRIER_MULTIPLIER = 4 --was 2.5 but i increased overall naval damage        -- damage bonus when planes are in naval combat where their carrier is present (and can thus sortie faster and more effectively)
NDefines.NAir.CARRIER_COMBAT_DAMAGE_STATS_MULTIPLIER = 0.5
NDefines.NAir.NAVAL_STRIKE_TARGETTING_TO_AMOUNT = 0.4

-- ------------------------------------------------------------------------------------------
-- ACES, AIR XP, ACCIDENTS & RECON
-- Tags: Aces, Fliegerasse, Ace Death, Ace Earn, Air XP, Training XP, Accidents, Unfälle, Recon, Land Spot
-- ------------------------------------------------------------------------------------------
NDefines.NAir.AIR_WING_XP_TRAINING_MISSION_ACCIDENT_FACTOR = 0
NDefines.NAir.ACCIDENT_CHANCE_BASE = 0
NDefines.NAir.ACCIDENT_CHANCE_CARRIER_MULT = 0
NDefines.NAir.ACCIDENT_CHANCE_BALANCE_MULT = 0
NDefines.NAir.ACCIDENT_CHANCE_RELIABILITY_MULT = 0
NDefines.NAir.ACCIDENT_EFFECT_MULT = 0
NDefines.NAir.FIELD_EXPERIENCE_SCALE = 0.002 --0.001 in vanilla
NDefines.NAir.FIELD_EXPERIENCE_MAX_PER_DAY = 3 --2 in vanilla
NDefines.NAir.AIR_WING_COUNTRY_XP_FROM_TRAINING_FACTOR = 0.000
NDefines.NAir.ACE_WING_SIZE_MAX_BONUS = 1                        -- WAS 10, lowered to prevent some exploits with aces | biggest bonus we can get from having a small wing with an ace on
NDefines.NAir.ACE_DEATH_CHANCE_BASE = 0
NDefines.NAir.ACE_EARN_CHANCE_BASE = 0.003
NDefines.NAir.RECON_LAND_SPOT_CHANCE = 0.25

