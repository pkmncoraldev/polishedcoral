PokemonLeagueInside_MapScriptHeader:
	db 0 ; scene scripts

	db 0 ; callbacks

	db 4 ; warp events
	warp_def 19,  7, 1, POKEMON_LEAGUE_OUTSIDE
	warp_def 19,  8, 2, POKEMON_LEAGUE_OUTSIDE
	warp_def  5, 10, 1, POKEMON_LEAGUE_ARENA
	warp_def  3, 13, 1, POKEMON_LEAGUE_ARENA

	db 0 ; coord events

	db 3 ; bg events
	signpost  4, 10, SIGNPOST_READ, PokemonLeagueInsideTest
	signpost  3,  7, SIGNPOST_READ, PokemonLeagueInsideClerk
	signpost  3,  8, SIGNPOST_READ, PokemonLeagueInsideClerk

	db 3 ; object events
	person_event SPRITE_RECEPTIONIST,  2,  7, SPRITEMOVEDATA_TILE_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideClerk, -1
	person_event SPRITE_RECEPTIONIST,  2,  8, SPRITEMOVEDATA_TILE_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideClerk, -1
	person_event SPRITE_OFFICER,  4, 13, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueInsideGuard2, -1


PokemonLeagueInsideClerk:
	opentext
	writetext PokemonLeagueInsideClerkText1
	waitbutton
	closetext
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
	applyonemovement 3, slow_step_left
	spriteface 3, RIGHT
	pause 5
	applymovement PLAYER, Movement_LeagueWalktoDoor3
	jump .start
.youarefacingright
	applyonemovement 3, slow_step_right
	spriteface 3, LEFT
	pause 5
	applymovement PLAYER, Movement_LeagueWalktoDoor1
	jump .start
.youarefacingleft
	applyonemovement 3, slow_step_left
	spriteface 3, RIGHT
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
	line "his TRAINER CARD"
	cont "and BADGES."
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
