PlayerHouse1F_MapScriptHeader:
	db 3 ; scene scripts
	scene_script PlayerHouse1FTrigger0
	scene_script PlayerHouse1FTrigger1
	scene_script PlayerHouse1FTrigger2

	db 1 ; callbacks
	callback MAPCALLBACK_TILES, PlayerHouse1FSetMusic

	db 3 ; warp events
	warp_event  6,  7, SUNSET_BAY, 1
	warp_event  7,  7, SUNSET_BAY, 1
	warp_event  9,  0, PLAYER_HOUSE_2F, 1

	db 2 ; coord events
	coord_event  9,  1, 0, SunsetMomStopsYou
	coord_event  9,  1, 2, SunsetMomStopsYouPostLeague

	db 4 ; bg events
	bg_event  1,  1, SIGNPOST_JUMPTEXT, SinkText
	bg_event  0,  1, SIGNPOST_JUMPTEXT, StoveText
	bg_event  2,  1, SIGNPOST_JUMPTEXT, FridgeText
	bg_event  4,  1, SIGNPOST_UP, TVScript

	db 5 ; object events
	object_event  7,  4, SPRITE_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, SunsetMomScript, EVENT_PLAYER_HOUSE_MOM_1
	object_event  2,  2, SPRITE_MOM, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, SunsetMomScript, EVENT_PLAYER_HOUSE_MOM_2
	object_event  4,  3, SPRITE_MOM, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, SunsetMomScript, EVENT_PLAYER_HOUSE_MOM_3
	person_event SPRITE_BALL_CUT_FRUIT,  3,  5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PlayerHouse1FRivalStarter, EVENT_PLAYER_HOUSE_POKEBALL
	tapeball_event  0,  6, MUSIC_MOM, 1, EVENT_MUSIC_MOM
	
	const_def 1 ; object constants
	const PLAYERHOUSE1F_MOM1
	const PLAYERHOUSE1F_MOM2
	const PLAYERHOUSE1F_MOM3
	
PlayerHouse1FTrigger0:
	end
	
PlayerHouse1FTrigger1:
	end
	
PlayerHouse1FTrigger2:
	end

PlayerHouse1FSetMusic:
	callasm PlayerHouse1FSetMusicAsm
;	iffalse .end
;	special Special_FadeOutMusic
;	pause 15
;	special RestartMapMusic
;.end
	return
	
PlayerHouse1FSetMusicAsm:
	call FadeToMapMusic
	ret
	ld a, [wMapMusic]
	cp MUSIC_SUNSET_BAY
	jr z, .normalmusic
	ld a, 1
	ret
.normalmusic
	ld a, 0
	ret
	
PlayerHouse1FRivalStarter:
	checkcode VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFull
	special SpecialGiveRivalStarter
	disappear 4
	opentext
	writetext PlayerHouse1FRivalStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	closetext
	setevent EVENT_PLAYER_HOUSE_POKEBALL
	clearevent EVENT_MOM_TALKS_ABOUT_RIVAL_STARTER
	setevent EVENT_TALK_TO_ABNER_ABOUT_DEX
	callasm SetUpAbnerDexStepsAsm
	end
.PartyFull
	jumptext PlayerHouse1FPartyFullText
	
PlayerHouse1FRivalStarterText:
	text "<PLAYER> received"
	line "@"
	text_from_ram wStringBuffer1
	text "!"
	done
	
	
PlayerHouse1FPartyFullText:
	text "Your party is"
	line "full!"
	done
	
SunsetMomStopsYou:
	special Special_StopRunning
	playmusic MUSIC_MOM
	showemote EMOTE_SHOCK, PLAYERHOUSE1F_MOM1, 15
	applymovement PLAYERHOUSE1F_MOM1, SunsetMomStopsYouMovement
	opentext TEXTBOX_MOM
	writetext SunsetMomText1
	waitbutton
	closetext
	applymovement PLAYERHOUSE1F_MOM1, SunsetMomStopsYouReturn
	playmapmusic
	setevent EVENT_TALKED_TO_MOM
	dotrigger $1
	domaptrigger SUNSET_BAY, $4
	end
	
SunsetMomStopsYouPostLeague:
	special Special_StopRunning
	playmusic MUSIC_MOM
	showemote EMOTE_SHOCK, PLAYERHOUSE1F_MOM1, 15
	applymovement PLAYERHOUSE1F_MOM1, SunsetMomStopsYouMovement
	opentext TEXTBOX_MOM
	writetext SunsetMomText7
	buttonsound
	farwritetext StdBlankText
	pause 6
	checkevent EVENT_PLAYER_IS_CORA
	iftrue .girl
	checkevent EVENT_PLAYER_IS_PIPPI
	iftrue .girl
	checkevent EVENT_PLAYER_IS_LEAF
	iftrue .girl
	checkevent EVENT_PLAYER_IS_KRIS
	iftrue .girl
	writetext SunsetMomText8boy
	jump .cont
