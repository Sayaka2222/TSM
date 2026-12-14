-- ==========================================================================================
-- TSM DEFINES: GAME SPEED, PERFORMANCE, GRAPHICS & UI
-- Buzzwords / Keywords: Game Speed, Spielgeschwindigkeit, Performance, Lag, FPS, Graphics, Grafik, Map, Karte, Borders, Grenzen, Camera, Kamera, Zoom, Colors, Farben, Shadows, Schatten, Fog of War, FOW, Trains GFX, Züge, Temperature Map, Supply Map Colors, Icon Cutoff, UI, Interface, Leader Icons, Air GFX, Dogfights, Combat Log
-- ==========================================================================================

-- ------------------------------------------------------------------------------------------
-- GAME SPEED, LAG & COMBAT LOG
-- Tags: Speed, Spielgeschwindigkeit, Lag, Pause, Combat Log, Mission Interface
-- ------------------------------------------------------------------------------------------
NDefines.NGame.COMBAT_LOG_MAX_MONTHS = 12
NDefines.NGame.LAG_DAYS_FOR_LOWER_SPEED = 500
NDefines.NGame.LAG_DAYS_FOR_PAUSE = 100
NDefines.NGame.GAME_SPEED_SECONDS = { 600.0, 0.3, 0.2, 0.075, 0 } -- game speeds for each level. Must be 5 entries with last one 0 for unbound
NDefines.NGame.MISSION_REMOVE_FROM_INTERFACE_DEFAULT=7

-- ------------------------------------------------------------------------------------------
-- AIR GRAPHICS & PERFORMANCE
-- Tags: Air GFX, Flugzeuge Animation, Dogfights, Patrol, Transport, FPS
-- ------------------------------------------------------------------------------------------
NDefines_Graphics.NAirGfx.MAX_PATROL_SCENARIOS = 0
NDefines_Graphics.NAirGfx.MAX_DOGFIGHTS_SCENARIOS = 0
NDefines_Graphics.NAirGfx.MAX_TRANSPORT_SCENARIOS = 0
NDefines_Graphics.NAirGfx.AIRPLANES_ANIMATION_GLOBAL_SPEED_PER_GAMESPEED = {0.3, 0.3, 0.3, 0.3, 0.3, 0.3}
NDefines_Graphics.NAirGfx.AIRPLANES_SMOOTH_INTERPOLATION_MOVE = 0.02
NDefines_Graphics.NAirGfx.AIRPLANES_SMOOTH_INTERPOLATION_TURN = 0.02

