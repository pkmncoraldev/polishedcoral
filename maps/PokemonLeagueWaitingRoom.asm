PokemonLeagueWaitingRoom_MapScriptHeader:
	db 0 ; scene scripts

	db 1 ; callbacks
	callback MAPCALLBACK_NEWMAP, PokemonLeagueWaitingRoomCallback

	db 2 ; warp events
	warp_def  2,  2, 1, POKEMON_LEAGUE_ARENA
	warp_def  5,  2, 1, POKEMON_LEAGUE_ARENA

	db 0 ; coord events

	db 3 ; bg events
	signpost  7,  4, SIGNPOST_READ, PokemonLeagueWaitingRoomTV
	signpost  4,  0, SIGNPOST_READ, PokemonLeagueWaitingRoomFridge
	signpost  4,  1, SIGNPOST_READ, PokemonLeagueWaitingRoomTrashcan

	db 2 ; object events
	person_event SPRITE_RECEPTIONIST,  3,  2, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PokemonLeagueWaitingRoomClerk, -1
	person_event SPRITE_WEIRD_TREE,  6,  4, SPRITEMOVEDATA_TILE_LEFT_PRIORITY, 0, 0, -1, -1, (1 << 3) | PAL_OW_SILVER, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1
	
	
PokemonLeagueWaitingRoomCallback:
	checkevent EVENT_TOOK_FRIDGE_DRINK
	iftrue .end
	clearevent EVENT_WAITING_ROOM_TRASHCAN_EMPTY
.end
	return
	
PokemonLeagueWaitingRoomFridge:
	opentext
	writetext PokemonLeagueWaitingRoomFridgeText1
	buttonsound
	farwritetext StdBlankText
	pause 6
	checkevent EVENT_TOOK_FRIDGE_DRINK
	iftrue .empty
	callasm PokemonLeagueWaitingRoomGetFridgeItem
	writetext PokemonLeagueWaitingRoomFridgeText3
	yesorno
	iffalse .no
	copybytetovar wCurItem
	verbosegiveitem ITEM_FROM_MEM
	iffalse .full
	setevent EVENT_TOOK_FRIDGE_DRINK
.full
	endtext
.no
	writetext PokemonLeagueWaitingRoomFridgeTextNo
	waitbutton
	endtext
.empty
	writetext PokemonLeagueWaitingRoomFridgeText2
	waitbutton
	endtext

PokemonLeagueWaitingRoomFridgeTextNo:
	text "Better not…"
	done

PokemonLeagueWaitingRoomFridgeText1:
	text "Let's see what's"
	line "in the fridge…"
	
	para "…"
	done
	
PokemonLeagueWaitingRoomFridgeText2:
	text "It's empty…"
	done
	
PokemonLeagueWaitingRoomFridgeText3:
	text "Inside, there's a"
	line "@"
	text_from_ram wMonOrItemNameBuffer
	text "."
	
	para "Take it?"
	done
	
PokemonLeagueWaitingRoomTrashcan:
	opentext
	checkevent EVENT_WAITING_ROOM_TRASHCAN_EMPTY
	iftrue .empty
	callasm PokemonLeagueWaitingRoomGetTrashcanItem
	ifequal NO_ITEM, .empty
	copybytetovar wCurItem
	verbosegiveitem ITEM_FROM_MEM
	iffalse .full
	setevent EVENT_WAITING_ROOM_TRASHCAN_EMPTY
.full
	endtext
.empty
	writetext PokemonLeagueWaitingRoomFridgeText2
	waitbutton
	endtext
	
PokemonLeagueWaitingRoomGetFridgeItem:
	ld a, [wPokemonLeagueArenaTrigger]
	dec a
	jr PokemonLeagueWaitingRoomGetItem
PokemonLeagueWaitingRoomGetTrashcanItem:
	ld a, [wPokemonLeagueArenaTrigger]
	sub 2
PokemonLeagueWaitingRoomGetItem:
	ld e, a
	xor a
	ld d, a
	ld hl, PokemonLeagueWaitingRoomItems
	add hl, de
	ld a, [hl]
	ld [wd265], a
	ld [wCurItem], a
	ld [wScriptVar], a
	call GetItemName
	ld hl, wStringBuffer1
	ld de, wMonOrItemNameBuffer
	ld bc, ITEM_NAME_LENGTH
	rst CopyBytes
	ret
	
	
PokemonLeagueWaitingRoomItems:
	db NO_ITEM
	db SODA_POP
	db SUNSHINE_TEA
	db GOLD_TEA
	db MIRACLETONIC
	
PokemonLeagueWaitingRoomTV:
	checkcode VAR_FACING
	if_equal DOWN, .YouAreFacingDown
	farjumptext WrongSideText
.YouAreFacingDown
	opentext
	writetext PokemonLeagueWaitingRoomTVText
	waitbutton
	endtext
	
PokemonLeagueWaitingRoomTVText:
	text "The TV is showing"
	line "coverage of the"
	cont "tournament."
	
	para "That means you"
	line "were on TV!"
	done
	
PokemonLeagueWaitingRoomClerk:
	faceplayer
	opentext
	checkevent EVENT_EXPLAINED_WAITING_ROOM
	iftrue .skip
	writetext PokemonLeagueWaitingRoomClerkText3
	waitbutton
	setevent EVENT_EXPLAINED_WAITING_ROOM
	endtext
.skip
	writetext PokemonLeagueWaitingRoomClerkText1
	yesorno
	iffalse .no
	closetext
	follow 1, PLAYER
	applyonemovement 1, step_up
	stopfollow
	disappear 1
	playsound SFX_ENTER_DOOR
	waitsfx
	applyonemovement PLAYER, step_up
	playsound SFX_ENTER_DOOR
	special FadeOutPalettes
	waitsfx
	special Special_FadeOutMusic
	applyonemovement PLAYER, hide_person
	changeblock 10, 5, 34
	special Special_FadeOutMusic
	warpcheck
	refreshscreen
	pause 20
	callasm TourneyJumpToBracketAfterRound
	special Special_FadeOutMusic
	end
.no
	writetext PokemonLeagueWaitingRoomClerkText2
	waitbutton
	closetext
	end

PokemonLeagueWaitingRoomClerkText1:
	text "Are you ready to"
	line "start the next"
	cont "round?"
	done

PokemonLeagueWaitingRoomClerkText2:
	text "Let me know when"
	line "you're ready."
	done
	
PokemonLeagueWaitingRoomClerkText3:
	text "This is the"
	line "greenroom."
	
	para "Feel free to relax"
	line "and prepare here"
	cont "between rounds."
	
	para "Let me know when"
	line "you're ready."
	done
