SunsetLighthouse_MapScriptHeader:
	db 2 ; scene scripts
	
	scene_script SunsetLighthouseTrigger0
	scene_script SunsetLighthouseTrigger1

	db 1 ; callbacks
	callback MAPCALLBACK_OBJECTS, SunsetLighthouseCallback

	db 3 ; warp events
	warp_event 5, 9, SUNSET_CAPE, 1
	warp_event 4, 9, SUNSET_CAPE, 1
	warp_event  5,  2, SUNSET_LIGHTHOUSE_ELEVATOR, 2
	

	db 0 ; coord events

	db 0 ; bg events

	db 6 ; object events
	person_event SPRITE_GENTLEMAN, 4, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, LighthouseAbner, EVENT_LIGHTHOUSE_ABNER_GONE
	person_event SPRITE_COLBY, -6, -6, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_GLINT_RIVAL_NOT_IN_HOUSE
	person_event SPRITE_CUTE_GIRL, 6, 5, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, LighthouseKid1, EVENT_GOT_A_POKEMON_FROM_SPRUCE
	person_event SPRITE_POKEMANIAC, 6, 6, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, LighthouseKid2, EVENT_GOT_A_POKEMON_FROM_SPRUCE
	person_event SPRITE_CUTE_GIRL, 6, 5, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, LighthouseKid1, EVENT_LIGHTHOUSE_KIDS_DIE
	person_event SPRITE_POKEMANIAC, 6, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, (1 << 3) | PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, LighthouseKid2, EVENT_LIGHTHOUSE_KIDS_DIE

	const_def 1 ; object constants
	const LIGHTHOUSE_ABNER
	const LIGHTHOUSE_RIVAL
	const LIGHTHOUSE_KID1
	const LIGHTHOUSE_KID2
	const LIGHTHOUSE_KID1_2
	const LIGHTHOUSE_KID2_2
	
SunsetLighthouseTrigger0:
	priorityjump LighthouseStartGetStarterScene
	end

SunsetLighthouseTrigger1:
	end

SunsetLighthouseCallback:
	checkevent EVENT_SUNSET_LIGHTHOUSE_UNLOCKED
	iffalse .end
	changeblock $4, $2, $47
.end
	return

DidntChooseStarterScript:
	writetext DidntChooseStarterText
	waitbutton
	jump LighthousePokeMenu
	closetext
	end

AlreadyGotPokemonScript:
	opentext
	writetext LighthousePokeBallText
	waitbutton
	closetext
	end
	
LighthouseStartGetStarterScene:
	special Special_StopRunning
	special Special_FadeOutMusic
	pause 5
	playmusic MUSIC_SPRUCE
	applymovement PLAYER, Movement_EnterLighthouse
	spriteface PLAYER, UP
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerText1
	waitbutton
	closetext
	
	playmusic MUSIC_RIVAL_ENCOUNTER
	playsound SFX_ENTER_DOOR
	moveperson LIGHTHOUSE_RIVAL, 5, 9
	appear LIGHTHOUSE_RIVAL
	applymovement LIGHTHOUSE_RIVAL, Movement_LighthouseRivalEnters
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerText7
	waitbutton
	closetext
	pause 10
	opentext TEXTBOX_RIVAL
	writetext LighthouseRivalEntersText
	waitbutton
	closetext
	pause 10
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerText10
	waitbutton
	closetext
	
	spriteface LIGHTHOUSE_RIVAL, LEFT
	opentext TEXTBOX_RIVAL
	writetext LighthouseRivalEntersText2
	waitbutton
	closetext
	pause 10
	playmusic MUSIC_SPRUCE
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerText8
	waitbutton
	closetext
	pause 5
	spriteface LIGHTHOUSE_RIVAL, UP
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerText9
	waitbutton
	closetext
	
	applymovement LIGHTHOUSE_ABNER, Movement_AbnerLighthouseWalk1
	spriteface LIGHTHOUSE_ABNER, DOWN
	opentext TEXTBOX_ABNER
	writetext PickStarterText
	waitbutton
	
LighthousePokeMenu:
	refreshscreen $0
	loadmenudata LighthousePokemonMenuData
	verticalmenu
	closewindow
	if_equal $1, .Charmander
	if_equal $2, .Squirtle
	if_equal $3, .Bulbasaur
	if_equal $4, .Cyndaquil
	if_equal $5, .Totodile
	if_equal $6, .Chikorita

.Charmander:
	refreshscreen $0
	pokepic CHARMANDER
	cry CHARMANDER
	waitbutton
	closepokepic
	opentext
	writetext LighthouseTakeCharmanderText
	yesorno
	iffalse DidntChooseStarterScript
	setevent EVENT_GOT_CHARMANDER_FROM_SPRUCE
	scall GetCharmander
	closetext
	setevent EVENT_GOT_A_POKEMON_FROM_SPRUCE
	jump LighthouseGetStarterScene_part2
	end
.Squirtle:
	refreshscreen $0
	pokepic SQUIRTLE
	cry SQUIRTLE
	waitbutton
	closepokepic
	opentext
	writetext LighthouseTakeSquirtleText
	yesorno
	iffalse DidntChooseStarterScript
	setevent EVENT_GOT_SQUIRTLE_FROM_SPRUCE
	scall GetSquirtle
	closetext
	setevent EVENT_GOT_A_POKEMON_FROM_SPRUCE
	jump LighthouseGetStarterScene_part2
	end
.Bulbasaur:
	refreshscreen $0
	pokepic BULBASAUR
	cry BULBASAUR
	waitbutton
	closepokepic
	opentext
	writetext LighthouseTakeBulbasaurText
	yesorno
	iffalse DidntChooseStarterScript
	setevent EVENT_GOT_BULBASAUR_FROM_SPRUCE
	scall GetBulbasaur
	closetext
	setevent EVENT_GOT_A_POKEMON_FROM_SPRUCE
	jump LighthouseGetStarterScene_part2
	end	
.Cyndaquil:
	refreshscreen $0
	pokepic CYNDAQUIL
	cry CYNDAQUIL
	waitbutton
	closepokepic
	opentext
	writetext LighthouseTakeCyndaquilText
	yesorno
	iffalse DidntChooseStarterScript
	setevent EVENT_GOT_CYNDAQUIL_FROM_SPRUCE
	scall GetCyndaquil
	closetext
	setevent EVENT_GOT_A_POKEMON_FROM_SPRUCE
	jump LighthouseGetStarterScene_part2
	end
	
.Totodile:
	refreshscreen $0
	pokepic TOTODILE
	cry TOTODILE
	waitbutton
	closepokepic
	opentext
	writetext LighthouseTakeTotodileText
	yesorno
	iffalse DidntChooseStarterScript
	setevent EVENT_GOT_TOTODILE_FROM_SPRUCE
	scall GetTotodile
	closetext
	setevent EVENT_GOT_A_POKEMON_FROM_SPRUCE
	jump LighthouseGetStarterScene_part2
	end
	