.girl
	writetext SunsetMomText8gal
.cont
	waitbutton
	closetext
	applymovement PLAYERHOUSE1F_MOM1, SunsetMomStopsYouReturn
	playmapmusic
	setevent EVENT_MOM_TALKS_ABOUT_RIVAL_STARTER
	dotrigger $1
	end
	
SetUpAbnerDexStepsAsm:
	ld a, 2
	ld [wBikeUpgradeSteps], a
	ld a, 0
	ld [wBikeUpgradeSteps + 1], a
	ret

SunsetMomScript:
	checkevent EVENT_MOM_CAN_GET_BANK_CARD
	iftrue .bank_card
	checkevent EVENT_MOM_TALKS_ABOUT_RIVAL_STARTER
	iftrue .rival_starter
	checkevent EVENT_CAN_CALL_MOM_ABOUT_ISLAND
	iftrue SunsetMomRetellsYouAboutStrand
	checkevent EVENT_MOM_SPEECH_LOOP
	iftrue SunsetMomSpeech
	checkevent EVENT_MOM_GOT_POKEGEAR
	iftrue SunsetMomGotPokeGear
	checkevent EVENT_GOT_A_POKEMON_FROM_SPRUCE
	iftrue SunsetMomGotAPokemon
	jumptextfaceplayer TEXTBOX_MOM, SunsetMomText2
.bank_card
	faceplayer
	opentext TEXTBOX_MOM
	writetext SunsetMomTextBankCard1
	waitbutton
	stringtotext BankCardName, $1
	scall .JumpstdReceiveItem
	setflag ENGINE_BANK_CARD
	writetext GotBankCardText
	waitbutton
	changetextboxspeaker TEXTBOX_MOM
	writetext SunsetMomTextBankCard2
	waitbutton
	closetext
	clearevent EVENT_MOM_CAN_GET_BANK_CARD
	clearevent EVENT_PLAYER_HOUSE_MOM_1
	setevent EVENT_PLAYER_HOUSE_MOM_3
	setevent EVENT_CAN_DO_SPAM_BUILDING
	spriteface PLAYERHOUSE1F_MOM1, LEFT
	spriteface PLAYERHOUSE1F_MOM3, UP
	end
.rival_starter
	faceplayer
	opentext TEXTBOX_MOM
	checkevent EVENT_PLAYER_IS_CORA
	iftrue .girl
	checkevent EVENT_PLAYER_IS_PIPPI
	iftrue .girl
	checkevent EVENT_PLAYER_IS_LEAF
	iftrue .girl
	checkevent EVENT_PLAYER_IS_KRIS
	iftrue .girl
	writetext SunsetMomText8boy
	jump .cont
.girl
	writetext SunsetMomText8gal
.cont
	waitbutton
	closetext
	spriteface PLAYERHOUSE1F_MOM1, LEFT
	end
	
.JumpstdReceiveItem:
	jumpstd receiveitem
	end
	
SunsetMomRetellsYouAboutStrand:
	checkevent EVENT_TALKED_TO_MOM_IN_PERSON_ABOUT_ABNER
	iftrue .islandmomtalkloop
	checkevent EVENT_CALLED_MOM_CANT_GET_ON_ISLAND
	iffalse .howdidyouknow
	faceplayer
	opentext TEXTBOX_MOM
	writetext SunsetMomTextGivePass1
	waitbutton
	closetext
	spriteface PLAYERHOUSE1F_MOM1, LEFT
	setevent EVENT_TALKED_TO_MOM_IN_PERSON_ABOUT_ABNER
	clearevent EVENT_CALLED_MOM_CANT_GET_ON_ISLAND
	clearevent EVENT_CAN_CALL_MOM_ABOUT_ISLAND
	end
.howdidyouknow
	faceplayer
	opentext TEXTBOX_MOM
	writetext SunsetMomTextGivePass2
	waitbutton
	closetext
	spriteface PLAYERHOUSE1F_MOM1, LEFT
	setevent EVENT_TALKED_TO_MOM_IN_PERSON_ABOUT_ABNER
	clearevent EVENT_CALLED_MOM_CANT_GET_ON_ISLAND
	clearevent EVENT_CAN_CALL_MOM_ABOUT_ISLAND
	end
.islandmomtalkloop
	faceplayer
	opentext TEXTBOX_MOM
	writetext SunsetMomTextGivePass3
	waitbutton
	closetext
	spriteface PLAYERHOUSE1F_MOM1, LEFT
	end
	
SunsetMomSpeech:
	faceplayer
	opentext TEXTBOX_MOM
	writetext SunsetMomText6
	waitbutton
	closetext
	spriteface PLAYERHOUSE1F_MOM1, LEFT
	end
	
