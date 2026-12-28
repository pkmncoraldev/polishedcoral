PokemonLeagueInside_MapScriptHeader:
	db 0 ; scene scripts

	db 0 ; callbacks

	db 4 ; warp events
	warp_def 19,  7, 1, POKEMON_LEAGUE_OUTSIDE
	warp_def 19,  8, 2, POKEMON_LEAGUE_OUTSIDE
	warp_def -1, -1, 1, POKEMON_LEAGUE_ARENA
	warp_def  3, 13, 1, POKEMON_LEAGUE_ARENA

	db 0 ; coord events

	db 3 ; bg events
	signpost -1, -1, SIGNPOST_READ, PokemonLeagueInsideTest
	signpost -1, -1, SIGNPOST_READ, PokemonLeagueInsideClerk
	signpost  3,  8, SIGNPOST_READ, PokemonLeagueInsideClerk

	db 15 ; object events
	person_event SPRITE_RECEPTIONIST, -1, -1, SPRITEMOVEDATA_TILE_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideClerk, -1
	person_event SPRITE_RECEPTIONIST,  2,  8, SPRITEMOVEDATA_TILE_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideClerk, -1
	person_event SPRITE_OFFICER,  4,  3, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideGuard1, -1
	person_event SPRITE_OFFICER,  4, 13, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideGuard2, -1
	person_event SPRITE_REDS_MOM, 15, 12, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC1_2, -1
	person_event SPRITE_CUTE_GIRL, 16, 12, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC1_2, -1
	person_event SPRITE_CHILD, 10,  3, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC3, -1
	person_event SPRITE_BIRD_KEEPER,  4,  2, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC4, -1
	person_event SPRITE_PONYTAIL,  5,  2, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC5, -1
	person_event SPRITE_GENTLEMAN,  6,  2, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC6, -1
	person_event SPRITE_FAT_GUY,  8, 14, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC7, -1
	person_event SPRITE_POKEFAN_F, 10, 10, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, (1 << 3) | PAL_OW_TEAL, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC8_9, -1
	person_event SPRITE_COOL_DUDE, 10, 11, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC8_9, -1
	person_event SPRITE_POKEFAN_M, 11,  1, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC10, -1
	person_event SPRITE_YOUNGSTER, 16,  4, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideNPC11, -1


PokemonLeagueInsideNPC1_2:
	applyonemovement 5, turn_step_down
	stopfollow
	opentext
	writetext PokemonLeagueInsideNPC1Text
	waitbutton
	closetext
	pause 5
	applyonemovement 6, turn_step_up
	stopfollow
	opentext
	writetext PokemonLeagueInsideNPC2Text
	waitbutton
	endtext
	
PokemonLeagueInsideNPC1Text:
	text "We need to get"
	line "a move on!"
	
	para "Look at how long"
	line "the line is!"
	
	para "We're not going to"
	line "get good seats!"
	done
	
PokemonLeagueInsideNPC2Text:
	text "Our seats were"
	line "assigned when we"
	cont "got our tickets…"
	done
	
PokemonLeagueInsideNPC3:
	jumptextfaceplayer PokemonLeagueInsideNPC3Text
	
PokemonLeagueInsideNPC3Text:
	text "You're gonna be"
	line "in the tourney?"
	
	para "Wow!<WAIT_S>"
	line "That's so cool!"
	
	para "Could you sign"
	line "this for me?"
	
	para "I'm gonna cheer"
	line "for you, ok?"
	done
	
PokemonLeagueInsideNPC4:
	faceplayer
	opentext
	writetext PokemonLeagueInsideNPC4Text
	waitbutton
	closetext
	spriteface 8, UP
	end
	
PokemonLeagueInsideNPC4Text:
	text "I can't wait to"
	line "get inside and"
	cont "sit down…"
	done
	
PokemonLeagueInsideNPC5:
	faceplayer
	opentext
	writetext PokemonLeagueInsideNPC5Text
	waitbutton
	closetext
	spriteface 9, UP
	end
	