.Chikorita:
	refreshscreen $0
	pokepic CHIKORITA
	cry CHIKORITA
	waitbutton
	closepokepic
	opentext
	writetext LighthouseTakeChikoritaText
	yesorno
	iffalse DidntChooseStarterScript
	setevent EVENT_GOT_CHIKORITA_FROM_SPRUCE
	scall GetChikorita
	closetext
	setevent EVENT_GOT_A_POKEMON_FROM_SPRUCE
	jump LighthouseGetStarterScene_part2
	end
	
GetCharmander:
	waitsfx
	pokenamemem CHARMANDER, $0
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	waitbutton
	givepoke CHARMANDER, PLAIN_FORM, 5
	end
	
GetSquirtle:
	waitsfx
	pokenamemem SQUIRTLE, $0
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	buttonsound
	givepoke SQUIRTLE, PLAIN_FORM, 5
	end
	
GetBulbasaur:
	waitsfx
	pokenamemem BULBASAUR, $0
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	buttonsound
	givepoke BULBASAUR, PLAIN_FORM, 5
	end
	
GetCyndaquil:
	waitsfx
	pokenamemem CYNDAQUIL, $0
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	buttonsound
	givepoke CYNDAQUIL, PLAIN_FORM, 5
	end
	
GetTotodile:
	waitsfx
	pokenamemem TOTODILE, $0
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	buttonsound
	givepoke TOTODILE, PLAIN_FORM, 5
	end
	
GetChikorita:
	waitsfx
	pokenamemem CHIKORITA, $0
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	buttonsound
	givepoke CHIKORITA, PLAIN_FORM, 5
	end
	
LighthousePokemonMenuData:
	db $40 ; flags
	db 00, 00 ; start coords
	db 14, 14 ; end coords
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $81 ; flags
	db 6 ; items
	db "CHARMANDER@"
	db "SQUIRTLE@"
	db "BULBASAUR@"
	db "CYNDAQUIL@"
	db "TOTODILE@"
	db "CHIKORITA@"
	end

LighthouseGetStarterScene_part2:
	clearevent EVENT_LIGHTHOUSE_KIDS_DIE
	applymovement LIGHTHOUSE_ABNER, Movement_AbnerLighthouseWalk2
	spriteface LIGHTHOUSE_ABNER, DOWN
;	opentext
;	writetext LighthouseAbnerTextToRival
;	waitbutton
;	closetext
	applyonemovement LIGHTHOUSE_RIVAL, turn_step_up
	opentext TEXTBOX_RIVAL
	checkevent EVENT_GOT_SQUIRTLE_FROM_SPRUCE
	iftrue .RivalSquirtleText
	checkevent EVENT_GOT_BULBASAUR_FROM_SPRUCE
	iftrue .RivalBulbasaurText
	checkevent EVENT_GOT_CYNDAQUIL_FROM_SPRUCE
	iftrue .RivalCyndaquilText
	checkevent EVENT_GOT_TOTODILE_FROM_SPRUCE
	iftrue .RivalTotodileText
	checkevent EVENT_GOT_CHIKORITA_FROM_SPRUCE
	iftrue .RivalChikoritaText
	writetext RivalPicksTotodileText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	dotrigger FERALIGATR	;load rival starter choice into map scene as it just needs to be non zero
	jump .continueLighthouseGetStarterScene_part2
.RivalSquirtleText
	writetext RivalPicksChikoritaText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	dotrigger MEGANIUM		;load rival starter choice into map scene as it just needs to be non zero
	jump .continueLighthouseGetStarterScene_part2
.RivalBulbasaurText
	writetext RivalPicksCyndaquilText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	dotrigger TYPHLOSION	;load rival starter choice into map scene as it just needs to be non zero
	jump .continueLighthouseGetStarterScene_part2
.RivalCyndaquilText
	writetext RivalPicksSquirtleText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	dotrigger BLASTOISE		;load rival starter choice into map scene as it just needs to be non zero
	jump .continueLighthouseGetStarterScene_part2
.RivalTotodileText
	writetext RivalPicksBulbasaurText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	dotrigger VENUSAUR		;load rival starter choice into map scene as it just needs to be non zero
	jump .continueLighthouseGetStarterScene_part2
.RivalChikoritaText
	writetext RivalPicksCharmanderText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	dotrigger CHARIZARD		;load rival starter choice into map scene as it just needs to be non zero
.continueLighthouseGetStarterScene_part2
	applymovement LIGHTHOUSE_ABNER, Movement_AbnerLighthouseWalk3
	spriteface LIGHTHOUSE_ABNER, DOWN
;	opentext
;	writetext LighthouseAbnerTextToKid1
;	waitbutton
;	closetext
	applyonemovement LIGHTHOUSE_KID1, turn_step_up
	opentext TEXTBOX_GIRL
	checkevent EVENT_GOT_SQUIRTLE_FROM_SPRUCE
	iftrue .Kid1SquirtleText
	checkevent EVENT_GOT_BULBASAUR_FROM_SPRUCE
	iftrue .Kid1BulbasaurText
	checkevent EVENT_GOT_CYNDAQUIL_FROM_SPRUCE
	iftrue .Kid1CyndaquilText
	checkevent EVENT_GOT_TOTODILE_FROM_SPRUCE
	iftrue .Kid1TotodileText
	checkevent EVENT_GOT_CHIKORITA_FROM_SPRUCE
	iftrue .Kid1ChikoritaText
	writetext Kid1PicksBulbasaurText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue2LighthouseGetStarterScene_part2
	
.Kid1SquirtleText
	writetext Kid1PicksCharmanderText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue2LighthouseGetStarterScene_part2
	
.Kid1BulbasaurText
	writetext Kid1PicksSquirtleText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue2LighthouseGetStarterScene_part2
.Kid1CyndaquilText
	writetext Kid1PicksChikoritaText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue2LighthouseGetStarterScene_part2
.Kid1TotodileText
	writetext Kid1PicksCyndaquilText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue2LighthouseGetStarterScene_part2
.Kid1ChikoritaText
	writetext Kid1PicksTotodileText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
.continue2LighthouseGetStarterScene_part2
	applymovement LIGHTHOUSE_ABNER, Movement_AbnerLighthouseWalk4
	spriteface LIGHTHOUSE_ABNER, DOWN
