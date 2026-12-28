DEF NUM_DEBUG_QUEST_MENU_OPTIONS EQU 10

PlayerHouse2F_MapScriptHeader:
	db 0 ; scene scripts

	db 2 ; callbacks
	callback MAPCALLBACK_NEWMAP, PlayerHouse2FInitializeRoom
	callback MAPCALLBACK_TILES, PlayerHouse2FSetSpawn

	db 27 ; warp events
	warp_event  9,  0, PLAYER_HOUSE_1F, 3
	warp_event  5, 10, SUNSET_BAY, 1
	warp_event  7, 10, DAYBREAK_VILLAGE, 1
	warp_event  9, 10, GLINT_CITY, 1
	warp_event 11, 10, STARGLOW_VALLEY, 1
	warp_event 13, 10, LAKE_ONWA, 1
	warp_event 15, 10, MT_ONWA_CLIFF, 1
	warp_event 19, 10, OLD_MANOR_EXTERIOR, 1
	warp_event  5, 14, EVENTIDE_VILLAGE, 1
	warp_event  7, 14, FLICKER_STATION, 1
	warp_event  9, 14, TWINKLE_TOWN, 1
	warp_event 11, 14, LUSTER_CITY_SHOPPING, 1
	warp_event 13, 14, SHIMMER_CITY, 1
	warp_event 15, 14, BRILLO_TOWN, 1
	warp_event 17, 14, DESERT_TEMPLE_1, 1
	warp_event 19, 14, RADIANT_TOWNSHIP, 1
	warp_event  5, 18, DUSK_TURNPIKE, 1
	warp_event  7, 18, CROSSROADS, 1
	warp_event  9, 18, KOMORE_VILLAGE, 6
	warp_event 11, 18, ROUTE_28, 1
	warp_event 13, 18, OBSCURA_CITY, 1
	warp_event 15, 18, UNDERWATER_TEMPLE_2, 9
	warp_event 17, 18, ROUTE_11_2, 2
	warp_event 19, 18, LUMINA_TOWN, 1
	warp_event  5, 22, NETT_BUILDING_TOP_FLOOR, 1
	warp_event  7, 22, BEACON_ATOLL, 1
	warp_event 19, 22, AUREOLE_TOWN, 1

	db 1 ; coord events
	xy_trigger 0, 10, 17, 0, SunbeamWarp, 0, 0

	db 29 ; bg events
	bg_event  4,  1, SIGNPOST_UP, PlayerHousePC
	bg_event  8,  0, SIGNPOST_IFSET, PlayersHousePoster
;	powergap
	bg_event  2, 10, SIGNPOST_READ, PlayerHouseDebugPoster
	bg_event  4, 10, SIGNPOST_JUMPTEXT, PlayerHouseSunset
	bg_event  6, 10, SIGNPOST_JUMPTEXT, PlayerHouseDaybreak
	bg_event  8, 10, SIGNPOST_JUMPTEXT, PlayerHouseGlint
	bg_event 10, 10, SIGNPOST_JUMPTEXT, PlayerHouseStarglow
	bg_event 12, 10, SIGNPOST_JUMPTEXT, PlayerHouseLakeOnwaR
	bg_event 14, 10, SIGNPOST_JUMPTEXT, PlayerHouseLakeOnwaL
	bg_event 16, 10, SIGNPOST_JUMPTEXT, PlayerHouseSunbeamIsland
	bg_event 18, 10, SIGNPOST_JUMPTEXT, PlayerHouseOldManor
	bg_event  4, 14, SIGNPOST_JUMPTEXT, PlayerHouseEventideVillage
	bg_event  6, 14, SIGNPOST_JUMPTEXT, PlayerHouseFlickerStation
	bg_event  8, 14, SIGNPOST_JUMPTEXT, PlayerHouseTwinkle
	bg_event 10, 14, SIGNPOST_JUMPTEXT, PlayerHouseLuster
	bg_event 12, 14, SIGNPOST_JUMPTEXT, PlayerHouseShimmer
	bg_event 14, 14, SIGNPOST_JUMPTEXT, PlayerHouseBrillo
	bg_event 16, 14, SIGNPOST_JUMPTEXT, PlayerHouseDesertTemple
	bg_event 18, 14, SIGNPOST_JUMPTEXT, PlayerHouseRadiant
	bg_event  4, 18, SIGNPOST_JUMPTEXT, PlayerHouseDusk
	bg_event  6, 18, SIGNPOST_JUMPTEXT, PlayerHouseCrossroads
	bg_event  8, 18, SIGNPOST_JUMPTEXT, PlayerHouseKomore
	bg_event 10, 18, SIGNPOST_JUMPTEXT, PlayerHouseBright
	bg_event 12, 18, SIGNPOST_JUMPTEXT, PlayerHouseObscura
	bg_event 14, 18, SIGNPOST_JUMPTEXT, PlayerHouseUnderwaterTemple
	bg_event 16, 18, SIGNPOST_JUMPTEXT, PlayerHouseRoute32
	bg_event 18, 18, SIGNPOST_JUMPTEXT, PlayerHouseLumina
	bg_event  4, 22, SIGNPOST_JUMPTEXT, PlayerHouseNett
	bg_event  6, 22, SIGNPOST_JUMPTEXT, PlayerHouseBeacon

	db 10 ; object events
	object_event  6,  2, SPRITE_CONSOLE, SPRITEMOVEDATA_DOLL, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, GameConsole, EVENT_KRISS_HOUSE_2F_CONSOLE
	object_event  6,  4, SPRITE_DOLL_1, SPRITEMOVEDATA_DOLL, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, Doll1, EVENT_KRISS_HOUSE_2F_DOLL_1
	object_event  7,  4, SPRITE_DOLL_2, SPRITEMOVEDATA_DOLL, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, Doll2, EVENT_KRISS_HOUSE_2F_DOLL_2
	object_event  3,  1, SPRITE_BIG_DOLL, SPRITEMOVEDATA_BIGDOLL, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, BigDoll, EVENT_KRISS_HOUSE_2F_BIG_DOLL
	object_event  2,  2, SPRITE_BIG_DOLL, SPRITEMOVEDATA_NO_RENDER, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, BigDoll, EVENT_KRISS_HOUSE_2F_BIG_DOLL
	object_event  3,  2, SPRITE_BIG_DOLL, SPRITEMOVEDATA_NO_RENDER, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, BigDoll, EVENT_KRISS_HOUSE_2F_BIG_DOLL
	object_event -5, -5, SPRITE_MUSEUM_STANDEE, SPRITEMOVEDATA_TILE_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event -5, -5, SPRITE_MINA_PAINTING, SPRITEMOVEDATA_TILE_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1
	itemball_event  7,  4, TAPE_PLAYER, 1, EVENT_GOT_TAPE_PLAYER
	itemball_event  2,  1, SKATEBOARD, 1, EVENT_GOT_SKATEBOARD
	

	const_def 1 ; object constants
	const PLAYERHOUSE2F_CONSOLE
	const PLAYERHOUSE2F_DOLL_1
	const PLAYERHOUSE2F_DOLL_2
	const PLAYERHOUSE2F_BIG_DOLL
	const PLAYERHOUSE2F_BIG_DOLL_DUMMY_1
	const PLAYERHOUSE2F_BIG_DOLL_DUMMY_2
	const PLAYERHOUSE2F_FRAME
	const PLAYERHOUSE2F_MINA_MON
	
PlayersHousePoster:
	dw EVENT_KRISS_ROOM_POSTER
	describedecoration 0
	
Doll1:
	describedecoration 1

Doll2:
	describedecoration 2

BigDoll:
	describedecoration 3
	
PlayerHouseDebugPoster:
	opentext
.return
	writetext PlayerHouseDebug2Text1
.page1
	loadmenu .PlayerHouseDebugMenuData
	verticalmenu
	iffalse .end
	if_equal $1, .Mons
	if_equal $2, .Items
	if_equal $3, .badges
	if_equal $4, .tms
	closewindow
.page2
	loadmenu .PlayerHouseDebugMenu2Data
	verticalmenu
	iffalse .end
	if_equal $1, .deco
	if_equal $2, .quests
	if_equal $3, .Sfx
	if_equal $4, .flags
	closewindow
.page3
	loadmenu .PlayerHouseDebugMenu3Data
	verticalmenu
	iffalse .end
	if_equal $1, .tourney
	if_equal $2, .island
	closewindow
	jump .page1
.Mons
	closewindow
.Mons2
	callasm PlayerRoomGiveMonAsm
	special Special_UpdatePalsInstant
	jump .return
