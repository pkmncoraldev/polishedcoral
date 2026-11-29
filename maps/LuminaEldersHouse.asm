LuminaEldersHouse_MapScriptHeader:
	db 4 ; scene scripts
	scene_script LuminaEldersHouseTrigger0
	scene_script LuminaEldersHouseTrigger1
	scene_script LuminaEldersHouseTrigger2
	scene_script LuminaEldersHouseTrigger3

	db 0 ; callbacks

	db 2 ; warp events
	warp_def 6, 3, 4, LUMINA_TOWN
	warp_def 6, 2, 4, LUMINA_TOWN

	db 0 ; coord events

	db 0 ; bg events

	db 4 ; object events
	person_event SPRITE_ELDER,  4,  5, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, LuminaEldersHouseElder, EVENT_LUMINA_ELDERS_HOUSE_ELDER_GONE
	person_event SPRITE_DARCY,  4,  6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, LuminaEldersHouseDarcy, EVENT_LUMINA_ELDERS_HOUSE_DARCY_GONE
	person_event SPRITE_ELDER,  4,  5, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, LuminaEldersHouseElder2, EVENT_LUMINA_ELDERS_HOUSE_ELDER_GONE_2
	person_event SPRITE_DARCY,  3,  2, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, LuminaEldersHouseDarcy2, EVENT_LUMINA_ELDERS_HOUSE_DARCY_GONE_2
	
	
LuminaEldersHouseTrigger1:
	priorityjump LuminaEldersHouseScene
	end
LuminaEldersHouseTrigger0:
LuminaEldersHouseTrigger2:
LuminaEldersHouseTrigger3:
	end
	
LuminaEldersHouseElder2:
	faceplayer
	checkevent EVENT_DRAGON_SHRINE_DONE
	iftrue .shrine_done
	opentext TEXTBOX_UNKNOWN
	writetext LuminaEldersHouseElder2Text
	waitbutton
	closetext
	end
.shrine_done
	opentext TEXTBOX_ELDER
	checkevent EVENT_MUSIC_DRAGON_SHRINE
	iftrue .got_tape
	writetext LuminaEldersHouseElder2Text3
	waitbutton
	callasm GiveDragonShrineTapeAsm
	iffalse .no_player
	setevent EVENT_MUSIC_DRAGON_SHRINE
	changetextboxspeaker
	writetext LuminaEldersHouseElderTapeText1
	playsound SFX_ITEM
	waitsfx
	writetext LuminaEldersHouseElderTapeText2
	buttonsound
	writetext LuminaEldersHouseElderTapeText3
	waitbutton
	changetextboxspeaker TEXTBOX_ELDER
.got_tape
	writetext LuminaEldersHouseElder2Text2
	waitbutton
	endtext
.no_player
	writetext LuminaEldersHouseElderNoPlayerText
	waitbutton
	endtext
	
GiveDragonShrineTapeAsm:
	ld de, EVENT_GOT_TAPE_PLAYER
	farcall CheckEventFlag
	jr z, .no_player
	ld a, MUSIC_DRAGON_SHRINE
	ld c, a
	ld hl, wUnlockedSongs
	ld b, SET_FLAG
	ld d, 0
	predef FlagPredef
	ld a, $1
	ld [wScriptVar], a
	ret
	
.no_player
	xor a
	ld [wScriptVar], a
	ret
	
LuminaEldersHouseElder2Text:
	text "Hello."
	
	para "Welcome to my"
	line "home."
	
	para "Can I help you?"
	done
	
LuminaEldersHouseElder2Text2:
	text "Despite how things"
	line "turned out, you"
	cont "performed quite"
	cont "admirably."
	
	para "One hasty choice"
	line "was all it took"
	cont "to cause this"
	cont "tragedy…"
	
	para "Please don't let"
	line "what happened"
	cont "ruin your #MON"
	cont "LEAGUE ambitions."
	done
	
LuminaEldersHouseElder2Text3:
	text "Ah, <PLAYER>."
	
	para "I never thanked"
	line "you for your help"
	cont "at the shrine."
	
	para "Take this."
	done
	
LuminaEldersHouseElderTapeText1:
	text "<PLAYER> received"
	line "AUDIO CASSETTE 69!"
	done
	
LuminaEldersHouseElderTapeText2:
	text "“DRAGON SHRINE”"
	line "is written on the"
	cont "label."
	done

LuminaEldersHouseElderTapeText3:
	text "<PLAYER> put the"
	line "CASSETTE in the"
	cont "TAPE PLAYER."
	done
	