;	opentext
;	writetext LighthouseAbnerTextToKid2
;	waitbutton
;	closetext
	applyonemovement LIGHTHOUSE_KID2, turn_step_up
	opentext TEXTBOX_BOY
	checkevent EVENT_GOT_SQUIRTLE_FROM_SPRUCE
	iftrue .Kid2SquirtleText
	checkevent EVENT_GOT_BULBASAUR_FROM_SPRUCE
	iftrue .Kid2BulbasaurText
	checkevent EVENT_GOT_CYNDAQUIL_FROM_SPRUCE
	iftrue .Kid2CyndaquilText
	checkevent EVENT_GOT_TOTODILE_FROM_SPRUCE
	iftrue .Kid2TotodileText
	checkevent EVENT_GOT_CHIKORITA_FROM_SPRUCE
	iftrue .Kid2ChikoritaText
	writetext Kid2PicksCyndaquilText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue3LighthouseGetStarterScene_part2
	
.Kid2SquirtleText
	writetext Kid2PicksTotodileText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue3LighthouseGetStarterScene_part2
	
.Kid2BulbasaurText
	writetext Kid2PicksChikoritaText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue3LighthouseGetStarterScene_part2
.Kid2CyndaquilText
	writetext Kid2PicksCharmanderText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue3LighthouseGetStarterScene_part2
.Kid2TotodileText
	writetext Kid2PicksSquirtleText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
	jump .continue3LighthouseGetStarterScene_part2
.Kid2ChikoritaText
	writetext Kid2PicksBulbasaurText
	playsound SFX_LEVEL_UP 
	waitsfx
	waitbutton
	closetext
.continue3LighthouseGetStarterScene_part2
	applymovement LIGHTHOUSE_ABNER, Movement_AbnerLighthouseReturn
	spriteface LIGHTHOUSE_ABNER, DOWN
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerText2
	waitbutton
	closetext
	spriteface LIGHTHOUSE_RIVAL, RIGHT
	spriteface PLAYER, LEFT
	opentext TEXTBOX_RIVAL
	writetext LighthouseRivalText1
	waitbutton
	closetext
	spriteface PLAYER, UP
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerText3
	waitbutton
	closetext
	spriteface LIGHTHOUSE_KID1, RIGHT
	spriteface LIGHTHOUSE_KID2, LEFT
	appear LIGHTHOUSE_KID1_2
	appear LIGHTHOUSE_KID2_2
	spriteface PLAYER, LEFT
	opentext TEXTBOX_RIVAL
	writetext LighthouseRivalText2
	waitbutton
	closetext
	waitsfx
	disappear LIGHTHOUSE_KID1
	disappear LIGHTHOUSE_KID2
	checkevent EVENT_GOT_TOTODILE_FROM_SPRUCE
	iftrue .totodile
	checkevent EVENT_GOT_CYNDAQUIL_FROM_SPRUCE
	iftrue .cyndaquil
	checkevent EVENT_GOT_CHIKORITA_FROM_SPRUCE
	iftrue .chikorita
	checkevent EVENT_GOT_SQUIRTLE_FROM_SPRUCE
	iftrue .squirtle
	checkevent EVENT_GOT_CHARMANDER_FROM_SPRUCE
	iftrue .charmander
	checkevent EVENT_GOT_BULBASAUR_FROM_SPRUCE
	iftrue .bulbasaur
	
.totodile
	winlosstext LighthouseRivalWinText, LighthouseRivalLoseText
	setlasttalked LIGHTHOUSE_RIVAL
	loadtrainer RIVAL, RIVAL1_6
	writecode VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iffalse .LighthouseAfterVictorious
	jump .LighthouseAfterYourDefeat
	
.chikorita
	winlosstext LighthouseRivalWinText, LighthouseRivalLoseText
	setlasttalked LIGHTHOUSE_RIVAL
	loadtrainer RIVAL, RIVAL1_5
	writecode VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iffalse .LighthouseAfterVictorious
	jump .LighthouseAfterYourDefeat

.cyndaquil
	winlosstext LighthouseRivalWinText, LighthouseRivalLoseText
	setlasttalked LIGHTHOUSE_RIVAL
	loadtrainer RIVAL, RIVAL1_4
	writecode VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iffalse .LighthouseAfterVictorious
	jump .LighthouseAfterYourDefeat
	
.squirtle
	winlosstext LighthouseRivalWinText, LighthouseRivalLoseText
	setlasttalked LIGHTHOUSE_RIVAL
	loadtrainer RIVAL, RIVAL1_3
	writecode VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iffalse .LighthouseAfterVictorious
	jump .LighthouseAfterYourDefeat
	
.bulbasaur
	winlosstext LighthouseRivalWinText, LighthouseRivalLoseText
	setlasttalked LIGHTHOUSE_RIVAL
	loadtrainer RIVAL, RIVAL1_2
	writecode VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iffalse .LighthouseAfterVictorious
	jump .LighthouseAfterYourDefeat
	
.charmander
	winlosstext LighthouseRivalWinText, LighthouseRivalLoseText
	setlasttalked LIGHTHOUSE_RIVAL
	loadtrainer RIVAL, RIVAL1_1
	writecode VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iffalse .LighthouseAfterVictorious
	jump .LighthouseAfterYourDefeat
	
.LighthouseAfterVictorious:
	playmusic MUSIC_RIVAL_AFTER
	opentext TEXTBOX_RIVAL
	writetext LighthouseRivalText_YouWon
	waitbutton
	closetext
	jump .LighthouseFinishRival

.LighthouseAfterYourDefeat:
	playmusic MUSIC_RIVAL_AFTER
	opentext TEXTBOX_RIVAL
	writetext LighthouseRivalText_YouLost
	waitbutton
	closetext
.LighthouseFinishRival:
	applymovement LIGHTHOUSE_RIVAL, Movement_LighthouseRivalLeaves
	playsound SFX_EXIT_BUILDING
	disappear LIGHTHOUSE_RIVAL
	special HealParty
	special Special_FadeOutMusic
	pause 10
	playmusic MUSIC_SPRUCE
	applymovement LIGHTHOUSE_ABNER, Movement_AbnerLighthouseWalk1
	spriteface LIGHTHOUSE_ABNER, DOWN
	spriteface PLAYER, UP
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerText4
	waitbutton
	closetext
	pause 10
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerTextGiveDex
	waitbutton
	changetextboxspeaker
	writetext Lighthouse_GetDexText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_POKEDEX
	changetextboxspeaker TEXTBOX_ABNER
	writetext LighthouseAbnerText5
	buttonsound
	giveitem RIVAL_POKEDEX
	changetextboxspeaker
	writetext LighthouseGotRivalDexText
	playsound SFX_KEY_ITEM
	waitsfx
	setevent EVENT_GOT_RIVAL_POKEDEX
	buttonsound
	writetext LighthousePutAwayRivalDexText
	waitbutton
	changetextboxspeaker TEXTBOX_ABNER
	writetext LighthouseAbnerText6
	waitbutton
	closetext
	special Special_FadeOutMusic
	pause 5
	playmapmusic
	domaptrigger ROUTE_1_GATE, $1
	end	
	