.quests
	closewindow
	callasm QuestScrollingMenuAsm
	if_equal $1, .lighthouse
	if_equal $2, .mina
	if_equal $3, .boy
	if_equal $4, .girls
	if_equal $5, .pearl_1
	if_equal $6, .pearl_2
	if_equal $7, .ancient_ball
	if_equal $8, .bridge
	if_equal $9, .lumina
	if_equal $a, .nett_building
	closewindow
	jump .page2
.Items
	closewindow
	farwritetext StdBlankText
	callasm PlayerRoomItemIconTest
	special Special_UpdatePalsInstant
	setflag ENGINE_TRAINER_CARD
	setflag ENGINE_POKEDEX
	setflag ENGINE_PHONE_CARD
	setflag ENGINE_MAP_CARD
	setflag ENGINE_RADIO_CARD
	setflag ENGINE_BANK_CARD
;	setevent EVENT_RUNNING_SHOES
	setevent EVENT_BIKE_UPGRADED
	addcellnum PHONE_MOM
	addcellnum PHONE_SPRUCE
	addcellnum PHONE_WENDY
	addcellnum PHONE_AUTO
	setevent EVENT_MOM_GOT_POKEGEAR
	givecoins 10000
	givemoney $0, 100000
	setevent EVENT_KNOW_OLLIE
	setevent EVENT_KNOW_GRIND
	callasm FillPokedex
	special InitRoamMoltres
	callasm UnlockSongs
	jump .return
.badges
	closewindow
	writetext PlayerHouseDebug2BadgeText
	waitbutton
	setflag ENGINE_FIRSTBADGE
	setflag ENGINE_SECONDBADGE
	setflag ENGINE_THIRDBADGE
	setflag ENGINE_FOURTHBADGE
	setflag ENGINE_FIFTHBADGE
	setflag ENGINE_SIXTHBADGE
	setflag ENGINE_SEVENTHBADGE
	setflag ENGINE_EIGHTHBADGE
	setflag ENGINE_MET_STANLEY
	setflag ENGINE_MET_RODNEY
	setflag ENGINE_MET_WENDY
	setflag ENGINE_MET_CHARLIE
	setflag ENGINE_MET_POLLY
	setflag ENGINE_MET_LEILANI
	setflag ENGINE_MET_ROCKY
	setflag ENGINE_MET_DARCY
	domaptrigger FLICKER_STATION, 1
	jump .return
.tms
	closewindow
	writetext PlayerHouseDebug2TMText
	waitbutton
	setflag ENGINE_GOT_ROCK_SMASH
	setflag ENGINE_GOT_CUT
	setflag ENGINE_GOT_FLY
	setflag ENGINE_GOT_ROCK_CLIMB
	setflag ENGINE_GOT_SURF
	setflag ENGINE_GOT_WATERFALL
	setflag ENGINE_GOT_STRENGTH
	setflag ENGINE_GOT_DIVE
	givetmhm TM_WORK_UP_GROWTH
	givetmhm TM_HEADBUTT
	givetmhm TM_CURSE
	givetmhm TM_CALM_MIND
	givetmhm TM_CHARM
	givetmhm TM_TOXIC
	givetmhm TM_HAIL
	givetmhm TM_BULK_UP
	givetmhm TM_VENOSHOCK
	givetmhm TM_MUD_SLAP
	givetmhm TM_SUNNY_DAY
	givetmhm TM_TAUNT
	givetmhm TM_ICE_BEAM
	givetmhm TM_BLIZZARD
	givetmhm TM_HYPER_BEAM
	givetmhm TM_LIGHT_SCREEN
	givetmhm TM_PROTECT
	givetmhm TM_RAIN_DANCE
	givetmhm TM_GIGA_DRAIN
	givetmhm TM_SAFEGUARD
	givetmhm TM_BULLDOZE
	givetmhm TM_SOLAR_BEAM
	givetmhm TM_DESTINY_BOND
	givetmhm TM_THUNDERBOLT
	givetmhm TM_THUNDER
	givetmhm TM_EARTHQUAKE
	givetmhm TM_RETURN
	givetmhm TM_DIG
	givetmhm TM_PSYCHIC
	givetmhm TM_SHADOW_BALL
	givetmhm TM_METAL_CLAW
	givetmhm TM_DOUBLE_TEAM
	givetmhm TM_REFLECT
	givetmhm TM_SHOCK_WAVE
	givetmhm TM_FLAMETHROWER
	givetmhm TM_SLUDGE_BOMB
	givetmhm TM_SANDSTORM
	givetmhm TM_FIRE_BLAST
	givetmhm TM_POWER_GEM
	givetmhm TM_FAKE_OUT
	givetmhm TM_SUBSTITUTE
	givetmhm TM_ZAP_CANNON
	givetmhm TM_BRICK_BREAK
	givetmhm TM_REST
	givetmhm TM_ATTRACT
	givetmhm TM_WEATHER_BALL
	givetmhm TM_STEEL_WING
	givetmhm TM_SUPERPOWER
	givetmhm TM_DAZZLINGLEAM
	givetmhm TM_THUNDERPUNCH
	givetmhm TM_FIRE_PUNCH
	givetmhm TM_ICE_PUNCH
	givetmhm TM_ENERGY_BALL
	givetmhm TM_FALSE_SWIPE
	givetmhm TM_SCALD
	givetmhm TM_ROOST
	givetmhm TM_DARK_PULSE
	givetmhm TM_ENDURE
	givetmhm TM_DRAGON_PULSE
	givetmhm TM_DRAGON_CLAW
	givetmhm TM_WILL_O_WISP
	givetmhm TM_ACROBATICS
	givetmhm TM_STONE_EDGE
	givetmhm TM_SELFDESTRUCT
	givetmhm TM_FLAME_CHARGE
	givetmhm TM_X_SCISSOR
	givetmhm TM_RAPID_SPIN
	givetmhm TM_GIGA_IMPACT
	givetmhm TM_ANCIENTPOWER
	givetmhm TM_BULLET_SEED
	givetmhm TM_SIGNAL_BEAM
	givetmhm TM_SUCKER_PUNCH
	givetmhm TM_FLASH_CANNON
	givetmhm TM_HEX
	givetmhm TM_SAND_ATTACK_SMOKESCREEN_FLASH
	givetmhm HM_CUT
	givetmhm HM_FLY
	givetmhm HM_SURF
	givetmhm HM_STRENGTH
	givetmhm HM_DIVE
	givetmhm HM_ROCK_SMASH
	givetmhm HM_WATERFALL
	givetmhm HM_ROCK_CLIMB
	setflag ENGINE_FLYPOINT_HOME
	setflag ENGINE_FLYPOINT_SUNSET
	setflag ENGINE_FLYPOINT_DAYBREAK
	setflag ENGINE_FLYPOINT_GLINT
	setflag ENGINE_FLYPOINT_STARGLOW
	setflag ENGINE_FLYPOINT_LAKE_ONWA
	setflag ENGINE_FLYPOINT_SUNBEAM
	setflag ENGINE_FLYPOINT_EVENTIDE
	setflag ENGINE_FLYPOINT_FLICKER
	setflag ENGINE_FLYPOINT_TWINKLE
	setflag ENGINE_FLYPOINT_LUSTER
	setflag ENGINE_FLYPOINT_AIRPORT
	setflag ENGINE_FLYPOINT_SHIMMER
	setflag ENGINE_FLYPOINT_BRILLO
	setflag ENGINE_FLYPOINT_RADIANT
	setflag ENGINE_FLYPOINT_DUSK
	setflag ENGINE_FLYPOINT_CROSSROADS
	setflag ENGINE_FLYPOINT_KOMORE
	setflag ENGINE_FLYPOINT_BRIGHT
	setflag ENGINE_FLYPOINT_OBSCURA
	setflag ENGINE_FLYPOINT_LUMINA
	setevent EVENT_UNLOCKED_SOUTH_FLY_MAP
	setevent EVENT_UNLOCKED_KEYS_MAP
	setevent EVENT_CAN_GO_TO_SHIMMER
	jump .return