PokemonLeagueInsideNPC5Text:
	text "Hey!<WAIT_S>"
	line "No cutting!"
	
	para "Go to the back"
	line "of the line!"
	done
	
PokemonLeagueInsideNPC6:
	faceplayer
	opentext
	writetext PokemonLeagueInsideNPC6Text
	waitbutton
	closetext
	spriteface 10, UP
	end

PokemonLeagueInsideNPC6Text:
	text "I say!"
	
	para "This line doesn't"
	line "seem to be moving"
	cont "at all!"
	done
	
PokemonLeagueInsideNPC7:
	jumptextfaceplayer PokemonLeagueInsideNPC7Text
	
PokemonLeagueInsideNPC7Text:
	text "I've heard that"
	line "ANDRE, the last"
	cont "CHAMPION, will be"
	cont "competing."
	
	para "As far as I know,"
	line "no one has seen"
	cont "or heard from him"
	cont "in five years!"
	done
	
PokemonLeagueInsideNPC8_9:
	applyonemovement 12, turn_step_right
	stopfollow
	opentext
	writetext PokemonLeagueInsideNPC8Text
	waitbutton
	closetext
	pause 5
	applyonemovement 13, turn_step_left
	stopfollow
	opentext
	writetext PokemonLeagueInsideNPC9Text
	waitbutton
	endtext
	
PokemonLeagueInsideNPC8Text:
	text "I can't belive we're"
	line "here!"
	
	para "We're really gonna"
	line "get to see it in"
	cont "person this time!"
	done
	
PokemonLeagueInsideNPC9Text:
	text "This is so"
	line "exciting!"
	
	para "Maybe we'll even"
	line "show up on TV!"
	done
	
PokemonLeagueInsideNPC10:
	jumptextfaceplayer PokemonLeagueInsideNPC10Text
	
PokemonLeagueInsideNPC10Text:
	text "I brought my kiddo"
	line "to see the tourney"
	cont "in person."
	
	para "It's all he's talked"
	line "about for months!"
	done
	
PokemonLeagueInsideNPC11:
	jumptextfaceplayer PokemonLeagueInsideNPC11Text
	
PokemonLeagueInsideNPC11Text:
	text "I've decided!"
	
	para "I'm definitely"
	line "going to qualify"
	cont "for the next"
	cont "TOURNAMENT!"
	done

PokemonLeagueInsideClerk:
	opentext
	writetext PokemonLeagueInsideClerkText1
	waitbutton
	closetext
	end
	
PokemonLeagueInsideGuard1:
	faceplayer
	opentext
	writetext PokemonLeagueInsideGuard1Text
	waitbutton
	closetext
	spriteface 3, DOWN
	end
	
PokemonLeagueInsideGuard2:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_LEAGUE_GUARD
	iftrue .talked
	writetext PokemonLeagueInsideGuard2Text1
	waitbutton
	checkevent EVENT_PLAYER_IS_CORA
	iftrue .girl
	checkevent EVENT_PLAYER_IS_PIPPI
	iftrue .girl
	checkevent EVENT_PLAYER_IS_LEAF
	iftrue .girl
	checkevent EVENT_PLAYER_IS_KRIS
	iftrue .girl
	writetext PokemonLeagueInsideFlashedTextBoy
	jump .cont
.girl
	writetext PokemonLeagueInsideFlashedTextGirl
.cont
	playsound SFX_LEVEL_UP 
	waitsfx
	writetext PokemonLeagueInsideGuard2Text2
	yesorno
	iffalse .no
.yes
	closetext
	checkcode VAR_FACING
	if_equal RIGHT, .youarefacingright
	if_equal LEFT, .youarefacingleft
	applyonemovement 4, slow_step_left
	spriteface 4, RIGHT
	pause 5
	applymovement PLAYER, Movement_LeagueWalktoDoor3
	jump .start
