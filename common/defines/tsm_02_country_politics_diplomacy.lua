-- ==========================================================================================
-- TSM DEFINES: COUNTRY, VOLUNTEERS, DIPLOMACY, POLITICS, ADVISORS & TRADE
-- Buzzwords / Keywords: Country, Volunteers, Freiwillige, Air Volunteers, Luftfreiwillige, SCW, Spanish Civil War, Attache, Lend Lease, Autonomy, Puppet, Marionette, Faction, Fraktion, Guarantee, Garantie, Peace Deal, Friedenskonferenz, Political Power, PP, Command Power, CP, War Support, Kriegsunterstützung, Stability, Stabilität, Casualties, Verluste, Propaganda, Occupation, Besatzung, Compliance, Widerstand, Resistance, Garrison, Advisors, Berater, Officer Corps, Offizierskorps, Focus, Fokus, Special Forces, Spezialeinheiten, Fuel, Treibstoff, Oil, Öl, Mobilization, Reinforcement, Trade, Handel, Embargo, Score
-- ==========================================================================================

-- ------------------------------------------------------------------------------------------
-- VOLUNTEERS (LAND & AIR / SPANISH CIVIL WAR)
-- Tags: Volunteers, Freiwillige, Air Volunteers, Luftfreiwillige, Geschwader, SCW, Tension, Transfer Speed, Divisions Required
-- ------------------------------------------------------------------------------------------
NDefines.NCountry.AIR_VOLUNTEER_PLANES_RATIO = 0
NDefines.NDiplomacy.VOLUNTEERS_PER_TARGET_PROVINCE = 0
NDefines.NDiplomacy.VOLUNTEERS_PER_COUNTRY_ARMY = 1				-- WAS 0.05 | Each army unit owned by the source country contributes this amount of volunteers to the limit.
NDefines.NCountry.AIR_VOLUNTEER_BASES_CAPACITY_LIMIT = 1.0
NDefines.NDiplomacy.VOLUNTEERS_DIVISIONS_REQUIRED = 0				-- WAS 30 | This many divisons are required for the country to be able to send volunteers.
NDefines.NDiplomacy.TENSION_VOLUNTEER_FORCE_DIVISION = 0
NDefines.NDiplomacy.VOLUNTEERS_TRANSFER_SPEED=0

-- ------------------------------------------------------------------------------------------
-- DIPLOMACY, FACTIONS, GUARANTEES, ATTACHE, LEND-LEASE & PEACE DEALS
-- Tags: Diplomacy, Faction Kick, Guarantee, Peace Score, Attache, Lend Lease, Autonomy, Puppet, Embargo, Trust
-- ------------------------------------------------------------------------------------------
NDefines.NDiplomacy.NUM_DAYS_TO_ENABLE_KICKING_NEW_MEMBERS_OF_FACTION = 14	-- down from 90 | Number of days before being able to kick a new member of faction
NDefines.NDiplomacy.NUM_DAYS_TO_ENABLE_REINVITE_KICKED_NATIONS = 14		-- down from 90 | Number of days before being able to re invite a kicked
NDefines.NDiplomacy.GUARANTEE_COST = 1000
NDefines.NDiplomacy.REVOKE_GUARANTEE_COST = 1000
NDefines.NDiplomacy.PEACE_SCORE_PER_PASS = 100.0						-- When you pass once you should get enough points to finish the peace deal
NDefines.NDiplomacy.FRONT_IS_DANGEROUS = 0
NDefines.NDiplomacy.DIPLOMACY_HOURS_BETWEEN_REQUESTS = 12
NDefines.NDiplomacy.MIN_TRUST_VALUE = -600 							-- WAS -100 | this is added to support embargoing nations to prevent trade memes from players in an opposing faction | Min opinion value cap.
NDefines.NDiplomacy.LL_TO_OVERLORD_AUTONOMY_DAILY_BASE = 0		-- If puppet lend leases equipment to overlord of at least same tech level as they have, they gain autonomy
NDefines.NDiplomacy.LL_TO_OVERLORD_AUTONOMY_DAILY_FACTOR = 0	-- If puppet lend leases equipment to overlord of at least same tech level as they have, they gain autonomy
NDefines.NDiplomacy.LL_TO_PUPPET_AUTONOMY_DAILY_BASE = 0		-- If overlord lend leases equipment to puppet of higher tech level as they have, puppet losses autonomy
NDefines.NDiplomacy.LL_TO_PUPPET_AUTONOMY_DAILY_FACTOR = 0     -- If overlord lend leases equipment to puppet of higher tech level as they have, puppet losses autonomy
NDefines.NDiplomacy.BASE_SEND_ATTACHE_CP_COST = 0
NDefines.NDiplomacy.BASE_SEND_ATTACHE_COST= 50