.deco
	closewindow
	writetext PlayerHouseDebug2DecoText
	waitbutton
	setevent EVENT_DECO_BED_1
	setevent EVENT_DECO_BED_2
	setevent EVENT_DECO_BED_3
	setevent EVENT_DECO_BED_4
	setevent EVENT_DECO_BED_5
	setevent EVENT_DECO_BED_6
	setevent EVENT_DECO_CARPET_1
	setevent EVENT_DECO_CARPET_2
	setevent EVENT_DECO_CARPET_3
	setevent EVENT_DECO_CARPET_4
	setevent EVENT_DECO_CARPET_5
	setevent EVENT_DECO_PLANT_1
	setevent EVENT_DECO_PLANT_2
	setevent EVENT_DECO_PLANT_3
	setevent EVENT_DECO_PLANT_4
	setevent EVENT_DECO_POSTER_1
	setevent EVENT_DECO_POSTER_2
	setevent EVENT_DECO_POSTER_3
	setevent EVENT_DECO_POSTER_4
	setevent EVENT_DECO_POSTER_5
	setevent EVENT_DECO_POSTER_6
	setevent EVENT_DECO_POSTER_7
	setevent EVENT_DECO_POSTER_8
	setevent EVENT_DECO_SMW
	setevent EVENT_DECO_F_ZERO
	setevent EVENT_DECO_ZELDA
	setevent EVENT_DECO_POCKY_ROCKY
	setevent EVENT_DECO_EARTHBOUND
	setevent EVENT_DECO_METROID
	setevent EVENT_DECO_KIRBY
	setevent EVENT_DECO_BIG_SNORLAX_DOLL
	setevent EVENT_DECO_BIG_LAPRAS_DOLL
	setevent EVENT_DECO_BIG_GYARADOS_DOLL
	setevent EVENT_DECO_BIG_MAMOSWINE_DOLL
	setevent EVENT_DECO_PIKACHU_DOLL
	setevent EVENT_DECO_EEVEE_DOLL
	setevent EVENT_DECO_CLEFAIRY_DOLL
	setevent EVENT_DECO_JIGGLYPUFF_DOLL
	setevent EVENT_DECO_MEOWTH_DOLL
	setevent EVENT_DECO_MINCCINO_DOLL
	setevent EVENT_DECO_MARILL_DOLL
	setevent EVENT_DECO_TEDDIURSA_DOLL
	setevent EVENT_DECO_COTTONEE_DOLL
	setevent EVENT_DECO_GROWLITHE_DOLL
	setevent EVENT_DECO_BUIZEL_DOLL
	setevent EVENT_DECO_DITTO_DOLL
	setevent EVENT_DECO_CORSOLA_DOLL
	setevent EVENT_DECO_GOLD_TROPHY
	setevent EVENT_DECO_SILVER_TROPHY
	
	setevent EVENT_DECO_BULBASAUR_DOLL
	setevent EVENT_DECO_CHARMANDER_DOLL
	setevent EVENT_DECO_SQUIRTLE_DOLL
	setevent EVENT_DECO_CHIKORITA_DOLL
	setevent EVENT_DECO_CYNDAQUIL_DOLL
	setevent EVENT_DECO_TOTODILE_DOLL
	setevent EVENT_DECO_TOGEPI_DOLL
	setevent EVENT_DECO_MAREEP_DOLL
	setevent EVENT_DECO_GIRAFARIG_DOLL
	setevent EVENT_DECO_DROWZEE_DOLL
	setevent EVENT_DECO_MUNCHLAX_DOLL
	setevent EVENT_DECO_BUNEARY_DOLL
	setevent EVENT_DECO_NIDOKING_DOLL
	setevent EVENT_DECO_LEDIAN_DOLL
	setevent EVENT_DECO_SPIRITOMB_DOLL
	setevent EVENT_DECO_DODUO_DOLL
	setevent EVENT_DECO_MILTANK_DOLL
	setevent EVENT_DECO_MARACTUS_DOLL
	setevent EVENT_DECO_SMEARGLE_DOLL
	setevent EVENT_DECO_SWABLU_DOLL
	setevent EVENT_DECO_CUBONE_DOLL
	setevent EVENT_DECO_WOOPER_DOLL
	setevent EVENT_DECO_SUNFLORA_DOLL
	setevent EVENT_DECO_SUDOWOODO_DOLL
	setevent EVENT_DECO_NATU_DOLL
	setevent EVENT_DECO_POSTER_9
	setevent EVENT_DECO_SHROOMISH_DOLL
	setevent EVENT_DECO_ELEKID_DOLL
	setevent EVENT_DECO_MAGBY_DOLL
	setevent EVENT_DECO_VOLCARONA_DOLL
	setevent EVENT_DECO_CURSOLA_DOLL
	setevent EVENT_DECO_ALL_STARTERS
	jump .return
.Sfx
	closewindow
	farwritetext StdBlankText
	callasm PlayerRoomSfxTest
	jump .return
.flags
	closewindow
	farwritetext StdBlankText
	callasm PlayerRoomEventFlagTest
	jump .return
.tourney
	closewindow
	farwritetext StdBlankText
	callasm DetermineTourneyBracket
	callasm DrawTourneyBracketRound1
	jump .return
.island
	closewindow
	farwritetext StdBlankText
	callasm FlyToIslandCutscene
	warp SUNBEAM_ISLAND, 8, 51
	end
	jump .return
.lighthouse
	closewindow
	writetext PlayerHouseDebug2LighthouseText
	waitbutton
	setevent EVENT_GOT_A_POKEMON_FROM_SPRUCE
	setevent EVENT_GOT_RIVAL_POKEDEX
	setevent EVENT_SAVED_SUNBEAM
	setevent EVENT_SPRUCE_CALLED_COME_TO_ISLAND
	setevent EVENT_TALKED_TO_MOM_IN_PERSON_ABOUT_ABNER
	setevent EVENT_CALLED_MOM_CANT_GET_ON_ISLAND
	setevent EVENT_MOM_CALLED_ABOUT_TEAM_SNARE
	setevent EVENT_SPRUCE_CALLED_ABOUT_BIRD
	setevent EVENT_CAN_PICK_UP_BIKE
	domaptrigger PLAYER_HOUSE_1F, $2
;	checkmapscene SUNSET_LIGHTHOUSE, $0
;	iffalse .return
;	domaptrigger SUNSET_LIGHTHOUSE, FERALIGATR	;colby picked totodile
	jump .return
.mina
	closewindow
	writetext PlayerHouseDebug2MinaText
	waitbutton
	domaptrigger ROUTE_6_SOUTH, $1
	clearevent EVENT_MINA_APARTMENT_EMPTY
	clearevent EVENT_ROUTE_6_MINA_GONE
	clearevent EVENT_ROUTE_11_MINA_GONE
	clearevent EVENT_RADIANT_FIELD_MINA_GONE
	clearevent EVENT_ROUTE_31_MINA_GONE
	clearevent EVENT_ROUTE_10_MINA_GONE
	setevent EVENT_MINA_QUEST_ACTIVATED
	jump .return
.boy
	closewindow
	writetext PlayerHouseDebug2BoyText
	waitbutton
	domaptrigger EVENTIDE_VILLAGE, $2
	setevent EVENT_SAVED_BIKESHOP_OWNERS_SON
	clearevent EVENT_HAVENT_SAVED_BIKESHOP_OWNERS_SON
	jump .return
.girls
	closewindow
	writetext PlayerHouseDebug2GirlsText
	waitbutton
	clearevent EVENT_RADIANT_GYM_ACTIVE
	setevent EVENT_RADIANT_GYM_INACTIVE
	setevent EVENT_SAVED_ALL_LOST_GIRLS
	setevent EVENT_ERIKA_OUTSIDE_ORPAHANGE
	setevent EVENT_CAN_GO_TO_DESERT
	jump .return
.pearl_1
	closewindow
	writetext PlayerHouseDebug2Pearl1Text
	waitbutton
	setevent EVENT_DESERT_TEMPLE_2_POKE_BALL
	giveitem BLACK_PEARL
	jump .return
.pearl_2
	closewindow
	writetext PlayerHouseDebug2Pearl2Text
	waitbutton
	setevent EVENT_DESERT_TEMPLE_2_POKE_BALL
	setevent EVENT_SHOWED_HILL_BLACK_PEARL
	clearevent EVENT_SNARE_AT_MUSEUM
	giveitem BLACK_PEARL
	jump .return
.ancient_ball
	closewindow
	writetext PlayerHouseDebug2AncientBallText
	waitbutton
	setevent EVENT_DESERT_TEMPLE_2_POKE_BALL
	setevent EVENT_SHOWED_HILL_BLACK_PEARL
	clearevent EVENT_SNARE_AT_MUSEUM
	giveitem ANCIENT_BALL
	jump .return
.bridge
	closewindow
	writetext PlayerHouseDebug2BridgeText
	waitbutton
	setevent EVENT_CROSSROADS_CUTSCENE_DONE
	setevent EVENT_ROUTE_11_BRIDGE_BUILT
	clearevent EVENT_ROUTE_11_BRIDGE_NOT_BUILT
	jump .return