PostLeagueAbner:
	checkevent EVENT_TALK_TO_ABNER_ABOUT_DEX
	iffalse .wow_you_really_made_me_add_this_backup_text_huh
	faceplayer
	opentext TEXTBOX_ABNER
	checkevent EVENT_ABNER_CAN_CHECK_DEX
	iffalse .explain_check_dex_first_time
	checkevent EVENT_SUNSET_LIGHTHOUSE_UNLOCKED
	iftrue .elevator_unlocked
	writetext LighthouseAbnerBeenToHouseText2
	scall LighthouseAbnerKeyring
	jump .anyway
.elevator_unlocked
	checkevent EVENT_SHOWED_LOST_KEYRING
	iftrue .skip_keyring
	checkitem LOST_KEYRING
	iffalse .skip_keyring
	setevent EVENT_SHOWED_LOST_KEYRING
	writetext LighthouseAbnerKeyRingText
.anyway
	buttonsound
	farwritetext StdBlankText
	pause 6
	writetext PostLeagueAnywayText
	buttonsound
	farwritetext StdBlankText
	pause 6
	scall AbnerPickUpNoRoomRewards
	writetext PostLeagueAbnerCheckDexText2
	jump .check_dex
.skip_keyring
	writetext PostLeagueAbnerCheckDexText
.check_dex
	buttonsound
	farwritetext StdBlankText
	pause 6
	scall AbnerRateDex
	closetext
	end
.explain_check_dex_first_time
	setevent EVENT_ABNER_CAN_CHECK_DEX
	checkevent EVENT_HAVE_ABNERS_NUMBER
	iftrue .abner_called
	writetext PostLeagueAbnerExplainCheckDexNotCalledText
	jump .cont_explain_check_dex_first_time
.abner_called
	writetext PostLeagueAbnerExplainCheckDexCalledText
.cont_explain_check_dex_first_time
	buttonsound
	farwritetext StdBlankText
	pause 6
	writetext PostLeagueAbnerExplainCheckDexText
	checkevent EVENT_TALKED_TO_ABNER_ABOUT_ELEVATOR
	iftrue .explain_check_dex_first_time_end
	buttonsound
	farwritetext StdBlankText
	pause 6
	writetext PostLeagueAbnerOhYesText
	buttonsound
	farwritetext StdBlankText
	pause 6
	writetext LighthouseAbnerBeenToHouseText
	setevent EVENT_TALKED_TO_ABNER_ABOUT_ELEVATOR
.explain_check_dex_first_time_end
	waitbutton
	endtext
.wow_you_really_made_me_add_this_backup_text_huh
	jumptextfaceplayer TEXTBOX_ABNER, LighthouseAbnerPostLeagueBackupText
	
LighthouseAbnerPostLeagueBackupText:
	text "Congrats on your"
	line "win, <PLAYER>!"
	done
	
PostLeagueAbnerCheckDexText:
	text "<PLAYER>!"
	
	para "Let me have a"
	line "look at your"
	cont "#DEX."
	
	para "Hmm…"
	done
	
PostLeagueAbnerCheckDexText2:	
	text "Let me have a"
	line "look at your"
	cont "#DEX."
	
	para "Hmm…"
	done
	
PostLeagueAnywayText:
	text "…"
	
	para "Anyway…"
	done
	
PostLeagueAbnerOhYesText:
	text "…"
	
	para "Oh yes, and"
	line "while I have you…"
	done
	
PostLeagueAbnerExplainCheckDexCalledText:
	text "Ah, <PLAYER>.<WAIT_S>"
	line "Thanks for coming."
	done
	
PostLeagueAbnerExplainCheckDexNotCalledText:
	text "Ah, <PLAYER>.<WAIT_S>"
	line "Perfect timing!"
	done
	
PostLeagueAbnerExplainCheckDexText:
	text "Now that you're"
	line "the #MON LEAGUE"
	cont "CHAMPION,"
	
	para "you may feel like"
	line "you have nothing"
	cont "left to do."
	
	para "But, that's not"
	line "true at all!"
	
	para "I spoke to PROF."
	line "SPRUCE, and we're"
	cont "in agreement."
	
	para "You are in a"
	line "unique position"
	cont "to help with some"
	cont "crucial research."
	
	para "I'm of course"
	line "talking about the"
	cont "#DEX!"
	
	para "We'd like you to"
	line "catalog as many"
	cont "kinds of #MON"
	cont "as you can."
	done
		
LighthouseAbner:
	checkevent EVENT_TALK_TO_ABNER_ABOUT_DEX
	iftrue PostLeagueAbner
	checkevent EVENT_SUNSET_LIGHTHOUSE_UNLOCKED
	iftrue .elevator_unlocked
	checkevent EVENT_SAVED_SUNBEAM
	iftrue .beentoisland
	checkevent EVENT_SPRUCE_CALLED_COME_TO_ISLAND
	iftrue .second_visit
	jumptextfaceplayer TEXTBOX_ABNER, LighthouseAbnerText
.second_visit
	jump LighthouseAbnerFirstRidetoIsland
.beentoisland
	checkevent EVENT_TALKED_TO_ABNER_ABOUT_ELEVATOR
	iftrue .elevator_repeat
	setevent EVENT_TALKED_TO_ABNER_ABOUT_ELEVATOR
	faceplayer
	opentext TEXTBOX_ABNER
	writetext PostLeagueAbnerExplainCheckDexNotCalledText
	buttonsound
	farwritetext StdBlankText
	pause 6
	writetext LighthouseAbnerBeenToHouseText
	scall LighthouseAbnerKeyring
	end
.elevator_repeat
	faceplayer
	opentext TEXTBOX_ABNER
	writetext LighthouseAbnerBeenToHouseText2
	scall LighthouseAbnerKeyring
	waitbutton
	closetext
	end
.elevator_unlocked
	checkevent EVENT_SHOWED_LOST_KEYRING
	iftrue .skip_keyring
	checkitem LOST_KEYRING
	iffalse .skip_keyring
	setevent EVENT_SHOWED_LOST_KEYRING
	jumptextfaceplayer TEXTBOX_ABNER, LighthouseAbnerKeyRingText
.skip_keyring
	checkevent EVENT_BEAT_LEAGUE
	iftrue PostLeagueAbner
	jumptextfaceplayer TEXTBOX_ABNER, LighthouseAbnerText
	
LighthouseAbnerKeyring:
	checkevent EVENT_SHOWED_LOST_KEYRING
	iftrue .skip_keyring
	checkitem LOST_KEYRING
	iffalse .skip_keyring
	setevent EVENT_SHOWED_LOST_KEYRING
	buttonsound
	farwritetext StdBlankText
	pause 6
	writetext LighthouseAbnerKeyRingText
.skip_keyring
	end
	