SunsetMomGotPokeGear:
	faceplayer
	opentext TEXTBOX_MOM
	writetext SunsetMomText5
	waitbutton
	closetext
	spriteface PLAYERHOUSE1F_MOM1, LEFT
	end
	
SunsetMomGotAPokemon:
	faceplayer
	opentext TEXTBOX_MOM
	writetext SunsetMomText4
	waitbutton
	stringtotext GearName, $1
	scall .JumpstdReceiveItem
	setflag ENGINE_TRAINER_CARD
	setevent EVENT_MOM_GOT_POKEGEAR
;	addcellnum PHONE_MOM
	clearevent EVENT_CAN_CALL_TRAINER_CARD
;	writetext SetDayOfWeekText
;	buttonsound
;	special Special_SetDayOfWeek
;UnknownScript_0x7a519:
;	writetext UnknownText_0x7a742
;	yesorno
;	iffalse UnknownScript_0x7a52a
;	special Special_InitialSetDSTFlag
;	yesorno
;	iffalse UnknownScript_0x7a519
;	jump UnknownScript_0x7a531
;
;UnknownScript_0x7a52a:
;	special Special_InitialClearDSTFlag
;	yesorno
;	iffalse UnknownScript_0x7a519
;UnknownScript_0x7a531:
	changetextboxspeaker TEXTBOX_MOM
	writetext UnknownText_0x7a763
	waitbutton
	closetext
	spriteface PLAYERHOUSE1F_MOM1, LEFT
	setevent EVENT_LIGHTHOUSE_KIDS_DIE
	domaptrigger SUNSET_BAY, $2
	domaptrigger ROUTE_1_GATE, $2
	end
.JumpstdReceiveItem:
	jumpstd receiveitem
	end
	
GearName:
	db "TRAINER CARD@"

UnknownScript_0x7a57e:
	changetextboxspeaker
	jumpstd receiveitem
	end

	
TVScript:
	jumptext TVText
	
SunsetMomStopsYouMovement:
	run_step_right
	run_step_right
	run_step_up
	run_step_up
	step_end
	
SunsetMomStopsYouMovement2:
	step_right
	step_right
	step_up
	step_up
	step_end

SunsetMomStopsYouReturn:
	step_down
	step_down
	step_left
	step_left
	step_end

GotBankCardText:
	text "<PLAYER>'s #GEAR"
	line "can now function"
	cont "as an ATM!"
	done

BankCardName:
	db "BANK CARD@"

SunsetMomTextBankCard1:
	text "Welcome home,"
	line "honey."
	
	para "Are you doing OK?"
	
	para "Here's that thing"
	line "that came for you"
	cont "in the mail!"
	done
	
SunsetMomTextBankCard2:
	text "It was sent from"
	line "a company called"
	cont "FRIENDLY CO."
	
	para "Why would they"
	line "send you something"
	cont "like this, anyway?"
	
	para "…<WAIT_M>You didn't give"
	line "your info out to"
	cont "any strangers,"
	cont "did you?"
	
	para "Oh, <PLAYER>…"
	
	para "I'll bet you're"
	line "getting spam phone"
	cont "calls, too…"
	
	para "It seems like they"
	line "put you on a"
	cont "call list."
	
	para "It says here that"
	line "their corporate"
	cont "offices are in"
	cont "LUSTER CITY."
	
	para "If you want the"
	line "calls to stop,"
	
	para "you should go"
	line "there and get your"
	cont "name taken out of"
	cont "their records."
	done

SunsetMomTextGivePass1:
	text "<PLAYER>!"
	
	para "How's your"
	line "adventure going?"
	
	para "CAP'N ABNER can"
	line "take you to"
	cont "SUNBEAM ISLAND."
	
	para "He should be at"
	line "the LIGHTHOUSE"
	cont "on the cape."
	
	para "Good luck out"
	line "there, sweetie."
	done
	
SunsetMomTextGivePass2:
	text "<PLAYER>!"
	
	para "What are you"
	line "doing home?"
	
	para "Hm?"
	
	para "A ride to"
	line "SUNBEAM ISLAND?"
	
	para "Woah…"
	
	para "Deja vu!"
	
	para "We've done this"
	line "before, haven't"
	cont "we?"
	
	para "Well, anyway…"
	
	para "CAP'N ABNER can"
	line "take you to"
	cont "SUNBEAM ISLAND."
	
	para "He should be at"
	line "the LIGHTHOUSE"
	cont "on the cape."
	
	para "Good luck out"
	line "there, sweetie."
	done
	
SunsetMomTextGivePass3:
	text "CAP'N ABNER can"
	line "take you to"
	cont "SUNBEAM ISLAND."
	
	para "He should be at"
	line "the LIGHTHOUSE"
	cont "on the cape."
	
	para "Good luck out"
	line "there, sweetie."
	done
	