.lumina
	closewindow
	writetext PlayerHouseDebug2LuminaText
	waitbutton
	clearevent EVENT_LUMINA_ELDERS_HOUSE_ELDER_GONE
	clearevent EVENT_LUMINA_ELDERS_HOUSE_DARCY_GONE
	setevent EVENT_LUMINA_ELDERS_HOUSE_ELDER_GONE_2
	setevent EVENT_LUMINA_ELDERS_HOUSE_DARCY_GONE_2
	setevent EVENT_LUMINA_TOWN_UNDER_ATTACK
	domaptrigger LUMINA_GYM, $1
	jump .return
.nett_building
	closewindow
	writetext PlayerHouseDebug2NettBuildingText
	waitbutton
	setevent EVENT_LUMINA_GYM_CUTSCENE
	setevent EVENT_NETT_BUILDING_DUNGEON
	setevent EVENT_NETT_ELEVATOR_BROKEN
	setevent EVENT_NETT_OFFICER_MOVED
	setevent EVENT_NETT_OFFICE_ELI_GONE
	domaptrigger NETT_BUILDING_TOP_FLOOR, $3
	jump .return
.end
	closetext
	end
	
.PlayerHouseDebugMenuData:
	db $40 ; flags
	db 00, 00 ; start coords
	db 11, 19 ; end coords
	dw .MenuData2PlayerHouseDebug
	db 1 ; default option
; 0x48e04

.MenuData2PlayerHouseDebug:
	db $a0 ; flags
	db 5 ; items
	db "#MON@"
	db "ITEMS@"
	db "BADGES@"
	db "TMs/HMs@"
	db "PAGE 2@"
	
.PlayerHouseDebugMenu2Data:
	db $40 ; flags
	db 00, 00 ; start coords
	db 11, 19 ; end coords
	dw .MenuData2PlayerHouseDebug2
	db 1 ; default option
; 0x48e04

.MenuData2PlayerHouseDebug2:
	db $a0 ; flags
	db 5 ; items
	db "DECORATIONS@"
	db "QUESTS@"
	db "SFX TEST@"
	db "EVENT FLAGS@"
	db "PAGE 3@"
	
.PlayerHouseDebugMenu3Data:
	db $40 ; flags
	db 00, 00 ; start coords
	db 11, 19 ; end coords
	dw .MenuData2PlayerHouseDebug3
	db 1 ; default option
; 0x48e04

.MenuData2PlayerHouseDebug3:
	db $a0 ; flags
	db 3 ; items
	db "TOURNEY TEST@"
	db "ISLAND TEST@"
	db "PAGE 1@"
	
PlayerHouseDebug2BadgeText:
	text "Obtained all"
	line "BADGES."
	done
	
PlayerHouseDebug2TMText:
	text "Obtained all"
	line "TMs and HMs."
	done
	
PlayerHouseDebug2DecoText:
	text "Obtained all"
	line "DECORATIONS."
	done
	
PlayerHouseDebug2LighthouseText:
	text "LIGHTHOUSE in"
	line "postgame state."
	done
	
PlayerHouseDebug2MinaText:
	text "MINA quest"
	line "started."
	done
	
PlayerHouseDebug2BoyText:
	text "EVENTIDE VILLAGE"
	line "boy found."
	done
	
PlayerHouseDebug2GirlsText:
	text "RADIANT TOWN"
	line "girls rescued."
	done
	
PlayerHouseDebug2Pearl1Text:
	text "BLACK PEARL"
	line "collected from"
	cont "DESERT TEMPLE."
	done
	
PlayerHouseDebug2Pearl2Text:
	text "BLACK PEARL"
	line "shown to PROF."
	cont "HILL."
	done
	
PlayerHouseDebug2AncientBallText:
	text "ANCIENT BALL"
	line "collected from"
	cont "UNDERWATER TEMPLE."
	done
	
PlayerHouseDebug2BridgeText:
	text "ROUTE 11 bridge"
	line "built."
	done
	
PlayerHouseDebug2LuminaText:
	text "DRAGON SHRINE"
	line "under attack."
	done
	
PlayerHouseDebug2NettBuildingText:
	text "NETT BUILDING"
	line "dungeon."
	done
	
PlayerRoomEventFlagTest:
	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a
	farcall _LoadHexFont
	xor a
	ld [wTempMonHPEV], a
	ld [wTempMonAtkEV], a
	ld [wTempMonDefEV], a
	ld [wTempMonSpdEV], a
	ld [wMenuCursorX], a
	ld [wPlaceBallsX], a
	ld de, wTempMonHPEV
.loop
	call JoyTextDelay
	ld hl, hJoyPressed
	ld a, [hl]
	and SELECT
	jp nz, .select
	ld a, [hl]
	and A_BUTTON
	jp nz, .A
	ld a, [hl]
	and B_BUTTON
	jp nz, .end
	ld hl, hJoyLast
	ld a, [hl]
	and D_LEFT
	jr nz, .left
	ld a, [hl]
	and D_RIGHT
	jr nz, .right
	ld a, [hl]
	and D_UP
	jr nz, .up
	ld a, [hl]
	and D_DOWN
	jr nz, .down
	push de
	hlcoord 1, 14
	ld a, [wPlaceBallsX]
	cp 0
	jr nz, .clear_string
	ld de, .PlayerRoomEventFlagTestSetString
	jr .got_string
.clear_string
	ld de, .PlayerRoomEventFlagTestClearString
.got_string
	call PlaceString
	hlcoord 1, 16
	ld de, .PlayerRoomEventFlagTestSwapString
	call PlaceString
	call .load_flag
	jr c, .X
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, c
	and a
	hlcoord 17, 14
	jr z, .flag_not_set
	ld a, "!"
	ld [hl], a
	pop de
	jr .draw_numbers
.flag_not_set
	ld a, "…"
	ld [hl], a
	pop de
	jr .draw_numbers
.X
	hlcoord 17, 14
	ld a, "X"
	ld [hl], a
	pop de
	jr .draw_numbers
.left
	ld a, [wMenuCursorX]
	cp 0
	jr z, .draw_numbers
	dec a
	ld [wMenuCursorX], a
	ld h, d
	ld l, e
	dec hl
	ld d, h
	ld e, l
	jr .draw_numbers
.right
	ld a, [wMenuCursorX]
	cp 3
	jr z, .draw_numbers
	inc a
	ld [wMenuCursorX], a
	ld h, d
	ld l, e
	inc hl
	ld d, h
	ld e, l
	jr .draw_numbers
.up
	ld h, d
	ld l, e
	ld a, [hl]
	inc a
	and $f
	ld [hl], a
	jr .draw_numbers
.down
	ld h, d
	ld l, e
	ld a, [hl]
	dec a
	and $f
	ld [hl], a
.draw_numbers
	push de
	
	hlcoord 12, 13
	ld a, [wMenuCursorX]
	cp 3
	jr z, .cursor_3
	cp 2
	jr z, .cursor_2
	cp 1
	jr z, .cursor_1
	ld a, $f8
	ld [hli], a
	ld bc, 3
	ld a, " "
	call ByteFill
	jr .done_cursor
.cursor_1
	ld a, " "
	ld [hli], a
	ld a, $f8
	ld [hli], a
	ld bc, 2
	ld a, " "
	call ByteFill
	jr .done_cursor
.cursor_2
	ld bc, 2
	ld a, " "
	call ByteFill
	ld a, $f8
	ld [hli], a
	ld a, " "
	ld [hl], a
	jr .done_cursor
.cursor_3
	ld bc, 3
	ld a, " "
	call ByteFill
	ld a, $f8
	ld [hl], a
	
.done_cursor
	hlcoord 12, 14
	ld de, wTempMonHPEV
	ld a, [de]
	call .place_tile
	hlcoord 13, 14
	ld de, wTempMonAtkEV
	ld a, [de]
	call .place_tile
	hlcoord 14, 14
	ld de, wTempMonDefEV
	ld a, [de]
	call .place_tile
	hlcoord 15, 14
	ld de, wTempMonSpdEV
	ld a, [de]
	call .place_tile
	
	pop de
	jp .loop
	
.place_tile
	and $f
	add $e0
	ld [hl], a
	ret
.select
	ld a, [wPlaceBallsX]
	inc a
	and 1
	ld [wPlaceBallsX], a
	jp .loop
.A
	push de
	call .load_flag
	jr c, .invalid
	ld a, [wPlaceBallsX]
	cp 0
	jr nz, .clear
;.set
	ld b, SET_FLAG
	call EventFlagAction
	ld d, 0
	ld e, SFX_TALLY
	call PlaySFX
	pop de
	jp .loop
