Route33Underwater_MapScriptHeader:
	db 0 ; scene scripts

	db 1 ; callbacks
	callback MAPCALLBACK_TILES, Route14_15UnderwaterCallback

	db 28 ; warp events
	warp_event 58, 30, BOREAL_ISLET, 1
	warp_event 59, 30, BOREAL_ISLET, 2
	warp_event 58, 31, BOREAL_ISLET, 3
	warp_event 59, 31, BOREAL_ISLET, 4
	warp_event 40, 42, TEMPEST_ISLET, 1
	warp_event 41, 42, TEMPEST_ISLET, 2
	warp_event 40, 43, TEMPEST_ISLET, 3
	warp_event 41, 43, TEMPEST_ISLET, 4
	warp_event  4,  4, EMBER_ISLET, 1
	warp_event  5,  4, EMBER_ISLET, 2
	warp_event  4,  5, EMBER_ISLET, 3
	warp_event  5,  5, EMBER_ISLET, 4
	warp_event 36,  9, ROUTE_33, 1
	warp_event 37,  9, ROUTE_33, 2
	warp_event 35, 10, ROUTE_33, 3
	warp_event 36, 10, ROUTE_33, 4
	warp_event 37, 10, ROUTE_33, 5
	warp_event 38, 10, ROUTE_33, 6
	warp_event 35, 11, ROUTE_33, 7
	warp_event 36, 11, ROUTE_33, 8
	warp_event 37, 11, ROUTE_33, 9
	warp_event 38, 11, ROUTE_33, 10
	warp_event 36, 12, ROUTE_33, 11
	warp_event 37, 12, ROUTE_33, 12
	warp_event 60,  4, ROUTE_33, 14
	warp_event 61,  4, ROUTE_33, 15
	warp_event 60,  5, ROUTE_33, 16
	warp_event 61,  5, ROUTE_33, 17

	db 0 ; coord events

	db 0 ; bg events

	db 2 ; object events
	object_event -5, -5, SPRITE_PLANK_BRIDGE_2, SPRITEMOVEDATA_BAGGAGE, 1, 1, -1, -1, (1 << 3) | PAL_OW_TEAL, PERSONTYPE_SCRIPT, 0, -1, EVENT_HIDE_OW_OBJECTS_TEAL
	object_event -5, -5, SPRITE_PLANK_BRIDGE_2, SPRITEMOVEDATA_BAGGAGE, 1, 1, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, -1, EVENT_HIDE_OW_OBJECTS_PURPLE
	itemball_event 35, 28, CORAL_SHARD, 1, EVENT_ROUTE_33_UNDERWATER_ITEM_1
	itemball_event 18, 29, PEARL, 1, EVENT_ROUTE_33_UNDERWATER_ITEM_2
	itemball_event 17, 41, PEARL, 1, EVENT_ROUTE_33_UNDERWATER_ITEM_3
	itemball_event 61, 40, BIG_PEARL, 1, EVENT_ROUTE_33_UNDERWATER_ITEM_4

	