-- ------------------------------------------------------------------------------------------
-- MAP MODE, TERRAIN & SUPPLY MAP VISUALS
-- Tags: Map Mode, Kartenmodus, Terrain Transparency, Supply Colors, Nachschubfarben, Railway Gun Range, Bridges
-- ------------------------------------------------------------------------------------------
NDefines_Graphics.NMapMode.MAP_MODE_TERRAIN_TRANSPARENCY = 0.8
NDefines_Graphics.NMapMode.RADAR_ROTATION_SPEED = 0.0
NDefines_Graphics.NMapMode.AIR_RANGE_INDICATOR_ROTATION_SPEED = 0.0000
NDefines_Graphics.NMapMode.RAILWAY_GUN_RANGE_STRIPES_COLOR = { 1.0, 0.5, 0.0, 0.2 }						-- Color of the railway gun range stripes (when hovered)
NDefines_Graphics.NMapMode.SUPPLY_MAP_MODE_BEST_FLOW_DISPLAY = 12 -- Which supply cap availibility corresponds to best heatmap color
NDefines_Graphics.NMapMode.SUPPLY_STATUS_DISPLAY_THRESHOLD = 0.90 -- at what average supply status we move to show status colors instead of flow
NDefines_Graphics.NMapMode.SUPPLY_HOVERED_STATE_COLOR_INDEX = 0 -- Border color of hovered state. Refers to the colors in BORDER_COLOR_CUSTOM_HIGHLIGHTS.
NDefines_Graphics.NMapMode.SUPPLY_HOVERED_PROVINCE_COLOR_INDEX = 4 -- Border color of hovered province. Refers to the colors in BORDER_COLOR_CUSTOM_HIGHLIGHTS.
NDefines_Graphics.NMapMode.SUPPLY_MAP_MODE_REACH_COLOR = {
	0.0,   0.6, 0.0, 0.4, 1.0, 			-- #990066 dark purple
	0.02,  0.2, 0.17, 0.52, 1.0, 		-- #332B85 dark purple blue
	0.12,  0.04, 0.17, 0.60, 1.0,		-- #0A2B99 dark blue
	0.2,   0.13, 0.36, 0.65, 1.0,		-- #215CA6 blue
	0.4,   0.11, 0.56, 0.75, 1.0,		-- #1C8FBF light blue
	0.6,   0.25, 0.71, 0.76, 1.0,		-- #40B5C2 teal
	0.8,   0.47, 0.8, 0.73, 1.0,		-- #78CCBA light teal
	1.0,   0.6, 0.82, 0.6, 1.0,			-- #99D199 light green
} -- (last shown when supply flow is >= SUPPLY_MAP_MODE_BEST_FLOW_DISPLAY)
NDefines_Graphics.NMapMode.GRADIENT_BORDERS_THICKNESS_SUPPLY_COUNTRY_BORDER = 10.0
NDefines_Graphics.NMapMode.SUPPLY_MAP_MODE_COUNTRY_BORDER_CAMERA_DISTANCE = 1.0
NDefines_Graphics.NMapMode.SUPPLY_MAP_MODE_COUNTRY_BORDER_OUTLINE_CUTOFF = 0.973
NDefines_Graphics.NMapMode.RAILWAY_GUN_RANGE_INDICATOR_ROTATION_SPEED = 0.001								-- How fast the indicator is rotating.
NDefines_Graphics.NMapMode.RAILWAY_BRIDGE_ENTITY = "bridge_railway_entity"
NDefines_Graphics.NMapMode.RAILWAY_BRIDGE_LARGE_ENTITY = "bridge_railway_large_entity"										-- Country army view tab pixel offset when clicking on division/navy/air tab or the army officer corp tab
NDefines_Graphics.NMapMode.RAILWAY_ICON_SHIFT = { 0.0, 0.0, 0.0 }
NDefines_Graphics.NMapMode.SUPPLY_ICON_SHIFT = { 0.0, 0.0, 0.0 }
NDefines_Graphics.NMapMode.SUPPLY_SELECTED_NODE_COLOR = { 0.0, 1.0, 1.0, 1.0 }
NDefines_Graphics.NMapMode.SUPPLY_CAPITAL_COLOR = { 1.0, 0.7, 0.0, 1.0 }
NDefines_Graphics.NMapMode.SUPPLY_NAVAL_NODE_COLOR = { 0.1, 0.6, 0.8, 1.0}
NDefines_Graphics.NMapMode.SUPPLY_LAND_NODE_COLOR = { 0.5, 0.8, 0.5, 1.0 }

