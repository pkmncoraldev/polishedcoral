SprucesLab_MapScriptHeader:
	db 0 ; scene scripts

	db 1 ; callbacks
	callback MAPCALLBACK_TILES, SpruceLabUnlockDoor

	db 3 ; warp events
	warp_def  9,  4, 6, SUNBEAM_ISLAND
	warp_def  9,  5, 6, SUNBEAM_ISLAND
	warp_def 0, 5, 1, SUNBEAM_RESERVE

	db 1 ; coord events
	xy_trigger 2, 1, 5, 0, SpruceLabComeBackInside, 0, 0

	db 6 ; bg events
	signpost 0, 5, SIGNPOST_READ, SpruceLabDoor
	signpost 0, 4, SIGNPOST_READ, SpruceLabOpenWindow
	signpost  1,  2, SIGNPOST_READ, SpruceLabPC
	signpost 3, 9, SIGNPOST_READ, SpruceLabTrashcan
	signpost  2,  0, SIGNPOST_READ, SpruceLabLockedDoor
	bg_event  9,  3, SIGNPOST_ITEM + TAPE_PLAYER, EVENT_MUSIC_SPRUCE

	db 8 ; object events
	person_event SPRITE_SPRUCE, 3, 3, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, SpruceLabSpruce, EVENT_SPRUCELAB_SPRUCE1_GONE
	person_event SPRITE_SPRUCE, 0, 5, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, SpruceLabSpruce, EVENT_SPRUCELAB_SPRUCE2_GONE
	person_event SPRITE_SPRUCE,  5,  8, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, SpruceLabSpruce, EVENT_SPRUCELAB_SPRUCE3_GONE
	person_event SPRITE_SNES, 5, 9, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SpruceLabMunchlaxSleep, EVENT_SPRUCELAB_MUNCH1_GONE
	object_event 9, 5, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, MUNCHLAX, -1, -1, PAL_NPC_BLUE, PERSONTYPE_SCRIPT, 0, SpruceLabMunchlax, EVENT_SPRUCELAB_MUNCH2_GONE
	person_event SPRITE_SNES, 5, 0, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SpruceLabMunchlaxSleep, EVENT_SPRUCELAB_MUNCH3_GONE
	object_event  0,  5, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, MUNCHLAX, -1, -1, PAL_NPC_BLUE, PERSONTYPE_SCRIPT, 0, SpruceLabMunchlax, EVENT_SPRUCELAB_MUNCH4_GONE
	hiddentape_event 9, 3, MUSIC_SPRUCE, 1, EVENT_MUSIC_SPRUCE

	const_def 1 ; object constants
	const SPRUCELAB_SPRUCE1
	const SPRUCELAB_SPRUCE2
	const SPRUCELAB_SPRUCE3
	const SPRUCELAB_MUNCHLAX1
	const SPRUCELAB_MUNCHLAX2
	const SPRUCELAB_MUNCHLAX3
	const SPRUCELAB_MUNCHLAX4

SpruceLabUnlockDoor:
	checkevent EVENT_TALKED_TO_SPRUCE
	iffalse .end
	changeblock $4, $0, $24
.end
	return
	
SpruceLabLockedDoor:
	jumptext SpruceLabLockedDoorText
	
SpruceLabPlayedFluteForMunch::
	special SaveMusic
	special Special_FadeOutMusic
	pause 20
	writetext SpruceLabPokeFluteText4
	playsound SFX_POKEFLUTE
	waitsfx
	special RestoreMusic
	closetext
	wait 10
	appear SPRUCELAB_MUNCHLAX4
	closetext
	wait 5
	disappear SPRUCELAB_MUNCHLAX3
	opentext TEXTBOX_POKEMON, MUNCHLAX
	writetext SpruceLabMunchlaxText3
	cry MUNCHLAX
	waitsfx
	buttonsound
	changetextboxspeaker
	writetext SpruceLabPokeFluteText3
	waitbutton
	writetext SpruceLabPokeFluteText5
	waitbutton
	setevent EVENT_DECO_MUNCHLAX_DOLL
	writetext GiveMunchDollText
	playsound SFX_ITEM
	waitsfx
	writetext PutAwayMunchDollText
	waitbutton
	closetext
	end
	