.clear
	ld b, RESET_FLAG
	call EventFlagAction
	ld d, 0
	ld e, SFX_WALL_OPEN
	call PlaySFX
	pop de
	jp .loop
.invalid
	ld d, 0
	ld e, SFX_WRONG
	call PlaySFX
	pop de
	jp .loop
.load_flag
	ld a, [wTempMonHPEV]
	sla a
	sla a
	sla a
	sla a
	ld d, a
	ld a, [wTempMonAtkEV]
	add d
	ld d, a
	
	ld a, [wTempMonDefEV]
	sla a
	sla a
	sla a
	sla a
	ld e, a
	ld a, [wTempMonSpdEV]
	add e
	ld e, a
	
	ld hl, NUM_EVENTS
    ld a, h
    cp d
    jr nz, .high_done
    ld a, l
	dec a
    cp e

.high_done:
    ret c

    xor a
	ret
	
.end
	pop af
	ldh [hInMenu], a
	call LoadStandardFont
	ret
.PlayerRoomEventFlagTestSetString
	db "A: SET  @"
.PlayerRoomEventFlagTestClearString
	db "A: CLEAR@"
.PlayerRoomEventFlagTestSwapString
	db "SELECT: SWAP@"
	
PlayerRoomGiveMonAsm:
	call HideSprites
	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a
	xor a
	ld [wPlaceBallsX], a
	ld [wMenuCursorY], a
	ld [wGiveMonForceAbility], a
	hlcoord 0, 0
	lb bc, 16, 18
	call TextBox
	call Load1bppFont
	call Load1bppFrame
	ld a, ABILITY_1
	ld [wGiveMonForceAbility], a
	ld a, 1
	ld [wCurPartySpecies], a
	ld [wSkipAskNickname], a
	ld a, 1
	ld [wCurForm], a
	ld a, 1
	ld [wCurPartyLevel], a
	ld a, NO_ITEM
	ld [wCurItem], a	
	jp .drawmenu
.loop
	ld a, [wPlaceBallsX]
	inc a
	ld [wPlaceBallsX], a
	call JoyTextDelay
	ld hl, hJoyPressed
	ld a, [hl]
	and A_BUTTON
	jp nz, .obtain
	ld a, [hl]
	and B_BUTTON
	jp nz, .end
	ld hl, hJoyLast
	ld a, [hl]
	and D_RIGHT
	jr nz, .right
	ld a, [hl]
	and D_LEFT
	jr nz, .left
	ld a, [hl]
	and D_UP
	jr nz, .up
	ld a, [hl]
	and D_DOWN
	jr nz, .down
	jp .drawmenu
.up
	ld a, [wMenuCursorY]
	cp 0
	jr z, .loop
	dec a
	ld [wMenuCursorY], a
	jr .loop
.down
	ld a, [wMenuCursorY]
	cp 3
	jr z, .loop
	inc a
	ld [wMenuCursorY], a
	jr .loop
.right
	ld a, [wMenuCursorY]
	cp 1
	jr z, .right_lvl
	cp 2
	jr z, .right_ability
	cp 3
	jr z, .right_form
;.right_mon
	ld a, [wCurPartySpecies]
	inc a
	cp 0
	jr nz, .right_mon_finish
	inc a
.right_mon_finish
	ld [wCurPartySpecies], a
	jr .loop
.right_lvl
	ld a, [wCurPartyLevel]
	inc a
	ld [wCurPartyLevel], a
	jr .loop
.right_ability
	ld a, [wGiveMonForceAbility]
	cp $60
	jr z, .right_ability_loop
	add $20
	jr .right_ability_finish
.right_ability_loop
	ld a, $20
.right_ability_finish
	ld [wGiveMonForceAbility], a
	jp .loop
.right_form
	ld a, [wCurForm]
	inc a
	ld [wCurForm], a
	jp .loop
.left
	ld a, [wMenuCursorY]
	cp 1
	jr z, .left_lvl
	cp 2
	jr z, .left_ability
	cp 3
	jr z, .left_form
;.left_mon
	ld a, [wCurPartySpecies]
	dec a
	cp 0
	jr nz, .left_mon_finish
	dec a
.left_mon_finish
	ld [wCurPartySpecies], a
	jp .loop
.left_lvl
	ld a, [wCurPartyLevel]
	dec a
	ld [wCurPartyLevel], a
	jp .loop
.left_ability
	ld a, [wGiveMonForceAbility]
	cp $20
	jr z, .left_ability_loop
	sub $20
	jr .left_ability_finish
.left_ability_loop
	ld a, $60
.left_ability_finish
	ld [wGiveMonForceAbility], a
	jp .loop
.left_form
	ld a, [wCurForm]
	dec a
	ld [wCurForm], a
	jp .loop
.obtain
	ld d, 0
	ld e, SFX_LEVEL_UP
	call PlaySFX
	ld a, 1
	ld [wSkipAskNickname], a
	ld a, NO_ITEM
	ld [wCurItem], a
	ld a, 0
	and a
	ld b, a
	farcall GivePoke
.drawmenu
	push hl
	hlcoord 3, 2
	ld de, .PlayerRoomGiveMonMonString
	call PlaceString
	hlcoord 3, 4
	ld de, .PlayerRoomGiveMonLevelString
	call PlaceString
	hlcoord 3, 6
	ld de, .PlayerRoomGiveMonAbilityString
	call PlaceString
	hlcoord 3, 8
	ld de, .PlayerRoomGiveMonFormString
	call PlaceString
	hlcoord 3, 2
	ld a, [wMenuCursorY]
	cp 0
	jr z, .done_cursor_loop
	ld e, a
.cursor_loop_outer
	ld a, 40
.cursor_loop_inner
	inc hl
	dec a
	cp 0
	jr nz, .cursor_loop_inner
	ld a, e
	cp 0
	dec e
	jr nz, .cursor_loop_outer
.done_cursor_loop
	ld [hl], "▶"
	pop hl
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	ld [wd265], a
	farcall LoadDebugMonIcon
	hlcoord 9, 2
	ld de, .ClearTextString
	call PlaceString
	call GetPokemonName
	hlcoord 9, 2
	call PlaceString
	hlcoord 9, 4
	lb bc, PRINTNUM_LEADINGZEROS | 1, 3
	ld de, wCurPartyLevel
	call PrintNum
	
	ld a, [wGiveMonForceAbility]
	sra a
	sra a
	sra a
	sra a
	sra a
	ld [wSkipAskNickname], a
	hlcoord 13, 6
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	ld de, wSkipAskNickname
	call PrintNum
	
	hlcoord 10, 8
	lb bc, PRINTNUM_LEADINGZEROS | 1, 3
	ld de, wCurForm
	call PrintNum
	call BGMapAnchorTopLeft
	ld hl, .SpriteData
	ld a, [wPlaceBallsX]
	and 4
	cp 2
	jr c, .got_sprite_frame
	ld hl, .SpriteData2
.got_sprite_frame
	bcpixel 3, 2
;copy oam
	ld de, wSprites
	ld a, [hli]
.loop2
	push af
	ld a, [hli]
	add b
	ld [de], a
	inc de
	ld a, [hli]
	add c
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	pop af
	dec a
	jr nz, .loop2
	jp .loop
.SpriteData:
	db 4
	dsprite 0, 4, 0, 0, $68, $0
	dsprite 0, 4, 1, 0, $69, $0
	dsprite 1, 4, 0, 0, $6a, $0
	dsprite 1, 4, 1, 0, $6b, $0
	
.SpriteData2:
	db 4
	dsprite 0, 4, 0, 0, $6c, $0
	dsprite 0, 4, 1, 0, $6d, $0
	dsprite 1, 4, 0, 0, $6e, $0
	dsprite 1, 4, 1, 0, $6f, $0
.ClearTextString
	db "          @"
.PlayerRoomGiveMonMonString
	db " MON:@"
.PlayerRoomGiveMonLevelString
	db " LVL:@"
.PlayerRoomGiveMonAbilityString
	db " ABILITY:@"
.PlayerRoomGiveMonFormString
	db " FORM:@"
.end
	call LoadStandardFont
	call LoadFontsExtra
	ld b, BANK(StdBlankText)
	ld hl, StdBlankText
	call MapTextbox
	xor a
	ld [wCurItem], a
	ld [wPlaceBallsX], a
	ld [wGiveMonForceAbility], a
	ld [wSkipAskNickname], a
	pop af
	ldh [hInMenu], a
	call RefreshScreen
	ret
	
PlayerRoomItemIconTest:
	call Load1bppFont
	call Load1bppFrame
	farcall _LoadHexFont
	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a
	ld [wCurItem], a
	ld [wItemQuantityChangeBuffer], a
	
	
	xor a
	ld [wPlaceBallsX], a	
	jp .drawicon