-- ------------------------------------------------------------------------------------------
-- GRAPHICS CUTOFFS, BORDERS, BLOOM & SHADOWS (FPS / PERFORMANCE)
-- Tags: Cutoff, Distance, Sichtweite, Borders, Grenzen, Bloom, Shadows, Schatten, Fog of War, FOW, Trees, Bäume, Camera, Zoom, Mesh, Commandgroup Colors
-- ------------------------------------------------------------------------------------------
NDefines_Graphics.NGraphics.BORDER_WIDTH = 1
NDefines_Graphics.NGraphics.COMMANDGROUP_PRESET_COLORS_HSV = {
	0.0/360.0, 1.0, 1.0,	--red
	10.0/360.0, 1.0, 1.0,	--orange
	60.0/360.0, 1.0, 1.0,	--yellow
	120.0/360.0, 0.75, 1.0,	--green
	180.0/360.0, 1.0, 1.0,	--turq
	235.0/360.0, 1.0, 1.0,	--blue
	260.0/360.0, 1.0, 1.0,	--dark purple
	300.0/360.0, 1.0, 1.0,	--light purple
	330.0/360.0, 0, 1.0		--white
}
NDefines_Graphics.NGraphics.CAMERA_ZOOM_SPEED_DISTANCE_MULT = 20
NDefines_Graphics.NGraphics.MAPICON_GROUP_STRATEGIC_SIZE = 1000
NDefines_Graphics.NGraphics.MAP_ICONS_STATE_HUGE = 100
NDefines_Graphics.NGraphics.GRADIENT_BORDERS_FIELD_COUNTRY_REFRESH = 40
NDefines_Graphics.NGraphics.DECISION_MAP_ICON_DISTANCE_CUTOFF = 100
NDefines_Graphics.NGraphics.NAVAL_COMBAT_DISTANCE_CUTOFF = 1000
NDefines_Graphics.NGraphics.PROVINCE_ANIM_TEXT_DISTANCE_CUTOFF = 200
NDefines_Graphics.NGraphics.AIRBASE_ICON_DISTANCE_CUTOFF = 600
NDefines_Graphics.NGraphics.NAVALBASE_ICON_DISTANCE_CUTOFF = 600
NDefines_Graphics.NGraphics.RADAR_ICON_DISTANCE_CUTOFF = 150
NDefines_Graphics.NGraphics.DRAW_MAP_OBJECTS_CUTOFF = 1.0
NDefines_Graphics.NGraphics.VICTORY_POINTS_DISTANCE_CUTOFF = {200, 350, 500}
NDefines_Graphics.NGraphics.MAX_MESHES_LOADED_PER_FRAME = 5
NDefines_Graphics.NGraphics.TREE_FADE_NEAR = 150.0
NDefines_Graphics.NGraphics.TREE_FADE_FAR = 250.0
NDefines_Graphics.NGraphics.RESOURCE_MAP_ICON_TEXT_CUTOFF = 400
NDefines_Graphics.NGraphics.UNITS_DISTANCE_CUTOFF = 100
NDefines_Graphics.NGraphics.SHIPS_DISTANCE_CUTOFF = 200
NDefines_Graphics.NGraphics.UNIT_ARROW_DISTANCE_CUTOFF = 500
NDefines_Graphics.NGraphics.UNITS_ICONS_DISTANCE_CUTOFF = 700
NDefines_Graphics.NGraphics.ADJACENCY_RULE_DISTANCE_CUTOFF = 1300
NDefines_Graphics.NGraphics.LAND_COMBAT_DISTANCE_CUTOFF = 800
NDefines_Graphics.NGraphics.PROV_CONSTRUCTION_ICON_DISTANCE_CUTOFF = 300
NDefines_Graphics.NGraphics.STATE_CONSTRUCTION_ICON_DISTANCE_CUTOFF = 600
NDefines_Graphics.NGraphics.GRADIENT_BORDERS_REFRESH_FREQ = 0.2
NDefines_Graphics.NGraphics.MAPICON_GROUP_PASSES = 5
NDefines_Graphics.NGraphics.DRAW_REFRACTIONS_CUTOFF = 0
NDefines_Graphics.NGraphics.WEATHER_DISTANCE_CUTOFF = 50
NDefines_Graphics.NGraphics.MAP_ICONS_GROUP_CAM_DISTANCE = 100
NDefines_Graphics.NGraphics.MAP_ICONS_STATE_GROUP_CAM_DISTANCE = 300
NDefines_Graphics.NGraphics.MAP_ICONS_STRATEGIC_GROUP_CAM_DISTANCE = 400
NDefines_Graphics.NGraphics.MAP_ICONS_STRATEGIC_AREA_HUGE = 250
NDefines_Graphics.NGraphics.MAP_ICONS_COARSE_COUNTRY_GROUPING_DISTANCE = 300
NDefines_Graphics.NGraphics.MAP_ICONS_COARSE_COUNTRY_GROUPING_DISTANCE_STRATEGIC = 0
NDefines_Graphics.NGraphics.BLOOM_WIDTH = 0
NDefines_Graphics.NGraphics.BLOOM_SCALE = 0
NDefines_Graphics.NGraphics.BRIGHT_THRESHOLD = 0
NDefines_Graphics.NGraphics.EMISSIVE_BLOOM_STRENGTH = 0
NDefines_Graphics.NGraphics.DAY_NIGHT_FEATHER = 0.024
NDefines_Graphics.NGraphics.DRAW_SHADOWS_CUTOFF = 0
NDefines_Graphics.NGraphics.DRAW_SHADOWS_FADE_LENGTH = 0
NDefines_Graphics.NGraphics.DRAW_FOW_CUTOFF = 0
NDefines_Graphics.NGraphics.DRAW_FOW_FADE_LENGTH = 0