SpruceLabSpruce:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftrue .repeatorbspeech
	checkevent EVENT_NO_ROOM_FOR_PROF_ORB
	iftrue .tryorbagain
	checkevent EVENT_SPRUCE_CAN_GET_ORB
	iftrue .orbspeech
	checkevent EVENT_TALKED_TO_SPRUCE
	iftrue .alreadytalked
	setevent EVENT_TALKED_TO_SPRUCE
	setevent EVENT_SPRUCELAB_SPRUCE1_GONE
	faceplayer
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText1
	waitbutton
	closetext
	checkcode VAR_FACING
	if_equal LEFT, .YouAreFacingLeft
	follow SPRUCELAB_SPRUCE1, PLAYER
	applymovement SPRUCELAB_SPRUCE1, Movement_SpruceLabSpruce1
	jump .cont
.YouAreFacingLeft
	applymovement SPRUCELAB_SPRUCE1, Movement_SpruceLabSpruce2
	follow SPRUCELAB_SPRUCE1, PLAYER
	applymovement SPRUCELAB_SPRUCE1, Movement_SpruceLabSpruce3
.cont
	stopfollow
	spriteface PLAYER, UP
	pause 7
	playsound SFX_WALL_OPEN
	pause 7
	faceplayer
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText2
	waitbutton
	closetext
	dotrigger $1
	changeblock $5, $0, $24
	applymovement SPRUCELAB_SPRUCE1, Movement_SpruceLabSpruce4
	spriteface SPRUCELAB_SPRUCE1, LEFT
	applymovement PLAYER, Movement_SpruceLabPlayer1
	warpcheck
	end
.alreadytalked
	checkevent EVENT_BEAT_LEAGUE
	iftrue .beat_league
	checkevent EVENT_SNARE_ASLEEP
	iftrue .snare_asleep
	checkevent EVENT_GOT_HM08_ROCK_CLIMB
	iftrue .got_rock_climb
	jumptextfaceplayer TEXTBOX_SPRUCE, SpruceLabSpruceText18
.snare_asleep
	jumptextfaceplayer TEXTBOX_SPRUCE, SpruceLabSpruceText8
.beat_league
	checkevent EVENT_ABNER_CAN_CHECK_DEX
	iffalse .talk_about_abner_dex
.got_rock_climb
	jumptextfaceplayer TEXTBOX_SPRUCE, SpruceLabSpruceText9
.talk_about_abner_dex
	checkevent EVENT_SPRUCE_CALLED_ABOUT_ABNER_DEX_STUFF_MORE_WORDS
	iftrue .rexplain_abner_dex
	setevent EVENT_SPRUCE_CALLED_ABOUT_ABNER_DEX_STUFF_MORE_WORDS
	callasm ClearAbnerDexStepsAsm
	specialphonecall SPECIALCALL_NONE
	jumptextfaceplayer TEXTBOX_SPRUCE, SpruceLabSpruceText19
.rexplain_abner_dex
	jumptextfaceplayer TEXTBOX_SPRUCE, SpruceLabSpruceText20
.tryorbagain
	faceplayer
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText17
	waitbutton
	jump .getorb
.orbspeech
	faceplayer
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText14
	waitbutton
.getorb
	changetextboxspeaker
	checkevent EVENT_ARTICUNO_ACTIVE
	iftrue .articuno_active
	verbosegiveitem ARTICUNO_ITEM
	iffalse .no_room
	jump .orb_cont
.articuno_active
	verbosegiveitem ZAPDOS_ITEM
	iffalse .no_room
.orb_cont
	changetextboxspeaker TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText15
	waitbutton
	closetext
	clearevent EVENT_NO_ROOM_FOR_PROF_ORB
	clearevent EVENT_SPRUCE_CAN_GET_ORB
	clearevent EVENT_SPRUCE_CAN_RECALL_ABOUT_ANCIENTBALL
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	setevent EVENT_GOT_PROF_ORB
	clearevent EVENT_MUSEUM_ABIE_GONE
	end
