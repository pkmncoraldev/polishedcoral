BeaconPokeCenter_MapScriptHeader:
	db 0 ; scene scripts

	db 0 ; callbacks

	db 2 ; warp events
	warp_event  5,  7, BEACON_ATOLL, 1
	warp_event  6,  7, BEACON_ATOLL, 1

	db 0 ; coord events

	db 0 ; bg events

	db 4 ; object events
	pc_nurse_event  5, 1
	pc_chansey_event  6, 1
	person_event SPRITE_GENTLEMAN,  6, 9, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, BeaconPokeCenterNPC1, -1
	person_event SPRITE_COOLTRAINER_F,  4, 3, SPRITEMOVEDATA_WANDER, 1, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, BeaconPokeCenterNPC2, -1
	
BeaconPokeCenterNPC1:
	jumptextfaceplayer BeaconPokeCenterNPC1Text
	
BeaconPokeCenterNPC1Text:
	text "There's no #MON"
	line "CENTER at the"
	cont "#MON LEAGUE."
	
	para "If you're going to"
	line "compete, you'd"
	cont "better heal here!"
	done
	
BeaconPokeCenterNPC2:
	jumptextfaceplayer BeaconPokeCenterNPC2Text
	
BeaconPokeCenterNPC2Text:
	text "There's an old"
	line "hermit who lives"
	cont "out on ROUTE 33."
	
	para "He's always going"
	line "on about these"
	cont "three powerful"
	cont "#MON."
	done