LuminaEldersHouseElderNoPlayerText:
	text "You don't have a"
	line "TAPE PLAYER?"
	
	para "Come back when"
	line "you do!"
	done
	
LuminaEldersHouseDarcy2:
	faceplayer
	opentext TEXTBOX_DARCY
	writetext LuminaEldersHouseDarcy2Text
	waitbutton
	closetext
	end
	
LuminaEldersHouseDarcy2Text:
	text "What could that"
	line "thief be up to?"
	
	para "You'd better find"
	line "out!"
	done
	
LuminaEldersHouseScene:
	priority 2, HIGH_PRIORITY
	applyonemovement 2, turn_step_left
	opentext TEXTBOX_DARCY
	writetext LuminaEldersHouseSceneDarcyText1
	waitbutton
	closetext
	pause 15
	playsound SFX_PAY_DAY
	spriteface 2, DOWN
	showemote EMOTE_SHOCK, 2, 15
	opentext TEXTBOX_DARCY
	writetext LuminaEldersHouseSceneDarcyText2
	waitbutton
	closetext
	applymovement PLAYER, Movement_LuminaEldersHouse1
	applyonemovement 2, turn_step_left
	opentext TEXTBOX_DARCY
	checkevent EVENT_PLAYER_IS_CORA
	iftrue .girl
	checkevent EVENT_PLAYER_IS_PIPPI
	iftrue .girl
	checkevent EVENT_PLAYER_IS_LEAF
	iftrue .girl
	checkevent EVENT_PLAYER_IS_KRIS
	iftrue .girl
	writetext LuminaEldersHouseSceneDarcyText3
	jump .cont
.girl
	writetext LuminaEldersHouseSceneDarcyText3_girl
.cont
	waitbutton
	closetext
	pause 5
	spriteface 1, DOWN
	opentext TEXTBOX_UNKNOWN
	writetext LuminaEldersHouseSceneElderText1
	waitbutton
	closetext
	pause 5
	applymovement 2, Movement_LuminaEldersHouse3
	opentext TEXTBOX_DARCY
	writetext LuminaEldersHouseSceneDarcyText4
	waitbutton
	closetext
	spriteface 1, RIGHT
	opentext TEXTBOX_UNKNOWN
	checkevent EVENT_PLAYER_IS_CORA
	iftrue .girl2
	checkevent EVENT_PLAYER_IS_PIPPI
	iftrue .girl2
	checkevent EVENT_PLAYER_IS_LEAF
	iftrue .girl2
	checkevent EVENT_PLAYER_IS_KRIS
	iftrue .girl2
	writetext LuminaEldersHouseSceneElderText2
	jump .cont2
.girl2
	writetext LuminaEldersHouseSceneElderText2_girl
.cont2
	waitbutton
	closetext
	pause 25
	opentext TEXTBOX_DARCY
	writetext LuminaEldersHouseSceneDarcyText5
	waitbutton
	closetext
	pause 15
	spriteface 1, DOWN
	opentext TEXTBOX_ELDER
	writetext LuminaEldersHouseSceneElderText3
	waitbutton
	closetext
	pause 15
	spriteface 1, RIGHT
	opentext TEXTBOX_ELDER
	writetext LuminaEldersHouseSceneElderText4
	waitbutton
	closetext
	pause 15
	spriteface 1, DOWN
	opentext TEXTBOX_ELDER
	checkevent EVENT_PLAYER_IS_CORA
	iftrue .girl3
	checkevent EVENT_PLAYER_IS_PIPPI
	iftrue .girl3
	checkevent EVENT_PLAYER_IS_LEAF
	iftrue .girl3
	checkevent EVENT_PLAYER_IS_KRIS
	iftrue .girl3
	writetext LuminaEldersHouseSceneElderText5
	jump .cont3
.girl3
	writetext LuminaEldersHouseSceneElderText5_girl
.cont3
	waitbutton
	closetext
	follow 2, 1
	applymovement 2, Movement_LuminaEldersHouse2
	applyonemovement PLAYER, remove_fixed_facing
	stopfollow
	pause 5
	playsound SFX_EXIT_BUILDING
	disappear 2
	pause 5
	applymovement 1, Movement_LuminaEldersHouse4
	applyonemovement PLAYER, remove_fixed_facing
	stopfollow
	pause 5
	playsound SFX_EXIT_BUILDING
	disappear 1
	pause 10
	setevent EVENT_LUMINA_ELDERS_HOUSE_ELDER_GONE
	setevent EVENT_LUMINA_ELDERS_HOUSE_DARCY_GONE
	clearevent EVENT_LUMINA_GYM_ELDER_GONE
	clearevent EVENT_LUMINA_GYM_DARCY_GONE
	dotrigger $2
	end
	