LighthouseAbnerFirstRidetoIsland:
	setevent EVENT_PLAYER_HOUSE_MOM_2
	clearevent EVENT_PLAYER_HOUSE_MOM_1
	faceplayer
	opentext TEXTBOX_ABNER
	checkevent EVENT_TALKED_TO_MOM_IN_PERSON_ABOUT_ABNER
	iftrue .ride
	checkevent EVENT_CALLED_MOM_CANT_GET_ON_ISLAND
	iffalse .howdidyouknow
.ride
	writetext SunsetCaptainFirstRidetoIslandText1
	jump .walk_away
.howdidyouknow
	writetext SunsetCaptainFirstRidetoIslandText2
.walk_away
	waitbutton
	closetext
	checkcode VAR_FACING
	if_equal UP, .YouAreFacingUp
	applymovement LIGHTHOUSE_ABNER, Movement_AbnerLighthouseLeave1
	jump .end
.YouAreFacingUp
	applymovement LIGHTHOUSE_ABNER, Movement_AbnerLighthouseLeave2
.end
	playsound SFX_EXIT_BUILDING
	disappear LIGHTHOUSE_ABNER
	clearevent EVENT_SUNSET_BAY_ABNER_GONE
	end
	
LighthouseKid1:
	faceplayer
	opentext
	writetext LighthouseKid1Text
	buttonsound
	spriteface LIGHTHOUSE_KID1, RIGHT
	spriteface LIGHTHOUSE_KID1_2, RIGHT
	closetext
	end	
	
LighthouseKid2:
	faceplayer
	opentext
	writetext LighthouseKid2Text
	buttonsound
	spriteface LIGHTHOUSE_KID2, LEFT
	spriteface LIGHTHOUSE_KID2_2, LEFT
	closetext
	end
	
AbnerRateDexAsm:
	farcall Rate
	ret
	
AbnerPickUpNoRoomRewards:
	checkevent EVENT_NO_ROOM_FOR_DEX_REWARD_1
	iftrue .get_reward_1
	checkevent EVENT_NO_ROOM_FOR_DEX_REWARD_3
	iffalse .end
;.get_reward_3
	writetext AbnerRewardFromLastTimeText
	waitbutton
.return
	checkcode VAR_PARTYCOUNT
	ifnotequal PARTY_LENGTH, .skip_box_check1
	callasm DexMilestoneCheckPCSpace
	iffalse .no_room
.skip_box_check1
	changetextboxspeaker
	farwritetext StdBlankText
	pause 6
	scall GetDexReward3
	changetextboxspeaker TEXTBOX_ABNER
	writetext AbnerExplainRewardText3
	clearevent EVENT_NO_ROOM_FOR_DEX_REWARD_3
	buttonsound
	farwritetext StdBlankText
	pause 6
.end
	end
.get_reward_1
	writetext AbnerRewardFromLastTimeText
	waitbutton
	checkcode VAR_PARTYCOUNT
	ifnotequal PARTY_LENGTH, .skip_box_check2
	callasm DexMilestoneCheckPCSpace
	iffalse .no_room
.skip_box_check2
	changetextboxspeaker
	farwritetext StdBlankText
	pause 6
	scall GetDexReward1
	changetextboxspeaker TEXTBOX_ABNER
	writetext AbnerExplainRewardText1
	clearevent EVENT_NO_ROOM_FOR_DEX_REWARD_1
	buttonsound
	farwritetext StdBlankText
	pause 6
	checkevent EVENT_NO_ROOM_FOR_DEX_REWARD_3
	iffalse .end
	writetext AbnerOtherRewardText
	waitbutton
	jump .return
.no_room
	farwritetext StdBlankText
	pause 6
	writetext AbnerExplainRewardNoRoomText2
	buttonsound
	farwritetext StdBlankText
	pause 6
	end

	
AbnerRateDex:
	callasm AbnerRateDexAsm
	if_equal 1, .rate1	;0-9
	if_equal 2, .rate2	;10-24
	if_equal 3, .rate3	;25-49
	if_equal 4, .rate4	;50-99
	if_equal 5, .rate5	;100-149
	if_equal 6, .rate6	;150-199
	if_equal 7, .rate7	;200-249
	if_equal 8, .rate8	;250-252
;.perfect
	scall CheckDexMilestone4
	scall CheckDexMilestone3
	scall CheckDexMilestone2
	scall CheckDexMilestone1
	farwritetext _OakRating09
	waitbutton
	special Diploma
	writetext AbnerExplainDiplomaText
	waitbutton
	endtext
.rate1
	farwritetext _OakRating01
	waitbutton
	endtext
.rate2
	farwritetext _OakRating02
	waitbutton
	endtext
.rate3
	farwritetext _OakRating03
	waitbutton
	endtext
.rate4
	farwritetext _OakRating04
	scall CheckDexMilestone1
	waitbutton
	endtext
.rate5
	farwritetext _OakRating05
	scall CheckDexMilestone2
	scall CheckDexMilestone1
	waitbutton
	endtext
.rate6
	farwritetext _OakRating06
	scall CheckDexMilestone3
	scall CheckDexMilestone2
	scall CheckDexMilestone1
	waitbutton
	endtext
.rate7
	farwritetext _OakRating07
	scall CheckDexMilestone4
	scall CheckDexMilestone3
	scall CheckDexMilestone2
	scall CheckDexMilestone1
	waitbutton
	endtext
.rate8
	farwritetext _OakRating08
	scall CheckDexMilestone4
	scall CheckDexMilestone3
	scall CheckDexMilestone2
	scall CheckDexMilestone1
	waitbutton
	endtext
	
CheckDexMilestone1:
	checkevent EVENT_DEX_REWARD_1
	iftrue .end
	writetext AbnerDexRewardText
	scall DexMilestoneReward1
.end
	end
	
CheckDexMilestone2:
	checkevent EVENT_DEX_REWARD_2
	iftrue .end
	buttonsound
	writetext AbnerDexRewardText
	scall DexMilestoneReward2
	checkevent EVENT_DEX_REWARD_1
	iftrue .end
	writetext AbnerNextRewardText
	scall DexMilestoneReward1
.end
	end
	
CheckDexMilestone3:
	checkevent EVENT_DEX_REWARD_3
	iftrue .check2
	buttonsound
	writetext AbnerDexRewardText
	scall DexMilestoneReward3
.check2
	checkevent EVENT_DEX_REWARD_2
	iftrue .end
	writetext AbnerNextRewardText
	scall DexMilestoneReward2
	checkevent EVENT_DEX_REWARD_1
	iftrue .end
	writetext AbnerNextRewardText
	scall DexMilestoneReward1
.end
	end
	
CheckDexMilestone4:
	checkevent EVENT_DEX_REWARD_4
	iftrue .check3
	buttonsound
	writetext AbnerDexRewardText
	scall DexMilestoneReward4