.loop
	call JoyTextDelay
	ld hl, hJoyReleased
	ld a, [hl]
	and SELECT
	jp nz, .drawicon
	ld hl, hJoyPressed
	ld a, [hl]
	and SELECT
	jp nz, .drawicon
	ld a, [hl]
	and A_BUTTON
	jr nz, .obtain
	ld a, [hl]
	and B_BUTTON
	jr nz, .end
	ld hl, hJoyLast
	ld a, [hl]
	and D_RIGHT
	jr nz, .right
	ld a, [hl]
	and D_LEFT
	jr nz, .left
	ld a, [hl]
	and D_UP
	jr nz, .up
	ld a, [hl]
	and D_DOWN
	jr nz, .down
	jr .loop
.obtain
	ld hl, wNumItems
	call ReceiveItem
	ld d, 0
	ld e, SFX_LEVEL_UP
	call PlaySFX
	jr .loop
.end
	ld b, BANK(StdBlankText)
	ld hl, StdBlankText
	call MapTextbox
	xor a
	ld [wCurItem], a
	ld [wPlaceBallsX], a
	pop af
	ldh [hInMenu], a
	call LoadStandardFont
	call LoadFontsExtra
	ret
.right
	ld a, [wCurItem]
	add 10
	ld [wCurItem], a
	jr .drawicon
.left
	ld a, [wCurItem]
	sub 10
	ld [wCurItem], a
	jr .drawicon
.up
	ld hl, hJoyDown
	ld a, [hl]
	and SELECT
	jr z, .up_cont
	ld a, [wItemQuantityChangeBuffer]
	inc a
	ld [wItemQuantityChangeBuffer], a
	jr .drawicon
.up_cont
	ld a, [wCurItem]
	inc a
	ld [wCurItem], a
	jr .drawicon
.down
	ld hl, hJoyDown
	ld a, [hl]
	and SELECT
	jr z, .down_cont
	ld a, [wItemQuantityChangeBuffer]
	dec a
	ld [wItemQuantityChangeBuffer], a
	jr .drawicon
.down_cont
	ld a, [wCurItem]
	dec a
	ld [wCurItem], a
;fallthrough
.drawicon
	call .item_bounds
	call .amount_bounds
	hlcoord 1, 14
	ld de, .ClearTextString
	call PlaceString
	hlcoord 1, 16
	ld de, PlayerRoomItemIconTestString
	call PlaceString
	ld hl, hJoyDown
	ld a, [hl]
	and SELECT
	jr z, .name
	hlcoord 6, 14
	ld a, "×"
	ld [hl], a
	hlcoord 7, 14
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	ld de, wItemQuantityChangeBuffer
	call PrintNum
	jr .done_name
.name
	ld a, [wCurItem]
	ld [wNamedObjectIndexBuffer], a
	call GetItemName
	hlcoord 6, 14
	call PlaceString
.done_name
	call .drawnumbers
	ld a, 7
	ld [wPlaceBallsX], a
	farcall GetItemIconTiles
	ld hl, .SpriteData
	bcpixel 15, 3
;copy oam
	ld de, wSprites + 16
	ld a, [hli]
.loop2
	push af
	ld a, [hli]
	add b
	ld [de], a
	inc de
	ld a, [hli]
	add c
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	pop af
	dec a
	jr nz, .loop2
	jp .loop
.drawnumbers
	hlcoord 12, 12
	lb bc, PRINTNUM_LEADINGZEROS | 1, 3
	ld de, wNamedObjectIndexBuffer
	call PrintNum
	
	hlcoord 16, 12
	ld de, wNamedObjectIndexBuffer
	inc hl
	ld a, [de]
	call .place_tile
	ld a, [de]
	swap a
.place_tile
	and $f
	add $e0
	ld [hld], a
	ret
.item_bounds
	ld a, [wCurItem]
	cp 0
	jr z, .set_item_one
	cp $ff
	ret nz
	ld a, 1
	ld [wCurItem], a
	ret
.set_item_one
	ld a, $fe
	ld [wCurItem], a
	ret
	
.amount_bounds
	ld a, [wItemQuantityChangeBuffer]
	cp 100
	jr nc, .set_amount_one
	cp 0
	ret nz
.set_amount_99
	ld a, 99
	ld [wItemQuantityChangeBuffer], a
	ret
.set_amount_one
	ld a, 1
	ld [wItemQuantityChangeBuffer], a
	ret
	
.SpriteData:
	db 4
	dsprite 0, 4, 0, 0, $68, $7
	dsprite 0, 4, 1, 0, $69, $7
	dsprite 1, 4, 0, 0, $6a, $7
	dsprite 1, 4, 1, 0, $6b, $7
.ClearTextString:
	db "↑  ↓             @"
	
PlayerRoomItemIconTestString:
	db "A:Get   SEL:Amount@"
	
PlayerRoomSfxTest:
	call WaitSFX
	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a
	ld de, MUSIC_NONE
	call PlayMusic
	
	farcall _LoadHexFont
	
	xor a
	ld [wPlaceBallsX], a
	hlcoord 0, 12
	lb bc, 4, 18
	call TextBox
	hlcoord 1, 14
	ld de, PlayerRoomSfxTestString
	call PlaceString
	hlcoord 1, 16
	ld de, PlayerRoomSfxTestString2
	call PlaceString
	jp .drawnumbers
.loop
	call JoyTextDelay
	ld hl, hJoyPressed
	ld a, [hl]
	and B_BUTTON
	jr nz, .end
	ld a, [hl]
	and A_BUTTON
	jr nz, .A
	ld hl, hJoyLast
	ld a, [hl]
	and D_RIGHT
	jr nz, .right
	ld a, [hl]
	and D_LEFT
	jr nz, .left
	ld a, [hl]
	and D_UP
	jr nz, .up
	ld a, [hl]
	and D_DOWN
	jr nz, .down
	jr .loop
.end
	farcall _LoadStandardFont
	ld a, [wMapMusic]
	ld e, a
	ld d, 0
	call PlayMusic
	xor a
	ld [wPlaceBallsX], a
	pop af
	ldh [hInMenu], a
	ret
.A
	jr .playsound
;	farcall CheckSFX
;	jr nc, .playsound
	ld de, MUSIC_NONE
	call PlayMusic
	jr .loop
.playsound
;kill old sound
	xor a
	ld [wChannel5Flags], a
	ld [wChannel6Flags], a
	ld [wChannel7Flags], a
	ld [wChannel8Flags], a
;play new sound
	ld d, a
	ld a, [wPlaceBallsX]
	ld e, a
	call PlaySFX
	jr .loop
.right
	ld a, [wPlaceBallsX]
	add 10
	ld [wPlaceBallsX], a
	cp NUM_SFX
	jr c, .drawnumbers
	xor a
	ld [wPlaceBallsX], a
	jr .drawnumbers
.left
	ld a, [wPlaceBallsX]
	sub 10
	ld [wPlaceBallsX], a
	cp NUM_SFX
	jr c, .drawnumbers
	ld a, NUM_SFX
	ld [wPlaceBallsX], a
	jr .drawnumbers
.up
	ld a, [wPlaceBallsX]
	inc a
	ld [wPlaceBallsX], a
	dec a
	cp NUM_SFX
	jr c, .drawnumbers
	xor a
	ld [wPlaceBallsX], a
	jr .drawnumbers
.down
	ld a, [wPlaceBallsX]
	dec a
	ld [wPlaceBallsX], a
	cp NUM_SFX
	jr c, .drawnumbers
	ld a, NUM_SFX
	ld [wPlaceBallsX], a
;fallthrough
.drawnumbers
	hlcoord 15, 14
	ld de, wPlaceBallsX
	inc hl
;	inc hl
;	inc hl
	ld a, [de]
	call .place_tile
	ld a, [de]
	swap a
	call .place_tile
	jp .loop
.place_tile
	and $f
	add $e0
	ld [hld], a
	ret
	
PlayerRoomSfxTestString:
	db "A:Play/Stop ↑    ↓@"
	
PlayerRoomSfxTestString2:
	db "B:Quit            @"
	
PlayerHouseDebug2Text1:
	text "DEBUG POSTER"
	done

FillPokedex:
	ld hl, wPokedexSeen
	call .Fill
	ld hl, wPokedexCaught
.Fill:
	ld a, %11111111
	ld bc, 31 ; 001-248
	call ByteFill
	ld [hl], %00111111 ; 249-254
	ret
	
