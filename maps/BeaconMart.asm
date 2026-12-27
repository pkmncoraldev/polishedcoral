BeaconMart_MapScriptHeader:
	db 0 ; scene scripts

	db 0 ; callbacks

	db 2 ; warp events
	warp_event  2,  7, BEACON_ATOLL, 2
	warp_event  3,  7, BEACON_ATOLL, 2

	db 0 ; coord events

	db 0 ; bg events

	db 3 ; object events
	mart_clerk_event  1,  3, MARTTYPE_STANDARD, MART_BEACON
	person_event SPRITE_ROCKER, 6, 7, SPRITEMOVEDATA_WANDER, 1, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, BeaconMartNPC1, -1
	person_event SPRITE_POKEFAN_F, 2, 6, SPRITEMOVEDATA_WANDER, 1, 0, -1, -1, (1 << 3) | PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, BeaconMartNPC2, -1
	
BeaconMartNPC1:
	jumptextfaceplayer BeaconMartNPC1Text
	
BeaconMartNPC1Text:
	text "This place has the"
	line "best selection of"
	cont "items I've seen!"
	
	para "I should stock up!"
	done
	
BeaconMartNPC2:
	jumptextfaceplayer BeaconMartNPC2Text
	
BeaconMartNPC2Text:
	text "I wonder how a"
	line "#MART on an"
	cont "island stays so"
	cont "well stocked."
	done
