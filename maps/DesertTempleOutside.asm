DesertTempleOutside_MapScriptHeader:
	db 3 ; scene scripts
	scene_script Route18NorthTrigger0
	scene_script Route18NorthTrigger1
	scene_script Route18NorthTrigger2

	db 1 ; callbacks
	callback MAPCALLBACK_TILES, DesertTempleOutsideCallback

	db 2 ; warp events
	warp_event 16,  9, DESERT_TEMPLE_1, 1
	warp_event 17,  9, DESERT_TEMPLE_1, 2

	db 26 ; coord events
	coord_event  4, 16, 0, DesertWastelandReset
	coord_event  4, 15, 0, DesertWastelandReset
	coord_event 23, 24, 0, DesertWastelandReset
	coord_event 24, 23, 0, DesertWastelandReset
	coord_event 25, 22, 0, DesertWastelandReset
	coord_event 26, 21, 0, DesertWastelandReset
	coord_event 27, 20, 0, DesertWastelandReset
	coord_event 28, 19, 0, DesertWastelandReset
	coord_event 28, 18, 0, DesertWastelandReset
	coord_event 28, 17, 0, DesertWastelandReset
	coord_event 28, 16, 0, DesertWastelandReset
	coord_event 28, 15, 0, DesertWastelandReset
	coord_event 28, 14, 0, DesertWastelandReset
	coord_event 28, 13, 0, DesertWastelandReset
	coord_event  9, 24, 0, DesertWastelandReset
	coord_event  8, 23, 0, DesertWastelandReset
	coord_event  7, 22, 0, DesertWastelandReset
	coord_event  6, 21, 0, DesertWastelandReset
	coord_event  5, 20, 0, DesertWastelandReset
	coord_event  4, 19, 0, DesertWastelandReset
	coord_event  4, 18, 0, DesertWastelandReset
	coord_event  4, 17, 0, DesertWastelandReset
	coord_event  4, 14, 0, DesertWastelandReset
	coord_event 28, 12, 0, DesertWastelandReset
	coord_event 22, 25, 0, DesertWastelandReset
	coord_event 10, 25, 0, DesertWastelandReset

	db 0 ; bg events

	db 0 ; object events
	
DesertTempleOutsideCallback:
	checkevent EVENT_SANDSTORM_HAPPENING
	iffalse .end
	dotrigger $2
.end
	return