UnlockSongs:
	ld hl, wUnlockedSongs
	ld a, %11111111
	ld bc, 31 ; 001-248
	call ByteFill
	ld [hl], %00111111 ; 249-254
	ld a, NUM_TAPE_PLAYER_SONGS
	ld hl, TAPE_FLAGS_START
.loop
	ld [wCurBattleMon], a
	xor a
	ld c, a
	inc hl
	ld e, l
	ld d, h
	ld b, SET_FLAG
	push hl
	call EventFlagAction
	pop hl
	ld a, [wCurBattleMon]
	dec a
	cp -1
	jr nz, .loop
	ret
	
PlayerHouseDebugText1:
	text  "#MON?"
	done
	
PlayerHouseDebugText2:
	text "KEY ITEMS?"
	done
	
PlayerHouseDebugText3:
	text "BADGES?"
	done
	
PlayerHouseDebugText4:
	text "TMs and HMs?"
	done
	
PlayerHouseDebugText5:
	text "DONE"
	done
	
PlayerHouseDebugText6:
	text "ITEMS?"
	done
	
PlayerHouseSunset:
	text "SUNSET BAY"
	done
	
PlayerHouseDaybreak:
	text "DAYBREAK VILLAGE"
	done
	
PlayerHouseGlint:
	text "GLINT CITY"
	done
	
PlayerHouseStarglow:
	text "STARGLOW VALLEY"
	done
	
PlayerHouseLakeOnwaR:
	text "LAKE ONWA"
	done
	
PlayerHouseLakeOnwaL:
	text "MT. ONWA CLIFF"
	done
	
PlayerHouseSunbeamIsland:
	text "SUNBEAM ISLAND"
	done
	
PlayerHouseOldManor:
	text "OLD MANOR"
	done
	
PlayerHouseEventideVillage:
	text "EVENTIDE VILLAGE"
	done
	
PlayerHouseFlickerStation:
	text "FLICKER STATION"
	done
	
PlayerHouseTwinkle:
	text "TWINKLE TOWN"
	done
	
PlayerHouseLuster:
	text "LUSTER CITY"
	done
	
PlayerHouseShimmer:
	text "PORT SHIMMER"
	done
	
PlayerHouseBrillo:
	text "PUEBLO BRILLO"
	done
	
PlayerHouseDesertTemple:
	text "DESERT TEMPLE"
	done
	
PlayerHouseRadiant:
	text "RADIANT TOWN"
	done
	
PlayerHouseDusk:
	text "DUSK TURNPIKE"
	done
	
PlayerHouseCrossroads:
	text "CROSSROADS"
	done
	
PlayerHouseKomore:
	text "KOMORE VILLAGE"
	done
	
PlayerHouseBright:
	text "BRIGHTBURG"
	done
	
PlayerHouseObscura:
	text "OBSCURA CITY"
	done
	
PlayerHouseUnderwaterTemple:
	text "UNDERWATER TEMPLE"
	done
	
PlayerHouseRoute32:
	text "ROUTE 11 BRIDGE"
	done
	
PlayerHouseLumina:
	text "LUMINA TOWN"
	done
	
PlayerHouseNett:
	text "NETT BUILDING"
	line "TOP FLOOR"
	done
	
PlayerHouseBeacon:
	text "BEACON ATOLL"
	done
	
PlayerHouse2FInitializeRoom:
	checkevent EVENT_INITIALIZED_EVENTS
	iftrue .SkipInizialization
	callasm InitializePlayerStartingConsole
	special ToggleDecorationsVisibility
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8
	callasm SetHuntersThicketBalls
	addcellnum PHONE_MOM
	readvar VAR_PLAYER_GENDER
	if_equal CORY, .cory
	if_equal CORA, .cora
	if_equal PIPPI, .pippi
.cory
	setevent EVENT_PLAYER_IS_MALE
	clearevent EVENT_PLAYER_IS_FEMALE
	setevent EVENT_PLAYER_IS_CORY
	clearevent EVENT_PLAYER_IS_CORA
	clearevent EVENT_PLAYER_IS_PIPPI
	clearevent EVENT_PLAYER_IS_RED
	clearevent EVENT_PLAYER_IS_LEAF
	clearevent EVENT_PLAYER_IS_GOLD
	clearevent EVENT_PLAYER_IS_KRIS
	variablesprite SPRITE_PLAYER_CUTSCENE, SPRITE_CORY_NPC
	jump .done
.cora
	clearevent EVENT_PLAYER_IS_MALE
	setevent EVENT_PLAYER_IS_FEMALE
	clearevent EVENT_PLAYER_IS_CORY
	setevent EVENT_PLAYER_IS_CORA
	clearevent EVENT_PLAYER_IS_PIPPI
	clearevent EVENT_PLAYER_IS_RED
	clearevent EVENT_PLAYER_IS_LEAF
	clearevent EVENT_PLAYER_IS_GOLD
	clearevent EVENT_PLAYER_IS_KRIS
	variablesprite SPRITE_PLAYER_CUTSCENE, SPRITE_CORA_NPC
	jump .done
.pippi
	clearevent EVENT_PLAYER_IS_MALE
	setevent EVENT_PLAYER_IS_FEMALE
	clearevent EVENT_PLAYER_IS_CORY
	clearevent EVENT_PLAYER_IS_CORA
	setevent EVENT_PLAYER_IS_PIPPI
	clearevent EVENT_PLAYER_IS_RED
	clearevent EVENT_PLAYER_IS_LEAF
	clearevent EVENT_PLAYER_IS_GOLD
	clearevent EVENT_PLAYER_IS_KRIS
	variablesprite SPRITE_PLAYER_CUTSCENE, SPRITE_PIPPI_NPC
	jump .done
.red
	setevent EVENT_PLAYER_IS_MALE
	clearevent EVENT_PLAYER_IS_FEMALE
	clearevent EVENT_PLAYER_IS_CORY
	clearevent EVENT_PLAYER_IS_CORA
	clearevent EVENT_PLAYER_IS_PIPPI
	setevent EVENT_PLAYER_IS_RED
	clearevent EVENT_PLAYER_IS_LEAF
	clearevent EVENT_PLAYER_IS_GOLD
	clearevent EVENT_PLAYER_IS_KRIS
	variablesprite SPRITE_PLAYER_CUTSCENE, SPRITE_RED_NPC
	jump .done
.leaf
	clearevent EVENT_PLAYER_IS_MALE
	setevent EVENT_PLAYER_IS_FEMALE
	clearevent EVENT_PLAYER_IS_CORY
	clearevent EVENT_PLAYER_IS_CORA
	clearevent EVENT_PLAYER_IS_PIPPI
	clearevent EVENT_PLAYER_IS_RED
	setevent EVENT_PLAYER_IS_LEAF
	clearevent EVENT_PLAYER_IS_GOLD
	clearevent EVENT_PLAYER_IS_KRIS
	variablesprite SPRITE_PLAYER_CUTSCENE, SPRITE_LEAF_NPC
	jump .done
.gold
	setevent EVENT_PLAYER_IS_MALE
	clearevent EVENT_PLAYER_IS_FEMALE
	clearevent EVENT_PLAYER_IS_CORY
	clearevent EVENT_PLAYER_IS_CORA
	clearevent EVENT_PLAYER_IS_PIPPI
	clearevent EVENT_PLAYER_IS_RED
	clearevent EVENT_PLAYER_IS_LEAF
	setevent EVENT_PLAYER_IS_GOLD
	clearevent EVENT_PLAYER_IS_KRIS
	variablesprite SPRITE_PLAYER_CUTSCENE, SPRITE_GOLD_NPC
	jump .done
.kris
	clearevent EVENT_PLAYER_IS_MALE
	setevent EVENT_PLAYER_IS_FEMALE
	clearevent EVENT_PLAYER_IS_CORY
	clearevent EVENT_PLAYER_IS_CORA
	clearevent EVENT_PLAYER_IS_PIPPI
	clearevent EVENT_PLAYER_IS_RED
	clearevent EVENT_PLAYER_IS_LEAF
	clearevent EVENT_PLAYER_IS_GOLD
	setevent EVENT_PLAYER_IS_KRIS
	variablesprite SPRITE_PLAYER_CUTSCENE, SPRITE_KRIS_NPC
.done
	jumpstd initializeevents
	return

.SkipInizialization:
	special ToggleDecorationsVisibility
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8
	return
	
InitializePlayerStartingConsole:
	ld a, [wPlayerInitialPalette]
	push af
	ld e, a
	ld d, 0
	ld hl, ConsoleEvents
	add hl, de
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld d, a
	pop af
	add $1e
	ld [wConsole], a
	ld b, SET_FLAG
	call EventFlagAction
	ret
	
	
