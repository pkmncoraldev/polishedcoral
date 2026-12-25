LusterApartment3_2F_MapScriptHeader:
	db 0 ; scene scripts

	db 0 ; callbacks

	db 1 ; warp events
	warp_def 1, 1, 3, LUSTER_APARTMENT_3_1F

	db 0 ; coord events

	db 0 ; bg events

	db 1 ; object events
	person_event SPRITE_GENTLEMAN,  5,  2, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, LusterApartment3_2F_NPC, -1
	
LusterApartment3_2F_NPC:
	faceplayer
	opentext
	checkevent EVENT_GOT_POISON_BARB
	iftrue .gotbarb
	writetext LusterApartment3_2F_NPC_Text1
	waitbutton
	verbosegiveitem POISON_BARB
	iffalse .NoRoom
.gotbarb
	writetext LusterApartment3_2F_NPC_Text2
	waitbutton
	closetext
	setevent EVENT_GOT_POISON_BARB
	end
.NoRoom
	writetext LusterApartment3_2F_NPC_Text3
	waitbutton
	closetext
	end

	jumptextfaceplayer LusterApartment3_2F_NPC_Text
	
LusterApartment3_2F_NPC_Text1:
	text "Not only do #-"
	line "MON hide in the"
	cont "trash,"
	
	para "but people throw"
	line "out some of the"
	cont "best stuff, too!"
	
	para "Hey, <WAIT_S>don't look at"
	line "me like that!"
	
	para "See for"
	line "yourself!"
	done

LusterApartment3_2F_NPC_Text2:
	text "That will boost"
	line "the power of"
	cont "POISON-type"
	cont "moves."
	
	para "You may not find"
	line "something like"
	cont "that out there,"
	
	para "but there's tons"
	line "of other good"
	cont "stuff!"
	done

LusterApartment3_2F_NPC_Text3:
	text "Oh!"
	
	para "You seem to be"
	line "carrying too much!"
	
	para "Oh well!"
	done