MomAfterGearText:
	text "You should get"
	line "going."
	
	para "Make sure you"
	line "have everything"
	cont "you need before"
	cont "you leave town."
	
	para "You can stop by"
	line "the CAFE if you"
	cont "want to get some"
	cont "items for your"
	cont "#MON."
	
	para "I'll be cheering"
	line "for you, sweetie."
	done

UnknownText_0x7a763:
	text "It's a TRAINER"
	line "CARD!"

	para "It'll help track"
	line "your progress as"
	cont "a TRAINER."

	para "It also doubles"
	line "as an ATM CARD!"
	
	para "Any money you earn"
	line "will automatically"
	cont "be put into your"
	cont "account!"
	
	para "Just visit the ATM"
	line "at any #MON"
	cont "CENTER to DEPOSIT"
	cont "or WITHDRAW money!"
	
	para "How convenient!"
	
	para "…"
	
	para "So, I guess you're"
	line "really a #MON"
	cont "TRAINER now, huh?"
	
	para "Oh, your father"
	line "would be so proud!"
	
	para "Make sure you"
	line "have everything"
	cont "you need before"
	cont "you leave town."
	
	para "You can stop by"
	line "the CAFE if you"
	cont "want to get some"
	cont "items for your"
	cont "#MON."
	
	para "I'll be cheering"
	line "for you, sweetie."
	done
	
UnknownText_0x7a807:
	text "I'll read the"
	line "instructions."

	para "Turn the #GEAR"
	line "on and select the"
	cont "PHONE icon."
	
	para "Phone numbers are"
	line "stored in memory."

	para "Just choose a name"
	line "you want to call."

	para "Gee, isn't that"
	line "convenient?"
	done

UnknownText_0x7a850:
	text "Phone numbers are"
	line "stored in memory."

	para "Just choose a name"
	line "you want to call."

	para "Gee, isn't that"
	line "convenient?"
	done
	
SunsetMomText1:
	text "<PLAYER>?<WAIT_S>"
	line "You're still here?"
	
	para "You're supposed"
	line "to be at CAP'N"
	cont "ABNER's place."
	
	para "He's giving you"
	line "a #MON today!"
	
	para "ABNER lives out"
	line "on SUNSET CAPE,"
	cont "remember?"
	
	para "Hurry! <WAIT_S>You're late!"
	done

SunsetMomText2::
	text "What are you"
	line "waiting for?"
	
	para "Go get your"
	line "#MON!"
	done
	
SunsetMomText4:
	text "Oh, hey!<WAIT_S>"
	line "You're back!"
	
	para "You got your"
	line "#MON?"
	
	para "Let me see it!"
	
	para "Oh…"
	
	para "So you picked"
	line "THAT one."
	
	para "…"
	
	para "Well, <WAIT_S>that's okay."
	
	para "Anyway, since"
	line "you're going to"
	cont "be taking on the"
	cont "GYM CHALLENGE,"
	
	para "I thought you"
	line "could use this."
	done
	
SunsetMomText5:
	text "I'll be cheering"
	line "for you, sweetie."
	done

SunsetMomText6:
	text "Welcome home!"
	
	para "How is the"
	line "adventure?"
	
	para "If your #MON"
	line "are injured,"
	
	para "make sure to visit"
	line "a #MON CENTER."
	done
	
SunsetMomText7:
	text "<PLAYER>!<WAIT_S>"
	line "You're awake!"
	
	para "Congrats on your"
	line "win!"
	
	para "I'm so proud!"
	
	para "By the way,"
	line "someone came by"
	cont "earlier."
	done
	
SunsetMomText8boy:
	text "They hid their"
	line "face and only"
	cont "said,"
	
	para "“It'll be better"
	line "off with him”."
	
	para "They left some-"
	line "thing for you."
	
	para "I think it's a"
	line "#MON!"
	
	para "I put it on the"
	line "table over there."
	done
	
SunsetMomText8gal:
	text "They hid their"
	line "face and only"
	cont "said,"
	
	para "“It'll be better"
	line "off with her”."
	
	para "They left some-"
	line "thing for you."
	
	para "I think it's a"
	line "#MON!"
	
	para "I put it on the"
	line "table over there."
	done
	
StoveText:
	text "What's cooking?"

	para "Hmm…"
	
	para "Looks yummy!"
	done

SinkText:
	text "There's a single"
	line "plate in the sink."
	
	para "Looks like MOM al-"
	line "ready ate."
	done

FridgeText:
	text "Let's see what's"
	line "in the fridge…"
	
	para "…"

	para "Nothing good,"
	line "as usual…"
	done

TVText:
	text "What's on?"
	
	para "MOM's taped soap"
	line "operas again."
	done