ConsoleEvents:
	dw EVENT_DECO_SMW
	dw EVENT_DECO_F_ZERO
	dw EVENT_DECO_ZELDA
	dw EVENT_DECO_POCKY_ROCKY
	dw EVENT_DECO_EARTHBOUND
	dw EVENT_DECO_METROID
	dw EVENT_DECO_KIRBY

PlayerHouse2FSetSpawn:
	special ToggleMaptileDecorations
	callasm PlayerHouseCheckPosterAsm
	ifnotequal 1, .done_poster
	moveperson PLAYERHOUSE2F_FRAME, 8, 0
	moveperson PLAYERHOUSE2F_MINA_MON, 8, 0
.done_poster
	checkdebugmode
	iffalse .skip_debug
	changeblock $2, $6, $23
.skip_debug
	return

PlayerHouseCheckPosterAsm:
	ld a, [wPoster]
	cp DECO_MINAS_PAINTING
	jr z, .yes
	xor a
	ld [wScriptVar], a
	ret
.yes
	ld a, 1
	ld [wScriptVar], a
	ret

QuestScrollingMenuAsm:
	ld a, [wLostGirls]
	push af
	xor a
	ld [wScriptVar], a
	ld a, NUM_DEBUG_QUEST_MENU_OPTIONS
	ld [wLostGirls], a
	call LoadStandardMenuDataHeader
	ld hl, QuestScrollingMenuDataHeader
	call CopyMenuDataHeader
	call InitScrollingMenu
	call UpdateSprites
	xor a
	ld [wMenuScrollPosition], a
	call ScrollingMenu
;	call CloseWindow
	ld a, [wMenuJoypad]
	cp B_BUTTON
	jr z, .cancel
	ld a, [wScrollingMenuCursorPosition]
	inc a
	ld [wScriptVar], a
	xor a
	ld [wPlaceBallsX], a
	pop af
	ld [wLostGirls], a
	ret

.cancel
	xor a
	ld [wPlaceBallsX], a
	pop af
	ld [wLostGirls], a
	scf
	ret
	
QuestScrollingMenuDataHeader: ; 0x13550
	db $40 ; flags
	db 01, 01 ; start coords
	db 10, 18 ; end coords
	dw QuestScrollingMenuDataHeader2
	db 1 ; default option
; 0x13558

QuestScrollingMenuDataHeader2: ; 0x13558
	db $10 ; flags
	db 4, 0 ; rows, columns
	db 1 ; horizontal spacing
	dbw 0, wLostGirls
	dba GetQuestScrollingMenuStrings
	dba NULL
	dba NULL
	
GetQuestScrollingMenuStrings:
	ld a, 1
	ld [wPlaceBallsX], a
	ld a, [wLostGirls]
	ld c, a
	ld a, [wScrollingMenuCursorPosition]
	cp c
	jr nz, .placestring
	call .placestring
	xor a
	ld [wPlaceBallsX], a
	ret
.placestring
	push de
	call GetString
	ld d, h
	ld e, l
	pop hl
	jp PlaceString

GetString: ; 13575
	push de
	ld e, a
	ld d, 0
	ld hl, QuestStrings
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop de
	ret
	
QuestStrings:
	dw .Lighthouse
	dw .Mina
	dw .Boy
	dw .Girls
	dw .BlackPearl1
	dw .BlackPearl2
	dw .AncientBall
	dw .Route11Bridge
	dw .LuminaTown
	dw .NettBuilding
	dw .Back
	
.Lighthouse:		db "LIGHTHOUSE@"
.Mina:				db "ACTIVATE MINA@"
.Boy:				db "RESCUE BOY@"
.Girls:				db "RESCUE GIRLS@"
.BlackPearl1:		db "BLACK PEARL 1@"
.BlackPearl2:		db "BLACK PEARL 2@"
.AncientBall:		db "ANCIENT BALL@"
.Route11Bridge:		db "ROUTE 11 BRIDGE@"
.LuminaTown:		db "LUMINA TOWN@"
.NettBuilding:		db "NETT BUILDING@"
.Back:				db "BACK@"

	
GameConsole:
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue .turnoff
	writetext GameConsoleText_AskTurnOnSnes
	yesorno
	iffalse .no
	writetext GameConsoleText_TurnOnSnes
	waitbutton
	closetext
	callasm GameConsoleSetMapMusic
	playmusic MUSIC_NONE
	pause 2
	callasm GetGameConsoleMusic
	pause 20
	opentext
	callasm GetGameConsoleText
	waitbutton
	closetext
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	callasm GameConsoleForceTapePlayerOffAsm
	end
.turnoff
	callasm GetGameConsoleText
	buttonsound
	farwritetext StdBlankText
	pause 6
	writetext GameConsoleText_AskTurnOff
	yesorno
	iffalse .no
	writetext GameConsoleText_TurnOffSnes
	waitbutton
	closetext
	pause 4
	callasm GameConsoleRestoreMapMusic
	playmapmusic
	clearevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	end
.no
	farwritetext BetterNotText
	waitbutton
	closetext
	end
	
GetGameConsoleMusic:
	ld hl, GameConsoleMusic
	ld a, [wConsole]
	sub $1d
.loop
	dec a
	cp 0
	inc hl
	jr nz, .loop
	ld e, [hl]
	ld d, 0
	jp PlayMusic
	
GetGameConsoleText:
	ld hl, GameConsoleText
	ld a, [wConsole]
	sub $1d
.loop2
	dec a
	cp 0
	inc hl
	inc hl
	jr nz, .loop2
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp BattleTextBox
	
GameConsoleMusic:
	db -1
	db MUSIC_SNES_SMW
	db MUSIC_SNES_FZERO
	db MUSIC_SNES_ZELDA
	db MUSIC_NONE		;MUSIC_SNES_POCKY_ROCKY
	db MUSIC_SNES_EARTHBOUND
	db MUSIC_SNES_METROID
	db MUSIC_SNES_KIRBY
	
GameConsoleText:
	dw -1
	dw GameConsoleText_SMW
	dw GameConsoleText_FZero
	dw GameConsoleText_Zelda
	dw GameConsoleText_PockyRocky
	dw GameConsoleText_Earthbound
	dw GameConsoleText_Metroid
	dw GameConsoleText_Kirby
	
GameConsoleForceTapePlayerOffAsm:
	xor a
	ld [wTapePlayerActive], a
	ret
	
GameConsoleSetMapMusic:
	xor a
	ld [wMapMusic], a
	ret

GameConsoleRestoreMapMusic:
	ld a, MUSIC_SUNSET_BAY
	ld [wMapMusic], a
	ret

PlayerHousePC:
;	jumptext PlayerHousePCText
	opentext
	special Special_PlayerHousePC
	iftrue .Warp
	endtext
.Warp:
	warp NONE, 0, 0
	end
	
SunbeamWarp:
	domaptrigger SUNBEAM_ISLAND, $0
	warp SUNBEAM_ISLAND, 8, 51
	end
	
GameConsoleText_AskTurnOnSnes:
	text "It's an SNES."
	
	para "Turn it on?"
	done
	
GameConsoleText_TurnOnSnes:
	text "<PLAYER> turned"
	line "on the SNES!"
	done
	
GameConsoleText_TurnOffSnes:
	text "<PLAYER> turned"
	line "off the SNES!"
	done
	
GameConsoleText_SMW:
	text "A man wearing"
	line "overalls is riding"
	cont "a green dinosaur."
	done
	
GameConsoleText_FZero:
	text "A blue machine"
	line "speeds down the"
	cont "track with a cool"
	cont "3D effect!"
	done
	
GameConsoleText_Zelda:
	text "A kid in a green"
	line "hat swings a sword"
	cont "at a chicken."
	done
	
GameConsoleText_PockyRocky:
	text "A shrine maiden"
	line "and a tanuki throw"
	cont "cards at ghosts."
	done
	
GameConsoleText_Earthbound:
	text "Three boys and a"
	line "girl are hanging"
	cont "out at a hotel."
	done
	
GameConsoleText_Metroid:
	text "An intergalactic"
	line "bounty hunter is"
	cont "recounting her"
	cont "past adventures."
	done
	
GameConsoleText_Kirby:
	text "A Pink Puff is"
	line "eating everything"
	cont "in its path."
	done
	
GameConsoleText_AskTurnOff:
	text "Turn off the SNES?"
	done

PlayerHousePCText:
	text "Your PC."
	
	para "It has a cool"
	line "desktop background"
	cont "you picked out"
	cont "yourself!"
	done
	
SetHuntersThicketBalls:
	ld a, 5
	call RandomRange
	inc a
	ld [wHuntersDisguise], a
	ret