.check3
	checkevent EVENT_DEX_REWARD_3
	iftrue .check2
	writetext AbnerNextRewardText
	scall DexMilestoneReward3
.check2
	checkevent EVENT_DEX_REWARD_2
	iftrue .end
	writetext AbnerNextRewardText
	scall DexMilestoneReward2
	checkevent EVENT_DEX_REWARD_1
	iftrue .end
	writetext AbnerNextRewardText
	scall DexMilestoneReward1
.end
	end
	
DexMilestoneReward1:
	setevent EVENT_DEX_REWARD_1
	buttonsound
	checkcode VAR_PARTYCOUNT
	ifnotequal PARTY_LENGTH, .skip_box_check
	callasm DexMilestoneCheckPCSpace
	iffalse .no_room
.skip_box_check
	changetextboxspeaker
	farwritetext StdBlankText
	pause 6
	scall GetDexReward1
	changetextboxspeaker TEXTBOX_ABNER
	writetext AbnerExplainRewardText1
	waitbutton
	end
.no_room
	farwritetext StdBlankText
	pause 6
	writetext AbnerExplainRewardNoRoomText
	waitbutton
	setevent EVENT_NO_ROOM_FOR_DEX_REWARD_1
	end
	
DexMilestoneReward2:
	setevent EVENT_DEX_REWARD_2
	buttonsound
	changetextboxspeaker
	farwritetext StdBlankText
	pause 6
	verbosegiveitem EXP_CHARM
	changetextboxspeaker TEXTBOX_ABNER
	writetext AbnerExplainRewardText2
	waitbutton
	end
	
DexMilestoneReward3:
	setevent EVENT_DEX_REWARD_3
	buttonsound
	checkcode VAR_PARTYCOUNT
	ifnotequal PARTY_LENGTH, .skip_box_check
	callasm DexMilestoneCheckPCSpace
	iffalse .no_room
.skip_box_check
	changetextboxspeaker
	farwritetext StdBlankText
	pause 6
	scall GetDexReward3
	changetextboxspeaker TEXTBOX_ABNER
	writetext AbnerExplainRewardText3
	waitbutton
	end
.no_room
	farwritetext StdBlankText
	pause 6
	writetext AbnerExplainRewardNoRoomText
	waitbutton
	setevent EVENT_NO_ROOM_FOR_DEX_REWARD_3
	end
	
DexMilestoneReward4:
	setevent EVENT_DEX_REWARD_4
	buttonsound
	changetextboxspeaker
	farwritetext StdBlankText
	pause 6
	verbosegiveitem SHINY_CHARM
	changetextboxspeaker TEXTBOX_ABNER
	writetext AbnerExplainRewardText4
	waitbutton
	end
	
DexMilestoneCheckPCSpace:
	ld a, BANK(sBoxCount)
	call GetSRAMBank
	ld a, [sBoxCount]
	cp MONS_PER_BOX
	call CloseSRAM
	ld a, 0
	jr z, .finish
	ld a, 1
.finish
	ld [wScriptVar], a
	ret
	
GetDexReward1:
	checkscene
	ifequal VENUSAUR, GetCharmander
	ifequal BLASTOISE, GetBulbasaur
	ifequal CHARIZARD, GetSquirtle
	ifequal MEGANIUM, GetCyndaquil
	ifequal FERALIGATR, GetChikorita
	ifequal TYPHLOSION, GetTotodile
	end
	
GetDexReward3:
	checkscene
	ifequal VENUSAUR, GetChikorita
	ifequal BLASTOISE, GetTotodile
	ifequal CHARIZARD, GetCyndaquil
	ifequal MEGANIUM, GetBulbasaur
	ifequal FERALIGATR, GetSquirtle
	ifequal TYPHLOSION, GetCharmander
	end
	
AbnerRewardFromLastTimeText:
	text "I still have your"
	line "reward from last"
	cont "time."
	done
	
AbnerOtherRewardText:
	text "…And your other"
	line "reward, too!"
	done
	
AbnerExplainDiplomaText:
	text "You can hang that"
	line "certificate in"
	cont "your room."
	
	para "You should be"
	line "proud of your"
	cont "accomplishment."
	
	para "You are a true"
	line "#MON master!"
	done
	
AbnerExplainRewardNoRoomText:
	text "But…"
	
	para "You have no room"
	line "in your PC Box"
	cont "for this #MON…"
	
	para "I'll hold onto it"
	line "until you can make"
	cont "some space."
	done
	
AbnerExplainRewardNoRoomText2:
	text "You still don't"
	line "have room in your"
	cont "PC Box for your"
	cont "reward…"
	
	para "I'll hold onto it"
	line "until you can make"
	cont "some space."
	done
	
AbnerNextRewardText:
	text "<WAIT_S>Oh!<WAIT_S> You've done"
	line "enough for another"
	cont "reward!"
	done
	
AbnerDexRewardText:
	text "You've done enough"
	line "for a reward!"
	done
	
AbnerExplainRewardText1:
	text "It's one of the"
	line "#MON the PROF."
	cont "sent for you kids"
	cont "to pick from."
	
	para "Take good care of"
	line "it!"
	done
	
AbnerExplainRewardText2:
	text "That charm will"
	line "boost the amount"
	cont "EXP. POINTS you"
	cont "earn in battle!"
	
	para "You can turn its"
	line "effect off and on"
	cont "from your PACK."
	done
	
AbnerExplainRewardText3:
	text "It's the other"
	line "#MON the PROF."
	cont "sent."
	
	para "Take good care of"
	line "it!"
	done
	
AbnerExplainRewardText4:
	text "That charm will"
	line "boost the chance"
	cont "of encountering a"
	cont "SHINY #MON!"
	
	para "You can turn its"
	line "effect off and on"
	cont "from your PACK."
	done
	
Movement_EnterLighthouse:
	step_up
	step_up
	step_left
	step_up
	step_end
	
Movement_AbnerLighthouseWalk1:
	step_down
	step_end
	
Movement_AbnerLighthouseWalk2:
	step_left
	step_end
	
Movement_AbnerLighthouseWalk3:
	step_right
	step_right
	step_end
	
Movement_AbnerLighthouseWalk4:
	step_right
	step_end
	
Movement_AbnerLighthouseReturn:
	step_left
	step_left
	step_up
	step_end
	
Movement_LighthouseRivalEnters:
	step_sleep 20
	step_up
	step_up
	step_left
	step_left
	step_up
	step_end
	
Movement_LighthouseRivalLeaves:
	step_down
	step_down
	step_right
	step_down
	step_end
	
Movement_AbnerLighthouseLeave2:
	step_right
Movement_AbnerLighthouseLeave1:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end
	
