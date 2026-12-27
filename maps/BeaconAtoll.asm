BeaconAtoll_MapScriptHeader:
	db 1 ; scene scripts
	scene_script BeaconAtollTrigger0

	db 0 ; callbacks

	db 4 ; warp events
	warp_def 19, 25, 1, BEACON_POKECENTER
	warp_def 11, 33, 1, BEACON_MART
	warp_def 18, 33, 1, BEACON_HOUSE_1
	warp_def 10, 25, 1, BEACON_HOUSE_2

	db 0 ; coord events

	db 1 ; bg events
	signpost 19, 22, SIGNPOST_READ, BeaconAtollCakeStand

	db 9 ; object events
	person_event SPRITE_CHEF, 19, 21, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, BeaconAtollChef, -1
	person_event SPRITE_CUTE_GIRL, 20, 15, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, BeaconAtollNPC1, -1
	object_event 16, 20, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, PELIPPER, -1, -1, PAL_NPC_BLUE, PERSONTYPE_SCRIPT, 0, BeaconAtollPelipper, -1
	person_event SPRITE_POKEMANIAC, 19, 29, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, (1 << 3) | PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, BeaconAtollNPC2, -1
	person_event SPRITE_SAILOR, 13, 29, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, BeaconAtollNPC3, -1
	person_event SPRITE_POKEFAN_M, 15, 34, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, BeaconAtollNPC4, -1
	person_event SPRITE_FAT_GUY, 23, 20, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, BeaconAtollNPC5, -1
	person_event SPRITE_PONYTAIL,  9, 31, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, BeaconAtollNPC6, -1
	person_event SPRITE_PICNIC, 18, 22, SPRITEMOVEDATA_TILE_UP_PRIORITY, 0, 0, -1, -1, (1 << 3) | PAL_OW_RED, PERSONTYPE_SCRIPT, 0, -1, -1
	
	
BeaconAtollTrigger0:
	special Special_UpdatePalsInstant
	end


BeaconAtollCakeStand:
	jumptext BeaconAtollCakeStandText
	
BeaconAtollCakeStandText:
	text "A food cart."
	
	para "A yummy smell"
	line "wafts from it."
	done

BeaconAtollNPC1:
	jumptextfaceplayer BeaconAtollNPC1Text
	
BeaconAtollNPC1Text:
	text "I couldn't afford a"
	line "plane ticket,"
	
	para "so I flew from the"
	line "mainland my poor"
	cont "PELIPPER."
	
	para "I wouldn't"
	line "recommend it…"
	
	para "We're exhausted!"
	done
	
BeaconAtollNPC2:
	jumptextfaceplayer BeaconAtollNPC2Text
	
BeaconAtollNPC2Text:
	text "BEACON ATOLL's only"
	line "real claim to fame"
	cont "is hosting this"
	cont "tournament."
	
	para "When it went from"
	line "yearly to every"
	cont "five years,"
	
	para "our tourism indus-"
	line "try really took a"
	cont "hit!"
	done
	
BeaconAtollNPC3:
	jumptextfaceplayer BeaconAtollNPC3Text
	
BeaconAtollNPC3Text:
	text "I'll bet you came"
	line "here by airplane,"
	cont "didn't you?"
	
	para "No one really"
	line "comes by boat"
	cont "anymore."
	
	para "The lagoon does"
	line "open up to the"
	cont "ocean,"
	
	para "but it's so rocky"
	line "that flying is"
	cont "safer."
	done
	
BeaconAtollNPC4:
	jumptextfaceplayer BeaconAtollNPC4Text
	
BeaconAtollNPC4Text:
	text "I heard a rumor"
	line "that TEAM SNARE"
	cont "disbanded."
	
	para "Could that be"
	line "true?"
	
	para "Boy, I'd sure like"
	line "to shake the hand"
	cont "of the person"
	cont "responsible!"
	done
	
BeaconAtollNPC5:
	jumptextfaceplayer BeaconAtollNPC5Text
	
BeaconAtollNPC5Text:
	text "These CORAL CAKES"
	line "are so tasty, I"
	cont "can't stop eating!"
	
	para "I might just skip"
	line "the tournament and"
	cont "stuff my face!"
	done
	
BeaconAtollNPC6:
	jumptextfaceplayer BeaconAtollNPC6Text
	
BeaconAtollNPC6Text:
	text "You're here for the"
	line "tourney, yeah?"
	
	para "Most people have"
	line "already headed up"
	cont "to the venue."
	done
	
BeaconAtollChef:
	faceplayer
	opentext
	writetext BeaconAtollChefText1
	special PlaceMoneyTopRight
	yesorno
	iffalse .no
	checkmoney $0, 1000
	ifequal $2, .nomoney
	giveitem POTION		;CORAL_CAKE
	iffalse .noroom
	takemoney $0, 1000
	takeitem POTION		;CORAL_CAKE
	special PlaceMoneyTopRight
	waitsfx
	playsound SFX_TRANSACTION
	writetext BeaconAtollChefText2
	waitbutton
	closetext
	pause 5
	applyonemovement 1, turn_step_right
	applyonemovement 1, step_end
	pause 10
	applyonemovement 1, turn_step_right
	applyonemovement 1, step_end
	applyonemovement 1, turn_step_right
	applyonemovement 1, step_end
	applyonemovement 1, turn_step_right
	applyonemovement 1, step_end
	applyonemovement 1, turn_step_right
	applyonemovement 1, step_end
	pause 10
	faceplayer
	opentext
	writetext BeaconAtollChefText3
	buttonsound
	verbosegiveitem POTION		;CORAL_CAKE
	closetext
	spriteface 1, DOWN
	end
.nomoney
	writetext BeaconAtollChefTextNoMoney
	waitbutton
	closetext
	spriteface 1, DOWN
	end
.noroom
	writetext BeaconAtollChefTextNoRoom
	waitbutton
	closetext
	spriteface 1, DOWN
	end
.no
	writetext BeaconAtollChefTextNo
	waitbutton
	closetext
	spriteface 1, DOWN
	end
	
BeaconAtollChefText1:
	text "Care for a"
	line "CORAL CAKE?"
	
	para "A perfect treat"
	line "before heading"
	cont "to the tourney!"
	
	para "How about it?"
	line "Only ¥1000."
	done
	
BeaconAtollChefText2:
	text "One delicious"
	line "CORAL CAKE, coming"
	cont "right up!"
	done
	
BeaconAtollChefText3:
	text "Here ya go!"
	done
	
BeaconAtollChefTextNoMoney:
	text "You don't have"
	line "the funds!"
	
	para "I can't just"
	line "give 'em away!"
	done
	
BeaconAtollChefTextNoRoom:
	text "You've already got"
	line "too much junk!"
	
	para "Come back later."
	done
	
BeaconAtollChefTextNo:
	text "Your loss!"
	done
	
BeaconAtollPelipper:
	opentext TEXTBOX_POKEMON, PELIPPER
	writetext BeaconAtollPelipperText1
	cry PELIPPER
	waitsfx
	buttonsound
	changetextboxspeaker
	writetext BeaconAtollPelipperText2
	waitbutton
	closetext
	end
	
BeaconAtollPelipperText1:
	text "Pehhll…<WAIT_M>"
	line "Pehhll…"
	done
	
BeaconAtollPelipperText2:
	text "It's trying to"
	line "catch its breath."
	done