.no_room
	changetextboxspeaker TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText16
	waitbutton
	closetext
	setevent EVENT_NO_ROOM_FOR_PROF_ORB
	end
.repeatorbspeech
	faceplayer
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText15
	waitbutton
	closetext
	end
	
ClearAbnerDexStepsAsm:
	ld a, $ff
	ld [wBikeUpgradeSteps], a
	ld a, $ff
	ld [wBikeUpgradeSteps + 1], a
	ret
	
SpruceLabComeBackInside:
	setevent EVENT_ISLAND_BOATMAN
	applymovement PLAYER, Movement_SpruceLabPlayer2
	pause 14
	playsound SFX_ENTER_DOOR
	appear SPRUCELAB_SPRUCE2
	priority SPRUCELAB_SPRUCE2, HIGH_PRIORITY
	spriteface PLAYER, UP
	pause 7
	applymovement SPRUCELAB_SPRUCE2, Movement_SpruceLabSpruce5
	spriteface PLAYER, DOWN
	spriteface SPRUCELAB_SPRUCE2, UP
	
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText3
	waitbutton
	closetext
	spriteface SPRUCELAB_SPRUCE2, DOWN
	pause 20
	spriteface SPRUCELAB_SPRUCE2, LEFT
	pause 20
	spriteface SPRUCELAB_SPRUCE2, RIGHT
	pause 20
	playsound SFX_PAY_DAY
	showemote EMOTE_SHOCK, SPRUCELAB_SPRUCE2, 15
	pause 7
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText4
	waitbutton
	closetext
	follow SPRUCELAB_SPRUCE2, PLAYER
	applymovement SPRUCELAB_SPRUCE2, Movement_SpruceLabSpruce6
	stopfollow
	spriteface SPRUCELAB_SPRUCE2, RIGHT
	pause 5
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText5
	waitbutton
	closetext
	spriteface PLAYER, DOWN
	applymovement SPRUCELAB_SPRUCE2, Movement_SpruceLabSpruce8
	pause 30
	applymovement SPRUCELAB_SPRUCE2, Movement_SpruceLabSpruce9
	spriteface SPRUCELAB_SPRUCE2, UP
	opentext
	writetext SpruceLabSpruceText10
	waitbutton
	closetext
	spriteface PLAYER, RIGHT
	spriteface SPRUCELAB_SPRUCE2, RIGHT
	special SaveMusic
	special Special_FadeOutMusic
	pause 20
	opentext
	writetext SpruceLabPokeFluteText1
	playsound SFX_POKEFLUTE
	waitsfx
	special RestoreMusic
	writetext SpruceLabPokeFluteText2
	appear SPRUCELAB_MUNCHLAX2
	waitbutton
	closetext
	wait 5
	disappear SPRUCELAB_MUNCHLAX1
	opentext TEXTBOX_POKEMON, MUNCHLAX
	writetext SpruceLabMunchlaxText3
	cry MUNCHLAX
	waitsfx
	buttonsound
	changetextboxspeaker
	writetext SpruceLabPokeFluteText3
	waitbutton
	closetext
	pause 5
	spriteface PLAYER, DOWN
	spriteface SPRUCELAB_SPRUCE2, UP
	pause 5
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText6
	waitbutton
	closetext
	pause 10
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText11
	waitbutton
	closetext
	spriteface SPRUCELAB_SPRUCE2, DOWN
	pause 70
	spriteface SPRUCELAB_SPRUCE2, UP
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText7
	waitbutton
	changetextboxspeaker
	verbosegiveitem POKE_FLUTE
	closetext
	follow SPRUCELAB_SPRUCE2, PLAYER
	applymovement SPRUCELAB_SPRUCE2, Movement_SpruceLabSpruce7
	spriteface SPRUCELAB_SPRUCE2, DOWN
	stopfollow
	pause 5
	opentext TEXTBOX_SPRUCE
	writetext SpruceLabSpruceText8
	waitbutton
	closetext
	setevent EVENT_SUNBEAM_SPRUCE_GONE
	setevent EVENT_SPRUCELAB_SPRUCE2_GONE
	setevent EVENT_SPRUCELAB_MUNCH1_GONE
	setevent EVENT_SPRUCELAB_MUNCH2_GONE
	clearevent EVENT_SPRUCELAB_MUNCH3_GONE
	clearevent EVENT_SPRUCELAB_SPRUCE1_GONE
	setevent EVENT_SPRUCELAB_SPRUCE3_GONE
	setevent EVENT_GOT_POKEFLUTE
	clearevent EVENT_FIRST_TRIP_TO_ISLAND
	clearevent EVENT_LAKEHOUSE_SOFTLOCK_PREVENTION
	domaptrigger SUNBEAM_RESERVE, $1
	dotrigger $1
	end

