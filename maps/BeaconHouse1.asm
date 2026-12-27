BeaconHouse1_MapScriptHeader:
	db 0 ; scene scripts

	db 0 ; callbacks

	db 2 ; warp events
	warp_event 2, 7, BEACON_ATOLL, 3
	warp_event 3, 7, BEACON_ATOLL, 3

	db 0 ; coord events

	db 0 ; bg events

	db 1 ; object events
	object_event  2,  3, SPRITE_COOL_DUDE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, BeaconHouse1NPC, -1

BeaconHouse1NPC:
	faceplayer
	opentext
	checkevent EVENT_GOT_METRONOME
	iftrue .gotbarb
	writetext BeaconHouse1NPCText1
	waitbutton
	verbosegiveitem METRONOME_I
	iffalse .NoRoom
.gotbarb
	writetext BeaconHouse1NPCText2
	waitbutton
	closetext
	setevent EVENT_GOT_METRONOME
	end
.NoRoom
	writetext BeaconHouse1NPCText3
	waitbutton
	closetext
	end
	
BeaconHouse1NPCText1:
	text "Tick. <WAIT_M>Tock.<WAIT_M>"
	line "Tick. <WAIT_M>Tock."
	
	para "Is it really time"
	line "for the tourney"
	cont "again already?"
	
	para "Tick. <WAIT_M>Tock.<WAIT_M>"
	line "Tick. <WAIT_M>Tock."
	
	para "Five years gone,"
	line "just like that…"
	
	para "Tick. <WAIT_M>Tock.<WAIT_M>"
	line "Tick. <WAIT_M>Tock."
	
	para "Time ticking away!<WAIT_S>"
	line "Can you hear it?"
	
	para "…<WAIT_L>Oh wait, that's"
	line "just my METRONOME."
	
	para "Here you take it."
	done
	
BeaconHouse1NPCText2:
	text "Now the ticking"
	line "is your problem."
	
	para "Tick. <WAIT_M>Tock.<WAIT_M>"
	line "Tick. <WAIT_M>Tock."
	
	para "I can still"
	line "hear it!"
	done
	
BeaconHouse1NPCText3:
	text "Oh!"
	
	para "You seem to be"
	line "carrying too much!"
	
	para "Oh well!"
	done