SunsetCaptainFirstRidetoIslandText1:
	text "Ah, hello,"
	line "<PLAYER>."
	
	para "Your mother told"
	line "me that you need"
	cont "a ride to SUNBEAM"
	cont "ISLAND."
	
	para "Of course I can"
	line "take you there!"
	
	para "It might be a long"
	line "while before you"
	cont "can come back."
	
	para "You should take"
	line "care of anything"
	cont "you need to before"
	cont "we go."
	
	para "I'll go on ahead to"
	line "the docks and meet"
	cont "you there."
	done
	
SunsetCaptainFirstRidetoIslandText2:
	text "Ah, <PLAYER>!"
	
	para "What are you doing"
	line "here?"
	
	para "What's that?"
	
	para "A ride to SUNBEAM"
	line "ISLAND?"
	
	para "I wish you had"
	line "called."
	
	para "Anyway…"
	
	para "Of course I can"
	line "take you there!"
	
	para "It might be a long"
	line "while before you"
	cont "can come back."
	
	para "You should take"
	line "care of anything"
	cont "you need to before"
	cont "we go."
	
	para "I'll go on ahead to"
	line "the docks and meet"
	cont "you there."
	done
	
LighthouseGotRivalDexText:
	text "<PLAYER> received"
	line "<RIVAL>'s #DEX!"
	done
	
LighthousePutAwayRivalDexText:
	text "<PLAYER> put"
	line "<RIVAL>'s #DEX"
	cont "in the KEY POCKET."
	done
	
Lighthouse_GetDexText:
	text "<PLAYER> received"
	line "#DEX!"
	done
	
LighthouseAbnerText1:
	text "So nice of you to"
	line "finally join us,"
	cont "<PLAYER>."
	
	para "Now we're just"
	line "missing <RIVAL>,"
	
	para "and knowing him,"
	line "we could be here"
	cont "for hours waiting,"
	
	para "so let's just get"
	line "started…"
	
	para "Today marks the"
	line "first day in your"
	cont "journey as #MON"
	cont "TRAINERS!"
	
	para "This is a very im-"
	line "portant day for"
	cont "all of you and-"
	done
	
LighthouseAbnerText2:
	text "Congrats!"
	
	para "You are all now"
	line "#MON TRAINERS!"
	
	para "Go out and be"
	line "the best TRAINERS"
	cont "you can be."
	done
	
LighthouseAbnerText3:
	text "That's a great"
	line "idea, <RIVAL>."
	done
	
LighthouseAbnerText4:
	text "Oh, don't worry"
	line "about <RIVAL>."
	
	para "Some people are"
	line "overcompetitive."
	done
	
LighthouseAbnerTextGiveDex:
	text "Oh!<WAIT_M>"
	line "I almost forgot!"
	
	para "I am supposed to"
	line "give you kids each"
	cont "one of these."
	done
	
LighthouseAbnerText5:
	text "That #DEX will"
	line "keep track of the"
	cont "#MON you've seen"
	cont "and caught."
	
	para "<RIVAL> ran off"
	line "before I could"
	cont "give him his…"
	
	para "Do you think you"
	line "could take it with"
	cont "you?"
	
	para "<RIVAL> lives in"
	line "DAYBREAK VILLAGE"
	cont "to the NORTH."
	
	para "You're going that"
	line "way anyway, aren't"
	cont "you?"
	done
	
LighthouseAbnerText6:
	text "Anyway, <WAIT_S>you should"
	line "be on your way."
	
	para "I'm sure you'll"
	line "do great things!"
	done
	
LighthouseAbnerText7:
	text "<RIVAL>!"
	
	para "Late as usual."
	
	para "What's your excuse"
	line "this time?"
	done
	
LighthouseAbnerText8:
	text "Ahem…<WAIT_M>"
	line "I was saying…"
	done
	
LighthouseAbnerText9:
	text "The #MON LEAGUE"
	line "TOURNAMENT is"
	cont "fast approaching."
	
	para "The tournament is"
	line "held every 5 years"
	
	para "and is open to the"
	line "strongest TRAINERS"
	cont "across the REGION."
	
	para "That also extends"
	line "to any TRAINER who"
	cont "can collect eight"
	cont "LEAGUE GYM BADGES."
	
	para "These days, less"
	line "people consider"
	cont "themselves actual"
	cont "#MON TRAINERS."
	
	para "And those that do"
	line "aren't that serious"
	cont "about it,"
	
	para "treating it like"
	line "a mere hobby."
	
	para "That's why I'm"
	line "ecstatic that you"
	cont "kids are taking"
	cont "the GYM CHALLENGE!"
	
	para "…"
	
	para "I have in this"
	line "bag six rare"
	cont "#MON."

	para "They were sent"
	line "from PROF. SPRUCE's"
	cont "#MON LAB."
	
	para "Unfortunately, the"
	line "PROF. couldn't be"
	cont "here today,"
	
	para "so I am filling"
	line "in for him!"
	
	para "You only get to"
	line "pick one #MON,"
	cont "so choose wisely."
	
	para "<PLAYER>!"
	
	para "Why don't you"
	line "choose first?"
	done
	
LighthouseAbnerText10:
	text "You're just lucky"
	line "<PLAYER> was also"
	cont "running late,"
	
	para "or you might have"
	line "missed your chance"
	cont "to get a #MON."
	done
	
LighthouseAbnerText:
	text "These days, less"
	line "people consider"
	cont "themselves actual"
	cont "#MON TRAINERS."
	
	para "And those that do"
	line "aren't that serious"
	cont "about it,"
	
	para "treating it like"
	line "a mere hobby."
	
	para "That's why I'm"
	line "ecstatic that you"
	cont "kids are taking"
	cont "the GYM CHALLENGE!"
	done

LighthouseRivalText1:
	text "Heh!"
	
	para "Your #MON"
	line "looks weak,"
	cont "<PLAYER>."
	
	para "I bet mine could"
	line "wipe the floor"
	cont "with yours!"
	
	para "Why don't we have"
	line "a little battle"
	cont "to find out?"
	done
	
LighthouseRivalText2:
	text "This is gonna be"
	line "a piece of cake!"
	done
	
LighthouseRivalEntersText:
	text "…"
	done
	
LighthouseRivalEntersText2:
	text "Tch!"
	done
	
LighthouseRivalText_YouWon:
	text "Whatever!"
	
	para "I'm going to go"
	line "train my #MON."
	
	para "This won't happen"
	line "again!"
	done
	
LighthouseRivalText_YouLost:
	text "I knew I'd win."
	
	para "You'd better stay"
	line "out of my way if"
	cont "you know what's"
	cont "good for you."
	done
	
RivalPicksCharmanderText:
	text "<PLAYER> picked"
	line "CHIKORITA,"
	
	para "so I'll pick"
	line "CHARMANDER!"
	
	para "It looks much"
	line "stronger."
	done
	