SpruceLabMunchlaxSleep:
	opentext TEXTBOX_POKEMON, MUNCHLAX
	writetext SpruceLabMunchlaxText1
	waitbutton
	changetextboxspeaker
	writetext SpruceLabMunchlaxText2
	waitbutton
	closetext
	end
	
SpruceLabMunchlax:
	opentext TEXTBOX_POKEMON, MUNCHLAX
	writetext SpruceLabMunchlaxText3
	cry MUNCHLAX
	waitsfx
	waitbutton
	closetext
	end
	
SpruceLabDoor:
	checkevent EVENT_TALKED_TO_SPRUCE
	iftrue .unlocked
	jumptext SpruceLabDoorText1
.unlocked
	jumptext SpruceLabDoorText2
	
SpruceLabOpenWindow:
	jumptext SpruceLabOpenWindowText
	
SpruceLabPC:
	jumptext SpruceLabPCText
	
SpruceLabTrashcan:
	jumptext SpruceLabTrashcanText
	
SpruceLabLockedDoorText:
	text "It's locked."
	done
	
SpruceLabSpruceText1:
	text "Ah! <PLAYER>!"
	
	para "You came!"
	
	para "How is the #MON"
	line "I sent for you?"
	
	para "Doing well, I"
	line "hope."
	
	para "Anyway, <WAIT_S>let me"
	line "show you around."
	
	para "Follow me!"
	done
	
SpruceLabSpruceText2:
	text "We'll start"
	line "outside."
	
	para "After you."
	done
	
SpruceLabSpruceText3:
	text "Well, that's it for"
	line "the reserve."
	
	para "…<WAIT_L>Oh!"
	
	para "I almost forgot to"
	line "introduce you to"
	cont "my assistant."
	
	para "Now where could he"
	line "be?"
	done
	
SpruceLabSpruceText4:
	text "Ah! <WAIT_M>There he is!"
	done
	
SpruceLabSpruceText5:
	text "Ah ha!"
	
	para "Seems like he's"
	line "fallen asleep"
	cont "again."
	
	para "I have just the"
	line "thing!"
	
	para "Please wait here"
	line "for a moment."
	done
	
SpruceLabSpruceText6:
	text "A song played on"
	line "this will wake any"
	cont "#MON from even"
	cont "the deepest"
	cont "slumber."
	
	para "Strangely though,"
	line "some people say"
	cont "that the soothing"
	cont "sound actually"
	cont "makes them MORE"
	cont "sleepy!"
	done
	
SpruceLabSpruceText7:
	text "Well then!<WAIT_M>"
	line "It's decided!"
	
	para "I'll entrust the"
	line "#FLUTE to you,"
	cont "<PLAYER>!"
	
	para "Use it with care."
	done
	
SpruceLabSpruceText8:
	text "I suppose you're"
	line "headed to your"
	cont "next GYM battle."
	
	para "Head back NORTH to"
	line "STARGLOW VALLEY."
	
	para "There are two GYMS"
	line "EAST of there."
	
	para "One in EVENTIDE"
	line "VILLAGE to the"
	cont "SOUTHEAST,"
	
	para "and one in TWINKLE"
	line "TOWN to the NORTH-"
	cont "EAST."
	
	para "Whichever you"
	line "tackle next is"
	cont "up to you."
	
	para "A small word of"
	line "advice, however:"
	
	para "If you find your-"
	line "self struggling"
	cont "with one of them,"
	
	para "why not move on"
	line "and try the other?"
	
	para "Anyway, thank you"
	line "for visiting!"
	
	para "Do call me if you"
	line "need anything."
	done
	