-- ------------------------------------------------------------------------------------------
-- TRAINS, RAILWAYS, SUPPLY ICONS & TEMPERATURE MAP VISUALS
-- Tags: Trains, Züge, Railway Bridge, Gleise, Supply Icons, Crates, Temperature Map, Railway Gun Colors
-- ------------------------------------------------------------------------------------------
NDefines_Graphics.NGraphics.SUPPLY_ICON_DISTANCE_CUTOFF = 1500
NDefines_Graphics.NGraphics.MIN_TRAIN_WAGON_COUNT = 3
NDefines_Graphics.NGraphics.MAX_TRAIN_WAGON_COUNT = 6
NDefines_Graphics.NGraphics.RAILWAY_MAP_ARROW_THIN_LEVEL_THRESHOLD = 1 -- Railway level 1 uses thin map arrow in supply map mode
NDefines_Graphics.NGraphics.RAILWAY_MAP_ARROW_MEDIUM_LEVEL_THRESHOLD = 3 -- Railway level 2-3 uses medium map arrow in supply map mode
NDefines_Graphics.NGraphics.RAILWAY_MAP_ARROW_THICK_LEVEL_THRESHOLD = 5 -- Railway level 4-5 uses thick map arrow in supply map mode
NDefines_Graphics.NGraphics.SUPPLY_TO_CONSUMERS_MAP_ARROW_TRANSPARENCY = 0.8
NDefines_Graphics.NGraphics.TUNNELBANA_TIMETABLE = { 9200, 12000 }			-- Frequency range in milliseconds for regular train service. Adjust this if changing speed to avoid LONGTRAIN
NDefines_Graphics.NGraphics.TRAIN_MAP_SPEED = 3.0							-- Trains will move at this relative speed. This has no gameplay implications. Changing this value (originally 4.0) may cause audio effects to lose sync with animation.
NDefines_Graphics.NGraphics.NAMES_GROUP_MAX_NAME_LIST_ENTRIES = 25	-- Max example name entries in ship and railway gun name list in production menu
NDefines_Graphics.NGraphics.RAILWAY_Y_OFFSET = 0.9							-- Railways are offset by this amount vertically from the map
NDefines_Graphics.NGraphics.RAILWAY_BRIDGE_Y_OFFSET = 0.6					-- Railway bridges are offset by this amount vertically from the map
NDefines_Graphics.NGraphics.RAILWAY_BRIDGE_WIDTH = 4.0						-- Railways will have straight segments of this length for regular bridges
NDefines_Graphics.NGraphics.RAILWAY_BRIDGE_LARGE_WIDTH = 4.5				-- Railways will have straight segments of this length for large bridges
NDefines_Graphics.NGraphics.RAILWAY_BRIDGE_GAP_WIDTH = 2.4					-- Railways will have gaps of this length for regular bridges
NDefines_Graphics.NGraphics.RAILWAY_BRIDGE_GAP_LARGE_WIDTH = 2.6			-- Railways will have gaps of this length for large bridges
NDefines_Graphics.NGraphics.RAILWAY_INTERSECT_DISTANCE_MULT = 3.0				-- For balancing the collision distance with painted arrows and railways.
NDefines_Graphics.NGraphics.RAILWAY_CAMERA_CUTOFF = 200.0 -- railways are cut off above this camera height
NDefines_Graphics.NGraphics.RAILWAY_CAMERA_CUTOFF_SPEED = 3.0 -- railways fade in/out speed
NDefines_Graphics.NGraphics.TEMPERATURE_MAP_MODE_COLORS = {
	-35.0, 	0.0, 0.0, 0.5, 1.0,
	-25.0, 	0.0, 0.0, 1.0, 1.0,
	-10.0, 	0.0, 0.7, 1.0, 1.0,
	0.0, 	0.0, 1.0, 0.45, 0.45,
	15.0,	1.0, 1.0, 0.0, 1.0,
	25.0,	1.0, 0.65, 0.0, 1.0,
	30.0,	1.0, 0.0, 0.0, 1.0,
	35.0,	0.5, 0.0, 0.0, 1.0,
}
NDefines_Graphics.NGraphics.RAILWAY_GUN_ASSIGNMENTS_MAP_MODE_COLORS = {
	0.0,	1.0, 0.0, 0.0, 1.0,
	0.25,	1.0, 0.65, 0.0, 1.0,
	0.75,	1.0, 1.0, 0.0, 1.0,
	1.0, 	0.0, 1.0, 0.45, 0.45,
}
NDefines_Graphics.NGraphics.SUPPLY_ICON_SWITCH = 200
NDefines_Graphics.NGraphics.SUPPLY_ICON_CUTOFF = 900.0               -- total supply icon cutoff distance for all
NDefines_Graphics.NGraphics.SUPPLY_ICON_UNUSED_CUTOFF = 400.0        -- where we stop showing unused nodes
NDefines_Graphics.NGraphics.SUPPLY_ICON_NUMBERS_CUTOFF = 400.0       -- where we stop showing numbers on hubs (ignored for selected and problem hubs)
NDefines_Graphics.NGraphics.SUPPLY_ICON_OK_CUTOFF = 750.0            -- where we stop showing nodes with no issues, e.g non-red
NDefines_Graphics.NGraphics.SUPPLY_ICON_DISCONNECTED_CUTOFF = 500.0  -- where we stop showing disconnected nodes
NDefines_Graphics.NGraphics.SUPPLY_ICON_END_CUTOFF = 200.0           -- where we stop showing line end icons
NDefines_Graphics.NGraphics.RAILWAY_ICON_CUTOFF = 900.0
NDefines_Graphics.NGraphics.SUPPLY_CONSUMER_ARROW_HEIGHT_TO_LEN = 0.1
NDefines_Graphics.NGraphics.SUPPLY_CONSUMER_ARROW_HEIGHT_MAX = 4.0
NDefines_Graphics.NGraphics.SUPPLY_UNIT_COUNTER_SHOW_THRESHOLD = 0.75  -- At what supply threshold will the normal crate be shown on unit counters
NDefines_Graphics.NGraphics.SUPPLY_UNIT_COUNTER_LOW_THRESHOLD = 0.50  -- At what supply threshold will the orange crate be shown on unit counters
NDefines_Graphics.NGraphics.SUPPLY_UNIT_COUNTER_VERY_LOW_THRESHOLD = 0.25  -- At what supply threshold will the red crate with ! will be shown on unit counters
NDefines_Graphics.NGraphics.DEFAULT_NUDGE_FLOATING_HARBOR_DIST = 7.0	-- Default distance of floating harbors from the coast in pixels, for nudger
NDefines_Graphics.NGraphics.RAILWAY_GUN_RANGE_INDICATOR_DEFAULT_COLOR = { 1.0, 1.0, 1.0, 1.0 }			-- On map circle indicating the railway gun bombardment range.

