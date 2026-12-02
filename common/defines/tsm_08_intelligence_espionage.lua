-- ==========================================================================================
-- TSM DEFINES: INTELLIGENCE, ESPIONAGE, OPERATIVES & CRYPTO
-- Buzzwords / Keywords: Intel, Intelligence, Aufklärung, Espionage, Spionage, Spy, Spion, Operatives, Agenten, Agency, Geheimdienst, Spymaster, Crypto, Entschlüsselung, Decryption, Propaganda, Control Trade, Intel Network, Counter-Intelligence, Spionageabwehr, Trucks/Trains/Supply Intel
-- ==========================================================================================

-- ------------------------------------------------------------------------------------------
-- INTELLIGENCE AGENCY, SLOTS & SPYMASTER
-- Tags: Agency Creation, Upgrade Days, Operative Slots, Spymaster, Recruitment Time, Defense Effect
-- ------------------------------------------------------------------------------------------
NDefines.NOperatives.MAX_OPERATIVE_SLOT_FROM_AGENCY_UPGRADES = 0	-- max operative slots gained from upgrades
NDefines.NOperatives.AGENCY_UPGRADE_PER_OPERATIVE_SLOT = 1
NDefines.NOperatives.BECOME_SPYMASTER_PP_COST = 0					-- Number of political power used to become Spy Master
NDefines.NOperatives.AGENCY_CREATION_DAYS = 999						-- Number of days needed to create an intelligence agency
NDefines.NOperatives.AGENCY_CREATION_FACTORIES = 999
NDefines.NOperatives.AGENCY_UPGRADE_DAYS = 90						-- Number of days needed to upgrade an intelligence agency
NDefines.NOperatives.BECOME_SPYMASTER_MIN_UPGRADES = 0			-- Number of agency upgrades you need before becoming Spy Master						-- Number of days needed to upgrade an intelligence agency
NDefines.NOperatives.AGENCY_OPERATIVE_RECRUITMENT_TIME = 30
NDefines.NOperatives.AGENCY_DEFENSE_EFFECT_ON_HOSTILE_ACTION_COST = 0.1

-- ------------------------------------------------------------------------------------------
-- OPERATIVE MISSIONS, XP, CRYPTO & COUNTER-INTELLIGENCE
-- Tags: Intel Network, Quiet Network, Counter Intelligence, Root Out Resistance, Propaganda, Boost Ideology, Control Trade, Crypto, Operation XP, Capture XP, Auto Resume
-- ------------------------------------------------------------------------------------------
NDefines.NOperatives.OPERATIVE_BASE_BOOST_IDEOLOGY = 0				-- Base amount of daily ideology drift provoked by an operative
NDefines.NOperatives.PROPAGANDA_COUNTRY_STACKING_FACTOR = 0.2
NDefines.NOperatives.PROPAGANDA_OPERATIVE_STACKING_FACTOR = 0.2
NDefines.NOperatives.BASE_COUNTER_INTELLIGENCE_RATING = 0.5						-- Number of days needed to upgrade an intelligence agency
NDefines.NOperatives.BUILD_INTEL_NETWORK_DAILY_XP_GAIN = 3
NDefines.NOperatives.QUIET_INTEL_NETWORK_DAILY_XP_GAIN = 1
NDefines.NOperatives.COUNTER_INTELLIGENCE_DAILY_XP_GAIN = 1.5
NDefines.NOperatives.ROOT_OUT_RESISTANCE_DAILY_XP_GAIN = 1.5
NDefines.NOperatives.OPERATION_COMPLETION_XP = 100
NDefines.NOperatives.ON_CAPTURE_COUNTERINTELLIGENCE_OPERATIVE_XP_GAIN = 300
NDefines.NOperatives.INTEL_NETWORK_MIN_VP_TO_TARGET = 1
NDefines.NOperatives.INTEL_NETWORK_MIN_STRENGTH_TO_TARGET = 1
NDefines.NOperatives.OPERATIVE_BASE_CONTROL_TRADE_DRIFT = 1				-- The base daily drift in trade influence caused by an operative
NDefines.NOperatives.CONTROL_TRADE_MAX_INFLUENCE = 200.0					-- The maximum amount of trade influence that can be gained through the control trade mission
NDefines.NOperatives.CRYPTO_BASE_CRYPTO_LEVEL = 4000						-- base crypto strength for a country
NDefines.NOperatives.CRYPTO_CRYPTO_LEVEL_PER_CRYPTO_UPGRADE = 1500			-- crypto strength per crypto upgrade
NDefines.NOperatives.CRYPTO_CRYPTO_ACTIVE_BONUS_DURATION = 15
NDefines.NOperatives.OPERATIVE_MAX_DAYS_TO_AUTO_RESUME_MISSION = 121

-- ------------------------------------------------------------------------------------------
-- COMBAT INTEL, EVENT INTEL CAPS & CIVILIAN LOGISTICS INTEL
-- Tags: Army Intel Combat Bonus, Event Intel Max, Trucks Graph, Trains Graph, Rail Status, Civilian Supply Intel
-- ------------------------------------------------------------------------------------------
NDefines.NIntel.ARMY_INTEL_COMBAT_BONUS_MAX_BONUS = 0.0 			-- max combat bonus that will apply when intel is high enough
NDefines.NIntel.DYNAMIC_INTEL_SOURCE_EVENT_MAXIMUMS = { 200, 200, 200, 200 } --Intel from events was 40
NDefines.NIntel.DYNAMIC_INTEL_SOURCE_EVENT_ABSOLUTE_MAXIMUMS = { 200, 200, 200, 200 } --Intel from events was 50
NDefines.NIntel.CIVILIAN_MIN_INTEL_TO_SHOW_TRUCKS_GRAPH = 0.5
NDefines.NIntel.CIVILIAN_MIN_INTEL_TO_SHOW_TRAINS_GRAPH = 0.5
NDefines.NIntel.CIVILIAN_MIN_INTEL_TO_SHOW_RAIL_STAUS = 0.4 -- when mousing over supply map mode, shows damage/construction status
NDefines.NIntel.CIVILIAN_TRUCKS_RANGE_INTEL_MIN = 0.1 -- minimum value to show fuzzy factory counts below this you will get ???
NDefines.NIntel.CIVILIAN_TRUCKS_RANGE_INTEL_MAX = 0.5 -- maximum value to show fuzzy factory counts. above this you will get full count
NDefines.NIntel.CIVILIAN_TRUCKS_INTEL_RANGE_AT_LOWEST_INTEL = 0.5 -- range of intel values at lowest intel
NDefines.NIntel.CIVILIAN_TRAINS_RANGE_INTEL_MIN = 0.1 -- minimum value to show fuzzy factory counts below this you will get ???
NDefines.NIntel.CIVILIAN_TRAINS_RANGE_INTEL_MAX = 0.5 -- maximum value to show fuzzy factory counts. above this you will get full count
NDefines.NIntel.CIVILIAN_TRAINS_INTEL_RANGE_AT_LOWEST_INTEL = 0.5 -- range of intel values at lowest intel
NDefines.NIntel.CIVILIAN_SUPPLY_RANGE_INTEL_MIN = 0.1 -- minimum value to show fuzzy factory counts below this you will get ???
NDefines.NIntel.CIVILIAN_SUPPLY_RANGE_INTEL_MAX = 0.5 -- maximum value to show fuzzy factory counts. above this you will get full count
NDefines.NIntel.CIVILIAN_SUPPLY_INTEL_RANGE_AT_LOWEST_INTEL = 0.5 -- range of intel values at lowest intel