SpruceLabSpruceText9:
	text "Hello, <PLAYER>."
	
	para "What brings you"
	line "by today?"
	
	para "Make yourself at"
	line "home."
	done
	
SpruceLabSpruceText10:
	text "Here we are."
	
	para "The #FLUTE."
	
	para "Watch this!"
	done

SpruceLabSpruceText11:
	text "What's that?"
	
	para "A SNORLAX is"
	line "sleeping and"
	cont "blocking the way"
	cont "near STARGLOW"
	cont "VALLEY?"
	
	para "The #FLUTE"
	line "would surely wake"
	cont "it and clear the"
	cont "path."
	
	para "Hmm…"
	done
	
SpruceLabSpruceText12:
	text "Follow me!"
	done
	
SpruceLabSpruceText13:
	text "Next up, <WAIT_S>this"
	line "machine will heal"
	cont "your #MON."
	
	para "It's just like the"
	line "machines in the"
	cont "#MON CENTER!"
	
	para "Give it a try!"
	
	para "Go ahead and put"
	line "your #BALLs in"
	cont "the machine."
	done
	
SpruceLabSpruceText14:
	text "<PLAYER>!<WAIT_S>"
	line "It's wonderful!"
	
	para "I heard about the"
	line "ancient #BALL"
	cont "you discovered!"
	
	para "Amazing!"
	
	para "…<WAIT_L>What's with that"
	line "look?"
	
	para "Are you confused"
	line "as to how I heard?"
	
	para "Well, you see,"
	line "DR. ABIEGAIL is"
	cont "my daughter!"
	
	para "Before my current"
	line "work with the"
	cont "#MON reserve,"
	
	para "I used to conduct"
	line "research at the"
	cont "OBSCURA MUSEUM."
	
	para "My focus was on"
	line "the relationship"
	cont "between ancient"
	cont "man and #MON."
	
	para "Our contemporary"
	line "understanding is"
	cont "that the #BALL"
	cont "was a relatively"
	cont "recent invention,"
	
	para "and that the idea"
	line "of catching"
	cont "#MON originated"
	cont "a few hundred"
	cont "years ago."

	para "My work attempted"
	line "to prove that this"
	cont "wasn't the case,"
	
	para "and that a device"
	line "close to a modern"
	cont "#BALL existed"
	cont "in ancient times."
	
	para "After I retired,"
	line "ABIE followed in"
	cont "my footsteps and"
	cont "carried on my"
	cont "work."
	
	para "That ball of yours"
	line "was the missing"
	cont "piece to my life's"
	cont "research!"
	
	para "I don't know how I"
	line "can thank you,"
	cont "<PLAYER>."
	
	para "I won't take up any"
	line "more of your time"
	cont "with my talking,"
	
	para "but I do have"
	line "something to show"
	cont "my thanks."
	done
	
SpruceLabSpruceText15:
	text "It's said that ORB"
	line "summons a rare and"
	cont "powerful #MON"
	cont "in the ONWA KEYS."
	
	para "I'm unsure if"
	line "there's any merit"
	cont "to that rumor,"
	
	para "but I can't think"
	line "of anyone more"
	cont "qualified to find"
	cont "out than you."
	
	para "…"
	
	para "Thank you again"
	line "for everything,"
	cont "<PLAYER>."
	done
	
SpruceLabSpruceText16:
	text "You don't have"
	line "room for my"
	cont "gift!"
	
	para "Please make some"
	line "room."
	
	para "This is important!"
	done
	
SpruceLabSpruceText17:
	text "Have you made"
	line "some room?"
	
	para "Take it.<WAIT_S>"
	line "It's yours."
	done
	
SpruceLabSpruceText18:
	text "That #FLUTE…"
	
	para "A song played on"
	line "it will wake any"
	cont "#MON from even"
	cont "the deepest"
	cont "slumber."
	
	para "Strangely though,"
	line "some people say"
	cont "that the soothing"
	cont "sound actually"
	cont "makes them MORE"
	cont "sleepy!"
	done
	