-- ------------------------------------------------------------------------------------------
-- POLITICAL POWER, COMMAND POWER, FOCUS & OCCUPATION
-- Tags: PP, Political Power, CP, Command Power, Focus Progress, Occupation Policy, Army/Navy Leader Cost
-- ------------------------------------------------------------------------------------------
NDefines.NFocus.MAX_SAVED_FOCUS_PROGRESS = 20
NDefines.NPolitics.DEFAULT_OCCUPATION_POLICY = 4                   --HARSHEST
NDefines.NPolitics.BASE_POLITICAL_POWER_INCREASE = 1  --was 2
NDefines.NPolitics.ARMY_LEADER_MAX_COST = 100				-- max cost BEFORE modifiers
NDefines.NPolitics.NAVY_LEADER_MAX_COST = 100				-- max cost BEFORE modifiers
NDefines.NCountry.POLITICAL_POWER_UPPER_CAP = 2000.0				-- Max amount of political power country should have
NDefines.NCountry.POLITICAL_POWER_LOWER_CAP = -500.0				-- Min amount of political power country should have
NDefines.NCountry.STARTING_COMMAND_POWER = 100.0
NDefines.NCountry.BASE_MAX_COMMAND_POWER = 500

-- ------------------------------------------------------------------------------------------
-- ADVISORS, CHARACTERS & OFFICER CORPS
-- Tags: Advisors, Berater, High Command, Theorist, Chief, Officer Corps, Promotion Cost, Specialist, Expert, Genius
-- ------------------------------------------------------------------------------------------
NDefines.NCharacter.OFFICER_CORP_ADVISOR_ENTRIES_IN_MENU = { "high_command", "theorist", "army_chief", "air_chief", "navy_chief" }
NDefines.NCharacter.OFFICER_CORP_HIGH_COMMAND_SLOTS_IN_MENU = 3 --For Alert manager to count the number of High Command Slots in the UI
NDefines.NCharacter.DEFAULT_PP_COST_FOR_MILITARY_ADVISOR = 150	-- When an advisor does not have cost assigned this is the default used
NDefines.NCharacter.DEFAULT_PP_COST_FOR_POLITICAL_ADVISOR = 150
NDefines.NCharacter.DEFAULT_CP_COST_FOR_ADVISOR = 0	-- For Starting Advisors
NDefines.NCharacter.DEFAULT_CP_COST_FOR_DYNAMIC_ADVISORS = 0	-- For Advisors created during gameplay
NDefines.NCharacter.ADVISOR_PROMOTION_COST = 5	-- Cost to promote someone to advisor
NDefines.NCharacter.COUNTRY_LEADER_BASE_EXPIRE_YEAR_LENGTH = 5 -- When creating a dynamic country leader if an expire date is not set it will have 5 years as a base expiration date
NDefines.NCharacter.COUNTRY_LEADER_BASE_RANDOM_MAX_YEAR_LENGTH = 15 -- Max random value added to COUNTRY_LEADER_BASE_EXPIRE_YEAR_LENGTH
NDefines.NCharacter.SPECIALIST_ADVISOR_MIN_RANK = 4
NDefines.NCharacter.EXPERT_ADVISOR_MIN_RANK = 6
NDefines.NCharacter.GENIUS_ADVISOR_MIN_RANK = 8

