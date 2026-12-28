GlintApartmentRight1F_MapScriptHeader:
	db 0 ; scene scripts

	db 0 ; callbacks

	db 3 ; warp events
	warp_def 7, 2, 6, GLINT_CITY
	warp_def 7, 3, 6, GLINT_CITY
	warp_def 1, 6, 1, GLINT_APARTMENT_RIGHT_2F

	db 0 ; coord events

	db 1 ; bg events
	signpost  2,  0, SIGNPOST_READ, GlintApt21FAndrePoster

	db 4 ; object events
	person_event SPRITE_POKEFAN_M, 3, 4, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, GlintApt21FNpc1, -1
	person_event SPRITE_MATRON, 3, 1, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_PINK, PERSONTYPE_SCRIPT, 0, GlintApt21FNpc2, -1
	person_event SPRITE_CHILD, 4, 6, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, GlintApt21FNpc3, -1
	person_event SPRITE_ANDRE, 2, 0, SPRITEMOVEDATA_TILE_UP, 1, 1, -1, -1, (1 << 3) | PAL_OW_SILVER, PERSONTYPE_SCRIPT, 0, GlintApt21FAndrePoster, -1

	const_def 1 ; object constants
	const GLINT_APT21F_NPC1
	const GLINT_APT21F_NPC2
	const GLINT_APT21F_NPC3

GlintApt21FNpc1:
	jumptextfaceplayer GlintApt21FNpc1Text
	
GlintApt21FNpc2:
	jumptextfaceplayer GlintApt21FNpc2Text
	
GlintApt21FNpc3:
	jumptextfaceplayer GlintApt21FNpc3Text
	
GlintApt21FAndrePoster:
	refreshscreen $0
	trainerpic ANDRE
	waitbutton
	closepokepic
	opentext
	writetext GlintApt21FAndrePosterText2
	waitbutton
	endtext
	
GlintApt21FAndrePosterText2:
	text "“#MON LEAGUE"
	line "CHAMPION: ANDRE”"
	done
	
GlintApt21FNpc1Text:
	text "No one's heard from"
	line "ANDRE in years."
	
	para "Not since the last"
	line "#MON LEAGUE"
	cont "TOURNAMENT."
	
	para "I'll bet he's out"
	line "there training in"
	cont "the mountains!"
	done
	
GlintApt21FNpc2Text:
	text "Have you heard of"
	line "ANDRE?"
	
	para "He was the last"
	line "#MON LEAGUE"
	cont "CHAMPION."
	
	para "Our son is totally"
	line "obsessed with him."
	
	para "He even hung a"
	line "poster on the wall"
	cont "over there."
	
	para "See for yourself."
	done
	
GlintApt21FNpc3Text:
	text "When I grow up,"
	line "I wanna be just"
	cont "like ANDRE!"
	
	para "He's so cool and"
	line "mysterious!"
	done
	