SpruceLabSpruceText19:
	text "<PLAYER>!"
	
	para "Congratulations!"
	
	para "I was in the crowd"
	line "cheering you on."
	
	para "To think one of"
	line "you children would"
	cont "be the next ONWA"
	cont "LEAGUE CHAMPION!"
	
	para "Anyway, I know"
	line "you're probably"
	cont "busy, so I won't"
	cont "keep you long."
	
	para "You remember old"
	line "CAP'N ABNER, yes?"
	
	para "He should be at"
	line "the lighthouse"
	cont "where you got your"
	cont "first #MON."
	
	para "Could you please"
	line "pay him a visit"
	cont "when you can?"
	
	para "I believe he has"
	line "a favor to ask"
	cont "you."
	done
	
SpruceLabSpruceText20:
	text "Please pay ABNER"
	line "a visit when you"
	cont "can."
	
	para "Surely you know"
	line "where the light-"
	cont "house is."
	
	para "It's just EAST"
	line "of SUNSET BAY."
	
	para "Hurry along."
	done
	
GiveMunchDollText:
	text "<PLAYER> received"
	line "MUNCHLAX DOLL!"
	done
	
PutAwayMunchDollText:
	text "MUNCHLAX DOLL"
	line "was sent to the PC"
	cont "in <PLAYER>'s room."
	done
	
SpruceLabPokeFluteText1:
	text "SPRUCE played the"
	line "#FLUTE."
	done
	
SpruceLabPokeFluteText2:
	text "Now that's a"
	line "catchy tune!"
	done
	
SpruceLabPokeFluteText3:
	text "MUNCHLAX is"
	line "wide awake!"
	done
	
SpruceLabPokeFluteText4:
	text "<PLAYER> played the"
	line "# FLUTE."
	done
	
SpruceLabPokeFluteText5:
	text "It's clutching"
	line "something in its"
	cont "hand."
	
	para "It offers it to"
	line "you."
	done
	
SpruceLabMunchlaxText1:
	text "Muuunch…"
	done
	
SpruceLabMunchlaxText2:
	text "It's sleeping"
	line "soundly."
	done
	
SpruceLabMunchlaxText3:
	text "Lax! Lax!"
	done
	
SpruceLabDoorText1:
	text "It's locked!"
	done
	
SpruceLabDoorText2:
	text "It's unlocked!"
	done
	
SpruceLabOpenWindowText:
	text "The window's open."

	para "A pleasant breeze"
	line "is blowing in."
	done
	
SpruceLabPCText:
	text "There's an e-mail"
	line "on screen from a"
	cont "“PROF. HILL.”"
	done
	
SpruceLabTrashcanText:
	text "It's half full of"
	line "empty purified"
	cont "water bottles."
	done
	
Movement_SpruceLabSpruce1:
	step_right
	step_right
	step_up
	step_up
	step_end
	
Movement_SpruceLabSpruce2:
	step_up
	step_right
	step_end
	
Movement_SpruceLabSpruce3:
	step_right
	step_up
	step_end
	
Movement_SpruceLabSpruce4:
	step_right
	step_end
	
Movement_SpruceLabSpruce5:
	step_down
	step_left
	step_down
	step_down
	step_right
	step_end
	
Movement_SpruceLabSpruce6:
	step_down
	step_right
	step_right
	step_right
	step_down
	step_end
	
Movement_SpruceLabSpruce7:
	step_left
	step_left
	step_left
	step_left
	step_left
	step_up
	step_up
	step_end
	
Movement_SpruceLabSpruce8:
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_end
	
Movement_SpruceLabSpruce9:
	step_right
	step_right
	step_right
	step_right
	step_right
	step_right
	step_end
	
Movement_SpruceLabSpruce10:
	step_right
	step_down
	step_right
	step_right
	step_right
	step_right
	step_down
	step_end
	
Movement_SpruceLabSpruce11:
	step_left
	step_left
	step_up
	step_end
	
Movement_SpruceLabPlayer1:
	step_up
	step_up
	step_end
	
Movement_SpruceLabPlayer2:
	step_down
	step_end
	
Movement_SpruceLabPlayer3:
	step_left
	step_up
	step_end
	