LuminaEldersHouseSceneDarcyText1:
	text "This is a big"
	line "deal, GRANDPA!"
	
	para "Why aren't you"
	line "taking this more"
	cont "seriously?"
	done
	
LuminaEldersHouseSceneDarcyText2:
	text "<PLAYER>!<WAIT_S>"
	line "About time!"
	
	para "What the heck was"
	line "the holdup!?"
	done
	
LuminaEldersHouseSceneDarcyText3:
	text "GRANDPA, this is"
	line "the boy I told"
	cont "you about."
	
	para "The one who knows"
	line "that kid with"
	cont "TEAM SNARE."
	done
	
LuminaEldersHouseSceneDarcyText3_girl:
	text "GRANDPA, this is"
	line "the girl I told"
	cont "you about."
	
	para "The one who knows"
	line "that kid that's"
	cont "with TEAM SNARE."
	done
	
LuminaEldersHouseSceneDarcyText4:
	text "This is no time"
	line "for small talk,"
	cont "GRANDPA!"
	
	para "We have a disaster"
	line "on our hands!"
	
	para "We have to go to"
	line "the shrine!<WAIT_M> NOW!"
	done
	
LuminaEldersHouseSceneDarcyText5:
	text "Sigh…"
	
	para "Yes, GRANDPA…"
	done
	
LuminaEldersHouseSceneElderText1:
	text "Pleased to meet"
	line "you."
	
	para "I heard you bested"
	line "my grandson ROCKY"
	cont "and earned a GYM"
	cont "BADGE from him."
	
	para "Are you hoping"
	line "to compete in"
	cont "the #MON LEAGUE"
	cont "TOURNAMENT?"
	
	para "Has it really been"
	line "five years since"
	cont "the last one?"
	
	para "My, how the time"
	line "flies…"
	
	para "You know, the last"
	line "CHAMPION, ANDRE,"
	cont "grew up in this"
	cont "very town and-"
	done
	
LuminaEldersHouseSceneElderText2:
	text "In due time,"
	line "child."
	
	para "All things in due"
	line "time…"
	
	para "Besides, you know"
	line "the rules:"
	
	para "He can't enter"
	line "the shrine without"
	cont "first earning the"
	cont "right."
	
	para "To do so would be"
	line "no better than the"
	cont "child that has"
	cont "forced his way in."
	done
	
LuminaEldersHouseSceneElderText2_girl:
	text "In due time,"
	line "child."
	
	para "All things in due"
	line "time."
	
	para "Besides, you know"
	line "the rules:"
	
	para "She can't enter"
	line "the shrine without"
	cont "first earning the"
	cont "right."
	
	para "To do so would be"
	line "no better than the"
	cont "child that has"
	cont "forced his way in."
	done
	
LuminaEldersHouseSceneElderText3:
	text "I am the ELDER of"
	line "LUMINA TOWN."
	
	para "I also serve as"
	line "its GYM LEADER,"
	
	para "though none have"
	line "come seeking a"
	cont "BADGE in quite a"
	cont "while now."
	
	para "If you must enter"
	line "the DRAGON SHRINE,"
	
	para "our customs dict-"
	line "ate that you must"
	cont "earn my blessing."
	
	para "How fortunate it"
	line "is, then, that you"
	cont "needed my BADGE"
	cont "anyway."
	done
	
LuminaEldersHouseSceneElderText4:
	text "We'll convene at"
	line "the CLIFFSIDE"
	cont "BATTLEGROUND to"
	cont "the NORTH of town."
	
	para "I'll explain the"
	line "rest there."
	
	para "You come along"
	line "too, DARCY."
	done
	
LuminaEldersHouseSceneElderText5:
	text "The young one will"
	line "prove themself"
	cont "there."
	done

LuminaEldersHouseSceneElderText5_girl:
	text "The young one will"
	line "prove herself"
	cont "there."
	done
	
Movement_LuminaEldersHouse1:
	step_up
	step_right
	step_right
	turn_step_up
	step_end
	
Movement_LuminaEldersHouse2:
	step_down
	step_down
	step_left
	step_left
	step_left
	turn_step_down
	step_end
	
Movement_LuminaEldersHouse3:
	turn_step_left
	turn_step_left
	turn_step_left
	step_end
	
Movement_LuminaEldersHouse4:
	step_left
	turn_step_down
	step_end
	
LuminaEldersHouseElder:
	end
	
LuminaEldersHouseDarcy:
	end
	