.youarefacingright
	applyonemovement 4, slow_step_right
	spriteface 4, LEFT
	pause 5
	applymovement PLAYER, Movement_LeagueWalktoDoor1
	jump .start
.youarefacingleft
	applyonemovement 4, slow_step_left
	spriteface 4, RIGHT
	pause 5
	applymovement PLAYER, Movement_LeagueWalktoDoor2
.start
	jump PokemonLeagueInsideTest
	end
.talked
	writetext PokemonLeagueInsideGuard2Text3
	yesorno
	iffalse .no
	jump .yes
.no
	writetext PokemonLeagueInsideGuard2TextNo
	waitbutton
	closetext
	setevent EVENT_TALKED_TO_LEAGUE_GUARD
	end
	
PokemonLeagueInsideClerkText1:
	text "Welcome to the"
	line "#MON LEAGUE"
	cont "TOURNAMENT!"
	
	para "Please have your"
	line "ticket ready and-"
	
	para "Ah!<WAIT_S>"
	line "Wait a sec!"
	
	para "You're a"
	line "competitor, not"
	cont "a spectator!"
	
	para "Congratulations"
	line "on qualifying!"
	
	para "Make sure you and"
	line "your #MON are"
	cont "ready to go."
	
	para "Then talk to the"
	line "man by the door"
	cont "on the right."
	
	para "Good luck!"
	done

PokemonLeagueInsideGuard1Text:
	text "Please have your"
	line "ticket ready."
	
	para "You don't have"
	line "a ticket?"
	
	para "You can't enter"
	line "without one…"
	done
	
PokemonLeagueInsideGuard2Text1:
	text "This door is for"
	line "the competetors."
	
	para "Only those with a"
	line "special invite are"
	cont "allowed inside."
	done
	
PokemonLeagueInsideGuard2Text2:
	text "Ah!"
	
	para "Eight ONWA LEAGUE"
	line "BADGES!"
	
	para "You qualify!"
	
	para "Once you enter"
	line "this door, we'll"
	cont "get started."
	
	para "You won't be able"
	line "to leave until the"
	cont "tourney is over."
	
	para "You should take"
	line "care of anything"
	cont "you need to do"
	cont "first."
	
	para "Are you ready?"
	done
	
PokemonLeagueInsideGuard2Text3:
	text "Once you enter"
	line "this door, we'll"
	cont "get started."
	
	para "You won't be able"
	line "to leave until the"
	cont "tourney is over."
	
	para "You should take"
	line "care of anything"
	cont "you need to do"
	cont "first."
	
	para "Are you ready?"
	done
	
PokemonLeagueInsideGuard2TextNo:
	text "Let me know when"
	line "you are ready to"
	cont "start."
	done
	
PokemonLeagueInsideFlashedTextBoy:
	text "<PLAYER> flashed"
	line "his BADGES."
	done
	
PokemonLeagueInsideFlashedTextGirl:
	text "<PLAYER> flashed"
	line "her TRAINER CARD"
	cont "and BADGES."
	done
	
Movement_LeagueWalktoDoor1:
	slow_step_right
	slow_step_up
	step_end
	
Movement_LeagueWalktoDoor2:
	slow_step_left
	slow_step_up
	step_end
	
Movement_LeagueWalktoDoor3:
	slow_step_up
	slow_step_up
	step_end

PokemonLeagueInsideTest:
;	callasm DetermineTourneyBracket
	playsound SFX_ENTER_DOOR
	special FadeOutPalettes
	waitsfx
	special Special_FadeOutMusic
	applyonemovement PLAYER, hide_person
	changeblock 10, 5, 34
	special Special_FadeOutMusic
	warpcheck
	refreshscreen
	callasm DetermineTourneyBracket
	pause 20
	callasm DrawTourneyBracketRound1
	domaptrigger POKEMON_LEAGUE_ARENA, $1
	special Special_FadeOutMusic
	end