-- ------------------------------------------------------------------------------------------
-- WAR SUPPORT, STABILITY, CASUALTIES, PROPAGANDA & RESISTANCE
-- Tags: War Support, Heroes, Casualties, Propaganda, Compliance, Resistance, Garrison, Surrender, Capitulation, Scorched Earth, GiE, Exile
-- ------------------------------------------------------------------------------------------
NDefines.NCountry.MAX_HEROES_BEING_KILLED_WAR_SUPPORT_IMPACT = -0.15
NDefines.NCountry.WAR_SUPPORT_FROM_CASUALTIES = 0.015
NDefines.NResistance.COMPLIANCE_GROWTH_BASE = 0.075
NDefines.NCountry.DAYS_OF_WAR_BEFORE_SURRENDER = 3	             -- down from 7 | why not allow Luxembourg to cap faster
NDefines.NCountry.SCORCHED_EARTH_STATE_COST = 9999 -- pp cost to scorch a state
NDefines.NCountry.GIE_ESCAPING_DIVISIONS_TRANSFER_DAYS = 1 			--  WAS 30 | days to transfer escaping divisions to host nation
NDefines.NCountry.GIE_CONVOY_ON_CREATION = 50						-- WAS 10
NDefines.NCountry.MAX_PROPAGANDA_STABILITY_IMPACT = 0
NDefines.NCountry.MAX_PROPAGANDA_WAR_SUPPORT_IMPACT = 0		-- Max total penalty from operative performing the propaganda mission in a country
NDefines.NResistance.GARRISON_LOG_MAX_MONTHS = 3
NDefines.NCountry.PROPAGANDA_STABILITY_DAILY_DECAY = 0.002		-- Amount of stability recovered daily from propaganda effort
NDefines.NCountry.INTEL_FROM_ALLIANCE_FACTOR = 1 --was 0.6

-- ------------------------------------------------------------------------------------------
-- FUEL, MOBILIZATION, REINFORCEMENTS, SPECIAL FORCES & SUPPLY HELPERS
-- Tags: Fuel, Treibstoff, Oil, Öl, Mobilization, Reinforcement, Manpower, Special Forces Cap, Air Supply, VP Supply, Paradrop Ratio
-- ------------------------------------------------------------------------------------------
NDefines.NCountry.PARADROP_AIR_SUPERIORITY_RATIO = 0.75
NDefines.NCountry.SPECIAL_FORCES_CAP_MIN = 112				-- up from 24 | You can have a minimum of this many special forces battalions, regardless of the number of non-special forces battalions you have, this can also be modified by a country modifier
NDefines.NCountry.REINFORCEMENT_EQUIPMENT_DELIVERY_SPEED = 0.65
NDefines.NCountry.REINFORCEMENT_MANPOWER_DELIVERY_SPEED = 25
NDefines.NCountry.REINFORCEMENT_MANPOWER_CHUNK = 0.08
NDefines.NCountry.AIR_SUPPLY_CONVERSION_SCALE = 0.3
NDefines.NCountry.VP_TO_SUPPLY_BASE = 0
NDefines.NCountry.VP_TO_SUPPLY_BONUS_CONVERSION = 1
NDefines.NCountry.SUPPLY_FROM_DAMAGED_INFRA = 0.4
NDefines.NCountry.SUPPLY_PATH_MAX_DISTANCE = 8
NDefines.NCountry.BASE_MOBILIZATION_SPEED = 0.12
NDefines.NCountry.BASE_FUEL_GAIN = 6		--was 30 before					-- base amount of fuel gained hourly, independent of excess oil
NDefines.NCountry.BASE_FUEL_GAIN_PER_OIL = 0.04 --vanilla 2
NDefines.NCountry.BASE_FUEL_CAPACITY = 25000 --vanilla same

-- ------------------------------------------------------------------------------------------
-- TRADE, COUNTRY SCORE, POPULATION & MISC
-- Tags: Trade, Handel, Anti Monopoly, Trade Range, Country Score, Population Growth, Event Offset, Stockpile Delete
-- ------------------------------------------------------------------------------------------
NDefines.NCountry.EVENT_PROCESS_OFFSET = 30
NDefines.NTrade.ANTI_MONOPOLY_TRADE_FACTOR = -1			-- was -100 | This is added to the factor value when anti-monopoly threshold is exceeded; cucks Soviets/Japan often if the value is vanilla
NDefines.NTrade.BASE_LAND_TRADE_RANGE = 350
NDefines.NCountry.NUM_DAYS_TO_FULLY_DELETE_STOCKPILED_EQUIPMENT = 999
NDefines.NCountry.COUNTRY_SCORE_MULTIPLIER = 0				-- Weight of the country score.
NDefines.NCountry.ARMY_SCORE_MULTIPLIER = 0					-- Based on number of armies.
NDefines.NCountry.NAVY_SCORE_MULTIPLIER = 0					-- Based on number of navies.
NDefines.NCountry.AIR_SCORE_MULTIPLIER = 0					-- Based on number of planes (which is typically a lot).
NDefines.NCountry.INDUSTRY_SCORE_MULTIPLIER = 0				-- Based on number of factories.
NDefines.NCountry.PROVINCE_SCORE_MULTIPLIER = 0				-- Based on number of controlled provinces.
NDefines.NCountry.POPULATION_YEARLY_GROWTH_BASE = 0