-- ------------------------------------------------------------------------------------------
-- UI & INTERFACE ICONS
-- Tags: Interface, UI, Equipment Designer, Tank Designer Icons, Leader Icons, Pixel Offset
-- ------------------------------------------------------------------------------------------
NDefines_Graphics.NInterface.GRIDBOX_ELEMENTS_INTERPOLATION_SPEED = 0.2
NDefines_Graphics.NInterface.EQUIPMENT_DESIGNER_SHOW_MODULE_FORBIDS_BASE_ROLE_ICON = 0 -- When selecting a module in the tank designer, for each role the module forbids a role icon will be displayed. If this is set to 0 no icon will be displayed if the main tank role is forbidden. If set to 1 the icon will be displayed as normal.
NDefines_Graphics.NInterface.ARMY_UNIT_LEADER_ICON_SPRITE_ID = 5
NDefines_Graphics.NInterface.NAVY_UNIT_LEADER_ICON_SPRITE_ID = 3
NDefines_Graphics.NInterface.POLITICAL_LEADER_ICON_SPRITE_ID = 13
NDefines_Graphics.NInterface.PIXEL_OFFSET = -3

-- ------------------------------------------------------------------------------------------
-- LEGACY / MALFORMED GRAPHICS PATHS (PRESERVED UNCHANGED)
-- Tags: Legacy, Old HFU, Preserved
-- ------------------------------------------------------------------------------------------
NDefines.NGraphics.COUNTRY_COLOR_SATURATION_MODIFIER = 0.9 -- 0.6
NDefines.NGraphics.COUNTRY_COLOR_BRIGHTNESS_MODIFIER = 0.9 -- 0.8
NDefines.NMapMode.SUPPLY_MAP_MODE_REACH_COLOR = {
	0.0,   0.45, 0.00, 0.20, 1.0, 		-- #990066 dark purple
	0.02,  0.35, 0.12, 0.45, 1.0, 		-- #332B85 dark purple blue
	0.12,  0.20, 0.15, 0.45, 1.0,		-- #0A2B99 dark blue
	0.2,   0.27, 0.27, 0.50, 1.0,		-- #215CA6 blue
	
	0.4,   0.15, 0.25, 0.40, 1.0,		-- #1C8FBF light blue
	0.6,   0.20, 0.42, 0.60, 1.0,		-- #40B5C2 teal
	0.8,   0.35, 0.50, 0.30, 1.0,		-- #78CCBA light teal
	1.0,   0.15, 0.54, 0.15, 1.0,		-- #99D199 light green
}
SUPPLY_MAP_MODE_STATUS_COLOR = {
	0.0,   0.9, 0.0, 0.0, 1.0,			-- #E60000 red
	0.7,   0.98, 0.4, 0.1, 1.0,			-- #FA661A orange
	1.0,   0.8, 0.64, 0.2, 1.0,			-- #CCA333 mustard
}