RivalPicksSquirtleText:
	text "<PLAYER> picked"
	line "CYNDAQUIL,"
	
	para "so I'll pick"
	line "SQUIRTLE!"
	
	para "It looks much"
	line "stronger."
	done
	
RivalPicksBulbasaurText:
	text "<PLAYER> picked"
	line "TOTODILE,"
	
	para "so I'll pick"
	line "BULBASAUR!"
	
	para "It looks much"
	line "stronger."
	done
	
	
RivalPicksCyndaquilText:
	text "<PLAYER> picked"
	line "BULBASAUR,"
	
	para "so I'll pick"
	line "CYNDAQUIL!"
	
	para "It looks much"
	line "stronger."
	done
	
RivalPicksTotodileText:
	text "<PLAYER> picked"
	line "CHARMANDER,"
	
	para "so I'll pick"
	line "TOTODILE!"
	
	para "It looks much"
	line "stronger."
	done
	
RivalPicksChikoritaText:
	text "<PLAYER> picked"
	line "SQUIRTLE,"
	
	para "so I'll pick"
	line "CHIKORITA!"
	
	para "It looks much"
	line "stronger."
	done
	
Kid1PicksCharmanderText:
	text "Oh!"
	
	para "I want CHARMANDER!"
	line "It's so cute!"
	done
	
Kid1PicksSquirtleText:
	text "Oh!"
	
	para "I want SQUIRTLE!"
	line "It's so cute!"
	done
	
Kid1PicksBulbasaurText:
	text "Oh!"
	
	para "I want BULBASAUR!"
	line "It's so cute!"
	done
	
Kid1PicksCyndaquilText:
	text "Oh!"
	
	para "I want CYNDAQUIL!"
	line "It's so cute!"
	done
	
Kid1PicksTotodileText:
	text "Oh!"
	
	para "I want TOTODILE!"
	line "It's so cute!"
	done
	
Kid1PicksChikoritaText:
	text "Oh!"
	
	para "I want CHIKORITA!"
	line "It's so cute!"
	done
	
Kid2PicksCharmanderText:
	text "Yes!"
	
	para "No one took"
	line "CHARMANDER!"
	
	para "I'll take it!"
	done
	
Kid2PicksSquirtleText:
	text "Yes!"
	
	para "No one took"
	line "SQUIRTLE!"
	
	para "I'll take it!"
	done
	
Kid2PicksBulbasaurText:
	text "Yes!"
	
	para "No one took"
	line "BULBASAUR!"
	
	para "I'll take it!"
	done
	
Kid2PicksCyndaquilText:
	text "Yes!"
	
	para "No one took"
	line "CYNDAQUIL!"
	
	para "I'll take it!"
	done
	
Kid2PicksTotodileText:
	text "Yes!"
	
	para "No one took"
	line "TOTODILE!"
	
	para "I'll take it!"
	done
	
Kid2PicksChikoritaText:
	text "Yes!"
	
	para "No one took"
	line "CHIKORITA!"
	
	para "I'll take it!"
	done
	
LighthouseRivalWinText:
	text "WHAT?"
	
	para "How could I lose?"
	done

LighthouseRivalLoseText:
	text "Haha!"
	
	para "Looks like I'm the"
	line "better TRAINER!"
	done
	
LighthouseTakeCharmanderText:
	text "You'll take"
	line "CHARMANDER,<WAIT_S> the"
	cont "FIRE #MON?"
	done

LighthouseTakeSquirtleText:
	text "Do you want"
	line "SQUIRTLE,<WAIT_S> the"
	cont "WATER #MON?"
	done

LighthouseTakeBulbasaurText:
	text "So, you like"
	line "BULBASAUR,<WAIT_S> the"
	cont "GRASS #MON?"
	done
	
LighthouseTakeCyndaquilText:
	text "You'll take"
	line "CYNDAQUIL,<WAIT_S> the"
	cont "FIRE #MON?"
	done

LighthouseTakeTotodileText:
	text "Do you want"
	line "TOTODILE,<WAIT_S> the"
	cont "WATER #MON?"
	done

LighthouseTakeChikoritaText:
	text "So, you like"
	line "CHIKORITA,<WAIT_S> the"
	cont "GRASS #MON?"
	done
	
LighthousePokeBallText:
	text "I already gave"
	line "you a #MON."

	para "Everyone only"
	line "gets one."
	done

PickStarterText:
	text "Go ahead and"
	line "pick a #MON."
	
	para "Think it over"
	line "carefully."

	para "Your partner is"
	line "important."
	done
	
	
DidntChooseStarterText:
	text "Think it over"
	line "carefully."

	para "Your partner is"
	line "important."
	done

ReceivedStarterText:
	text "<PLAYER> received"
	line "@"
	text_from_ram wStringBuffer3
	text "!"
	done	

LighthouseKid1Text:
	text "Yippee!<WAIT_M>"
	line "We won!"
	done
	
LighthouseKid2Text:
	text "I can't believe"
	line "I lost…"
	done
	
LighthouseAbnerBeenToHouseText:
	text "I can't get up"
	line "to the top of"
	cont "the lighthouse!"
	
	para "I seem to have"
	line "locked the door to"
	cont "the elevator from"
	cont "the other side…"
	
	para "To make matters"
	line "worse, I dropped"
	cont "my key ring off of"
	cont "the cape."
	
	para "It's long gone at"
	line "the bottom of the"
	cont "ocean by now!"
	
	para "The basement is"
	line "the only way to"
	cont "the elevator now."
	
	para "There should be a"
	line "way in through a"
	cont "little grotto out"
	cont "on the cape."
	
	para "Could you run down"
	line "there and see if"
	cont "you can find a"
	cont "way up?"
	done
	
LighthouseAbnerBeenToHouseText2:
	text "The basement is"
	line "the only way to"
	cont "the elevator now."
	
	para "There should be a"
	line "way in through a"
	cont "little grotto out"
	cont "on the cape."
	
	para "Could you run down"
	line "there and see if"
	cont "you can find a"
	cont "way up?"
	done
	
LighthouseAbnerElevatorUnlockedText:
	text "<PLAYER>!"
	
	para "It's great to see"
	line "you!"
	
	para "How is your"
	line "journey going?"
	
	para "Say hi to your MOM"
	line "for me!"
	done
	
LighthouseAbnerKeyRingText:
	text "…"
	
	para "What in the world?"
	
	para "Is that my"
	line "LOST KEYRING?"
	
	para "You say you found"
	line "it at the bottom"
	cont "of the ocean?"
	
	para "What are the"
	line "chances?"
	
	para "Hmmmm…"
	
	para "It seems all the"
	line "important keys"
	cont "washed away."
	
	para "Ah, well."
	
	para "I have no need for"
	line "it now."
	done
