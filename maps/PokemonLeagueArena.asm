PokemonLeagueArena_MapScriptHeader:
	db 6 ; scene scripts
	scene_script PokemonLeagueArenaTrigger0
	scene_script PokemonLeagueArenaTrigger1
	scene_script PokemonLeagueArenaTrigger2
	scene_script PokemonLeagueArenaTrigger3
	scene_script PokemonLeagueArenaTrigger4
	scene_script PokemonLeagueArenaTrigger5

	db 1 ; callbacks
	callback MAPCALLBACK_TILES, PokemonLeagueArenaCallback

	db 3 ; warp events
	warp_def  4, 36, 1, POKEMON_LEAGUE_INSIDE
	warp_def  5, 12, 1, POKEMON_LEAGUE_INSIDE
	warp_def 10, 12, 2, POKEMON_LEAGUE_WAITING_ROOM

	db 0 ; coord events

	db 0 ; bg events

	db 6 ; object events
	person_event SPRITE_PLAYER_CUTSCENE, 10, 12, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, (1 << 3) | PAL_OW_PINK, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_ALWAYS_SET
	person_event SPRITE_GENERAL_VARIABLE_1, 10, 13, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, (1 << 3) | PAL_OW_SILVER, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_ALWAYS_SET
	person_event SPRITE_MOM,  7,  2, SPRITEMOVEDATA_TILE_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1
	person_event SPRITE_SPRUCE,  7,  3, SPRITEMOVEDATA_TILE_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1
	person_event SPRITE_MISC_PALM,  1,  9, SPRITEMOVEDATA_TILE_UP, 0, 0, -1, -1, (1 << 3) | PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1
	person_event SPRITE_FAT_GUY,  1, 10, SPRITEMOVEDATA_TILE_DOWN, 0, 0, -1, -1, (1 << 3) | PAL_OW_TEAL, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1

PokemonLeagueArenaTrigger0:
	special Special_UpdatePalsInstant
	end

PokemonLeagueArenaTrigger1:
PokemonLeagueArenaTrigger2:
PokemonLeagueArenaTrigger3:
PokemonLeagueArenaTrigger4:
	priorityjump ArenaEntryScene
	end
PokemonLeagueArenaTrigger5:
	end

ArenaEntryScene:
	variablesprite SPRITE_GENERAL_VARIABLE_1, SPRITE_MISC_PALM
	applyonemovement PLAYER, hide_person
	checkscene
	if_equal 2, .round2
	if_equal 3, .round3
	if_equal 4, .round4
	
;.round1
	dotrigger 5 ;set to get andre's palette
	callasm LoadMapPals
	special FadeInPalettes
	
	playmusic MUSIC_POKEMON_LEAGUE_2
	pause 70
	opentext TEXTBOX_PA
	writetext ArenaIntroText1
	buttonsound
	changetextboxspeaker TEXTBOX_CROWD
	farwritetext StdBlankText
	pause 6
	waitsfx
	playsound SFX_CROWD
	writetext ArenaIntroText6
	waitsfx
	special FadeOutPalettesBlack
	warp_stealth RIGHT, POKEMON_LEAGUE_ARENA, 12, 9
	applyonemovement PLAYER, hide_person
	closetext
	scall ArenaTurnOffLights
	callasm LoadMapPals
	special FadeInPalettes
	pause 25
	opentext TEXTBOX_PA
	writetext ArenaIntroText2
	waitbutton
	closetext
	pause 25
	applymovement PLAYER, Movement_ArenaWalk3
	pause 35
	scall ArenaTurnOnLights
	pause 25
	opentext TEXTBOX_PA
	writetext ArenaIntroText3
	waitbutton
	closetext
	pause 25
	scall ArenaTurnOnScreen
	pause 25
	opentext TEXTBOX_PA
	writetext ArenaIntroText4
	playsound SFX_CROWD
	waitsfx
	closetext
	dotrigger 1
	scall PokemonLeagueArenaScreen2
	pause 10
	opentext TEXTBOX_PA
	writetext ArenaIntroText5
	waitbutton
	closetext	
	pause 35
	callasm TourneyLoadScreenOppTiles
	callasm LoadMapPals
	special FadeInPalettes
	opentext TEXTBOX_PA
	jump .round_intro_done
.round2
	playmusic MUSIC_POKEMON_LEAGUE_2
	callasm LoadMapPals
	special FadeInPalettes
	opentext TEXTBOX_PA
	writetext ArenaTextRound2
	playsound SFX_CROWD2
	waitsfx
	farwritetext StdBlankText
	pause 6
	jump .round_intro_done
.round3
	playmusic MUSIC_POKEMON_LEAGUE_2
	callasm LoadMapPals
	special FadeInPalettes
	opentext TEXTBOX_PA
	writetext ArenaTextRound3
	playsound SFX_CROWD2
	waitsfx
	farwritetext StdBlankText
	pause 6
	jump .round_intro_done
.round4
	playmusic MUSIC_POKEMON_LEAGUE_2
	callasm LoadMapPals
	special FadeInPalettes
	opentext TEXTBOX_PA
	writetext ArenaTextRound4
	playsound SFX_CROWD2
	waitsfx
	farwritetext StdBlankText
	pause 6
.round_intro_done
	writetext ArenaText1
	playsound SFX_CROWD3
	pause 25
	closetext
	special FadeOutPalettesBlack
	warp_stealth RIGHT, POKEMON_LEAGUE_ARENA, 0, 10
	closetext
	scall PokemonLeagueArenaScreen
	callasm LoadMapPals
	special FadeInPalettes
	pause 25
	callasm PokemonLeagueArenaFindNextOppAsm
	if_equal 11, ArenaEntrySceneDisguise
	if_equal 15, ArenaEntrySceneMaster
	applymovement PLAYER, Movement_ArenaWalk1
	special Special_UpdatePalsInstant
	applymovement PLAYER, Movement_ArenaWalk1_2
	pause 25
	opentext TEXTBOX_PA
	writetext GenericTourneyIntroText
	buttonsound
	farwritetext StdBlankText
	pause 6
	callasm TourneyLoadOppIntroText
	playsound SFX_CROWD3
	pause 25
	closetext
	special FadeOutPalettesBlack
	warp_stealth LEFT, POKEMON_LEAGUE_ARENA, 25, 10
	refreshscreen
	closetext
	scall PokemonLeagueArenaScreen
	callasm PokemonLeagueArenaSetOppSprite
	special MapCallbackSprites_LoadUsedSpritesGFX
	variablesprite2 SPRITE_GENERAL_VARIABLE_1
	appear 1
	writebyte (1 << 7) | (PAL_OW_SILVER << 4)
	special Special_SetPlayerPalette
	applyonemovement PLAYER, remove_fixed_facing
	callasm LoadMapPals
	special FadeInPalettes
	pause 25
	applymovement PLAYER, Movement_ArenaWalk2
	special Special_UpdatePalsInstant
	applymovement PLAYER, Movement_ArenaWalk2_2
	callasm PokemonLeagueArenaFindNextOppAsm
	if_not_equal 13, ArenaEntryScenePart2
;ledian ranger
	pause 10
	spriteface PLAYER, DOWN
	pause 10
	loadvar wPlayerState, PLAYER_LEDIAN_RANGER2
	special MapCallbackSprites_LoadUsedSpritesGFX
	pause 6
	spriteface PLAYER, UP
	pause 12
	spriteface PLAYER, LEFT
	pause 20
	opentext TEXTBOX_LEDIAN_RANGER
	writetext PokemonLeagueArenaLedianRangerText
	waitbutton
	closetext
	spriteface PLAYER, DOWN
	pause 3
	loadvar wPlayerState, PLAYER_LEDIAN_RANGER
	special MapCallbackSprites_LoadUsedSpritesGFX
	pause 10
	spriteface PLAYER, LEFT
	
ArenaEntryScenePart2:
	pause 25
	appear 2
	
	applyonemovement PLAYER, remove_fixed_facing
	applyonemovement PLAYER, hide_person
	applyonemovement PLAYER, slow_step_left
	writecode VAR_MOVEMENT, PLAYER_NORMAL
	special MapCallbackSprites_LoadUsedSpritesGFX
	writebyte (1 << 7) | (PAL_OW_PINK << 4)
	special Special_SetPlayerPalette
.return
	callasm TourneyLoadTrainerData
	waitbutton
	closetext
	waitsfx	
	callasm PokemonLeagueArenaFindNextOppAsm
	if_not_equal 13, .skip_ledian
	pause 10
	spriteface 2, DOWN
	pause 10
	variablesprite SPRITE_GENERAL_VARIABLE_1, SPRITE_LEDIAN_RANGER_MASK_POSE
	special MapCallbackSprites_LoadUsedSpritesGFX
	pause 6
	spriteface 2, UP
	pause 12
	spriteface 2, LEFT
	pause 20
	opentext TEXTBOX_LEDIAN_RANGER
	writetext PokemonLeagueArenaLedianRangerText
	waitbutton
	closetext
.skip_ledian
	pause 20
	opentext TEXTBOX_PA
	writetext ArenaText2
	pause 10
	special Special_FadeOutMusic
	pause 40
	farwritetext StdBlankText
	pause 6
	playmusic MUSIC_ELITE_FOUR_BATTLE
	playsound SFX_CROWD2
	writetext ArenaText3
	changeblock  8, 12, 90
	changeblock 10, 12, 91
	changeblock 12, 12, 92
	changeblock 14, 12, 93
	changeblock 16, 12, 94
	changeblock  8, 14, 95
	changeblock 10, 14, 96
	changeblock 12, 14, 97
	changeblock 14, 14, 97
	changeblock 16, 14, 98
	closetext
	callasm GenericFinishBridge
	callasm ArenaWindowStuff
	
	applymovement PLAYER, Movement_ArenaWalk5
	
	special FadeOutPalettes
	callasm ArenaClearWindowStuff
	killsfx
	setevent EVENT_BIG_OW_MON_BATTLE
	setevent EVENT_ARENA_SCREEN
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	special Special_RestorePlayerPalette
	startbattle
	if_equal $1, .lose
	writebyte (1 << 7) | (PAL_OW_PINK << 4)
	special Special_SetPlayerPalette
	special FadeOutPalettes
	callasm PokemonLeagueArenaFindNextOppAsm
	if_not_equal 13, .skip_ledian2
	variablesprite SPRITE_GENERAL_VARIABLE_1, SPRITE_LEDIAN_RANGER_MASK
.skip_ledian2
	warp_stealth RIGHT, POKEMON_LEAGUE_ARENA, 12, 10
	clearevent EVENT_BIG_OW_MON_BATTLE
	dontrestartmapmusic
	reloadmapafterbattle
	clearevent EVENT_ARENA_SCREEN
	playsound SFX_CROWD3
	opentext TEXTBOX_PA
	writetext TourneyRoundWinText
	pause 75
	closetext
	waitsfx
	callasm TourneyLoadOppPostBattleText
	waitbutton
	closetext
	waitsfx
	callasm ArenaIncTrigger
	callasm PokemonLeagueArenaFindNextOppAsm
	if_equal 11, .disguise
	if_equal 13, .ledian
	if_equal 15, .master
	jump .walk_away
.disguise
	applymovement 2, Movement_PokemonLeagueArena_DisguiseMan2
	disappear 2
	opentext TEXTBOX_DISGUISEMAN
	writetext PokemonLeagueArenaDisguiseManText2
	waitbutton
	closetext
	jump .end
.master
	playsound SFX_WATER_GUN
	spriteface 2, UP
	pause 2
	disappear 2
	pause 10
	playsound SFX_PAY_DAY
	showemote EMOTE_SHOCK, PLAYER, 15
	pause 20
	jump .end
.ledian
	spriteface 2, DOWN
	pause 30
	variablesprite SPRITE_GENERAL_VARIABLE_1, SPRITE_LEDIAN_RANGER_FACE
	playsound SFX_WALL_OPEN
	special MapCallbackSprites_LoadUsedSpritesGFX
	waitsfx
	pause 20
	spriteface 2, LEFT
	opentext TEXTBOX_LEDIAN_RANGER
	writetext PokemonLeagueArenaLedianRangerText2
	waitbutton
	closetext
	pause 10
	spriteface 2, DOWN
	pause 10
	variablesprite SPRITE_GENERAL_VARIABLE_1, SPRITE_LEDIAN_RANGER_FACE_POSE
	special MapCallbackSprites_LoadUsedSpritesGFX
	pause 6
	spriteface 2, UP
	pause 12
	spriteface 2, LEFT
	pause 20
	opentext TEXTBOX_LEDIAN_RANGER
	writetext PokemonLeagueArenaLedianRangerText3
	waitbutton
	closetext
	spriteface 2, DOWN
	pause 3
	variablesprite SPRITE_GENERAL_VARIABLE_1, SPRITE_LEDIAN_RANGER_FACE
	special MapCallbackSprites_LoadUsedSpritesGFX	
.walk_away
	applymovement 2, Movement_ArenaWalkAway
.end
	special FadeOutPalettes
	special Special_FadeOutMusic
	disappear 1
	disappear 2
	special Special_FadeOutMusic
	spriteface PLAYER, DOWN
	warpcheck
	refreshscreen
	special Special_RestorePlayerPalette
;	callasm TourneyJumpToBracketAfterRound
	special Special_FadeOutMusic
	end
.lose
	clearevent EVENT_BIG_OW_MON_BATTLE
	clearevent EVENT_ARENA_SCREEN
	dontrestartmapmusic
	reloadmapafterbattle
	end
	
TourneyJumpToBracketAfterRound:
	ld a, [wPokemonLeagueArenaTrigger]
	cp 2
	jr z, .round2
	cp 3
	jr z, .round3
	cp 4
	jr z, .round4
	farjp DrawTourneyBracketRound5
.round2
	farjp DrawTourneyBracketRound2
.round3
	farjp DrawTourneyBracketRound3
.round4
	farjp DrawTourneyBracketRound4
	
ArenaEntrySceneDisguise:
	moveperson 2, 13, 10
	appear 2
	applymovement PLAYER, Movement_ArenaWalk1
	special Special_UpdatePalsInstant
	applymovement PLAYER, Movement_ArenaWalk1_2
	pause 25
	special Special_UpdatePalsInstant
	appear 1
	opentext TEXTBOX_PA
	writetext GenericTourneyIntroText
	buttonsound
	farwritetext StdBlankText
	pause 6
	callasm TourneyLoadOppIntroText
	waitbutton
	closetext
	applyonemovement PLAYER, hide_person
	pause 30
	variablesprite SPRITE_GENERAL_VARIABLE_1, SPRITE_DISGUISE_MASTER
	special MapCallbackSprites_LoadUsedSpritesGFX
	applymovement 2, Movement_PokemonLeagueArena_DisguiseMan
	opentext TEXTBOX_UNKNOWN
	writetext PokemonLeagueArenaDisguiseManText
	waitbutton
	closetext
	spriteface 2, LEFT
	pause 25
	jump ArenaEntryScenePart2.return
	
ArenaEntrySceneMaster:
	applymovement PLAYER, Movement_ArenaWalk1
	special Special_UpdatePalsInstant
	applymovement PLAYER, Movement_ArenaWalk1_2
	pause 25
	special Special_UpdatePalsInstant
	appear 1
	opentext TEXTBOX_PA
	writetext GenericTourneyIntroText
	buttonsound
	farwritetext StdBlankText
	pause 6
	callasm TourneyLoadOppIntroText
	waitbutton
	closetext
	applyonemovement PLAYER, hide_person
	variablesprite SPRITE_GENERAL_VARIABLE_1, SPRITE_MASTER
	pause 20
	applyonemovement 1, turn_step_left
	spriteface 1, LEFT
	pause 10
	applyonemovement 1, turn_step_right
	spriteface 1, RIGHT
	pause 10
	applyonemovement 1, turn_step_left
	spriteface 1, LEFT
	moveperson 2, 13, 10
	pause 30
	playsound SFX_WATER_GUN
	appear 2
	spriteface 2, UP
	pause 2
	spriteface 2, LEFT
	pause 20
	spriteface 1, RIGHT
	pause 20
	jump ArenaEntryScenePart2.return
	
TourneyLoadOppIntroText:
	ld hl, TourneyOppIntroText
	call TourneyLoadOppText
	jp BattleTextBox
	
TourneyLoadOppPostBattleText:
	farcall TourneyFindNextOpp
	push af
	call TourneyGetTextBoxSpeaker
	pop af
	ld hl, TourneyOppPostBattleText
	call TourneyLoadOppText
	push hl
	call LoadStandardFont
	call OpenText
	pop hl
	jp BattleTextBox
	
TourneyLoadOppText:
	push hl
	farcall TourneyFindNextOpp
	pop hl
.loop3
	dec a
	cp 0
	inc hl
	inc hl
	jr nz, .loop3
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret
	
TourneyOppIntroText:
	dw -1
	dw StanleyTourneyIntroText
	dw RodneyTourneyIntroText
	dw WendyTourneyIntroText
	dw CharlieTourneyIntroText
	dw PollyTourneyIntroText
	dw LeilaniTourneyIntroText
	dw RockyTourneyIntroText
	dw DarcyTourneyIntroText
	dw MinaTourneyIntroText
	dw ErikaTourneyIntroText
	dw DisguiseManTourneyIntroText
	dw FrankieTourneyIntroText
	dw LedianRangerTourneyIntroText
	dw ArmstrongTourneyIntroText
	dw MasterTourneyIntroText
	
GenericTourneyIntroText:
	text "And next up:"
	done
	
StanleyTourneyIntroText:
	text "The studious"
	line "valedictorian."
	
	para "It's<WAIT_M> STANLEY!"
	done
	
RodneyTourneyIntroText:
	text "The master"
	line "fisherman."
	
	para "It's<WAIT_M> RODNEY!"
	done
	
WendyTourneyIntroText:
	text "The high-flying"
	line "aviator."
	
	para "It's<WAIT_M> WENDY!"
	done
	
CharlieTourneyIntroText:
	text "The smokin' hot"
	line "stud."
	
	para "It's<WAIT_M> CHARLIE!"
	done
	
PollyTourneyIntroText:
	text "The toxic prodigy."
	
	para "It's<WAIT_M> POLLY!"
	done
	
LeilaniTourneyIntroText:
	text "The ferocious"
	line "flower."
	
	para "It's<WAIT_M> LEILANI!"
	done
	
RockyTourneyIntroText:
	text "The immovable and"
	line "unbreakable."
	
	para "It's<WAIT_M> ROCKY!<WAIT_L>"
	line "Er…<WAIT_M> ROCKFORD!"
	done
	
DarcyTourneyIntroText:
	text "The champion of"
	line "LUMINA TOWN."
	
	para "It's<WAIT_M> DARCY!"
	done
	
MinaTourneyIntroText:
	text "The wandering"
	line "artist."
	
	para "It's<WAIT_M> MINA!"
	done
	
ErikaTourneyIntroText:
	text "The nature-loving"
	line "princess."
	
	para "It's<WAIT_M> ERIKA!"
	done
	
DisguiseManTourneyIntroText:
	text "Uhhh…"
	
	para "Wait."
	
	para "Where's the other"
	line "competitor?"
	done
	
FrankieTourneyIntroText:
	text "The big bad boss"
	line "of the BUNEARYS."
	
	para "It's<WAIT_M>"
	line "FRANKIE THE KID!"
	done
	
LedianRangerTourneyIntroText:
	text "The hero of"
	line "justice."
	
	para "It's<WAIT_M> the"
	line "LEDIAN RANGER!"
	done
	
ArmstrongTourneyIntroText:
	text "The kingpin of"
	line "the BRILLO POLICE."
	
	para "It's<WAIT_M>"
	line "CAPTAIN ARMSTRONG!"
	done
	
MasterTourneyIntroText:
	text "Master of body."
	line "Master of mind."
	
	para "It's<WAIT_M> THE MASTER!"
	done
	
TourneyLoadTrainerData:
	farcall TourneyFindNextOpp
	push af
	
	call TourneyGetTextBoxSpeaker
	
	pop af
	push af
	ld hl, TourneyOppWinLossText
.loop
	dec a
	cp 0
	inc hl
	inc hl
	jr nz, .loop
	ld d, h
	ld e, l
	ld hl, wWinTextPointer
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	xor a
	ld [hli], a
	ld [hl], a
	
	pop af
	ld hl, TourneyOppPreBattleText
.loop3
	dec a
	cp 0
	inc hl
	inc hl
	jr nz, .loop3
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl
	call LoadStandardFont
	call OpenText
	pop hl
	jp BattleTextBox
	
TourneyGetTextBoxSpeaker:
	push af
	ld a, (1 << 7) | 1
	ld [wBattleScriptFlags], a
	pop af
	push af
	dec a
	add 100 ;number of trainer classes before the tourney classes
	ld [wOtherTrainerClass], a
	ld a, 1
	ld [wOtherTrainerID], a
	pop af
	ld hl, TourneyOppTextboxSpeakers
.loop2
	dec a
	cp 0
	inc hl
	jr nz, .loop2
	ld a, [hl]
	ld [wTextBoxSpeaker], a	
	ret
	
TourneyOppPreBattleText:
	dw -1
	dw StanleyTourneyText
	dw RodneyTourneyText
	dw WendyTourneyText
	dw CharlieTourneyText
	dw PollyTourneyText
	dw LeilaniTourneyText
	dw RockyTourneyText
	dw DarcyTourneyText
	dw MinaTourneyText
	dw ErikaTourneyText
	dw DisguiseManTourneyText
	dw FrankieTourneyText
	dw LedianRangerTourneyText
	dw ArmstrongTourneyText
	dw MasterTourneyText
	
StanleyTourneyText:
	text "I told you we"
	line "would meet again."
	
	para "I've been studying"
	line "hard since our"
	cont "last battle!"
	
	para "I've sharpened my"
	line "strategy to a fine"
	cont "point!"
	
	para "Now let me put"
	line "all of my effort"
	cont "to the test."
	done
	
RodneyTourneyText:
	text "Hahaha!"
	
	para "So, you made it!"
	
	para "I had a good"
	line "feeling about you"
	cont "when we first met."
	
	para "The way you dealt"
	line "with those TEAM"
	cont "SNARE punks in"
	cont "STARGLOW VALLEY."
	
	para "I was sure I hadn't"
	line "seen the last"
	cont "of you."
	done
	
WendyTourneyText:
	text "So, we DID end up"
	line "meeting in the"
	cont "bracket, huh?"
	
	para "I had a feeling"
	line "we would."
	
	para "Well, don't try"
	line "TOO hard, OK?"
	
	para "I'm still your"
	line "ride home!"
	done
	
CharlieTourneyText:
	text "Yo!"
	
	para "Long time no see!"
	
	para "I'm glad you kept"
	line "at it and made it"
	cont "all the way here!"
	
	para "I take it you've"
	line "gotten better"
	cont "since last time?"
	
	para "Yeah well, me too!"
	
	para "No holding back!"
	done
	
PollyTourneyText:
	text "Hey! Hey!"
	
	para "I was hoping we'd"
	line "get paired up!"
	
	para "Ever since our"
	line "battle, I've like,"
	cont "totally been into"
	cont "battling!"
	
	para "I've done a"
	line "complete 360!"
	
	para "Anyway, I won't"
	line "lose, or whatever."
	
	para "Sooo, let's get"
	line "going already!"
	done
	
LeilaniTourneyText:
	text "Oh, sweetie!"
	
	para "You've made it"
	line "so far!"
	
	para "Good for you,"
	line "honey!"
	
	para "Sorry, though."
	
	para "I promised the"
	line "girls I would win."
	
	para "So, this is as"
	line "far as you go…"
	done
	
RockyTourneyText:
	text "Well, if it isn't"
	line "the dragon's"
	cont "“chosen one”."
	
	para "You really came"
	line "through at both"
	cont "the museum and"
	cont "the shrine."
	
	para "I should thank"
	line "you."
	
	para "But don't think"
	line "that means I'll"
	cont "let you win!"
	done
	
DarcyTourneyText:
	text "I should have"
	line "known I'd have to"
	cont "go against you."
	
	para "This isn't going"
	line "to go well…"
	
	para "…<WAIT_L>No!"
	
	para "You know what?"
	
	para "This is my second"
	line "chance to prove"
	cont "myself!"
	
	para "Here we go,"
	line "<PLAYER>!"
	
	para "I won't lose!"
	done
	
MinaTourneyText:
	text "Surprised to see"
	line "me, <PLAYER>?"
	
	para "I didn't come to"
	line "the ONWA REGION"
	cont "just to paint."
	
	para "I was invited to"
	line "compete in this"
	cont "tournament!"
	
	para "I used to be a"
	line "TRIAL CAPTAIN in"
	cont "ALOLA, you know."
	
	para "That's like a"
	line "GYM LEADER!"
	
	para "Anyway,<WAIT_S> let's go,"
	line "<PLAYER>!"
	done
	
ErikaTourneyText:
	text "Hello, <PLAYER>."
	
	para "GRAMMA told me you"
	line "would be competing"
	cont "in the tournament."
	
	para "When I heard that,"
	line "I just knew I had"
	cont "to take the chance"
	cont "to compete myself."
	
	para "The girls are here"
	line "cheering for me,"
	cont "so I can't let"
	cont "them down."
	
	para "I shall not lose!"
	done
	
DisguiseManTourneyText:
	text "That's the last"
	line "time you'll hear"
	cont "my greeting,"
	
	para "for this will be"
	line "our final meeting."
	
	para "So, one more fight"
	line "before I dash."
	
	para "It's time now for"
	line "our final clash!"
	done
	
FrankieTourneyText:
	text "Well, well, well.<WAIT_M>"
	line "Look who it is."
	
	para "That NIDOKING"
	line "punk!"
	
	para "I told you this"
	line "wasn't over."
	
	para "You can't keep the"
	line "BUNEARY BOYS down!"
	
	para "We will have our"
	line "revenge!"
	
	para "NO IFS, NO BUTS,"
	line "NO COCONUTS!"
	done
	
LedianRangerTourneyText:
	text "KID LEDYBA!"
	
	para "It IS you!"
	
	para "Where have you"
	line "been?"
	
	para "Fighting for"
	line "justice in my"
	cont "stead, no doubt."
	
	para "Though that's"
	line "surely the case,"
	
	para "I cannot allow"
	line "you to stand in"
	cont "my way here,"
	cont "KID LEDYBA."
	
	para "I mean, what kind"
	line "of hero would I"
	cont "be if I lost to"
	cont "my own sidekick?"
	done
	
ArmstrongTourneyText:
	text "You!!"
	
	para "You really did a"
	line "number on our"
	cont "police force!"
	
	para "Morale is at an"
	line "all time low."
	
	para "I'm gonna clobber"
	line "you for the boys"
	cont "watching back at"
	cont "the station."
	
	para "You'll learn some"
	line "respect!"
	done
	
MasterTourneyText:
	text "…"
	
	para "There is no need"
	line "for words."
	
	para "Our battle shall"
	line "speak for us…"
	done
	
TourneyOppWinLossText:
	dw -1
	dw StanleyTourneyWinText
	dw RodneyTourneyWinText
	dw WendyTourneyWinText
	dw CharlieTourneyWinText
	dw PollyTourneyWinText
	dw LeilaniTourneyWinText
	dw RockyTourneyWinText
	dw DarcyTourneyWinText
	dw MinaTourneyWinText
	dw ErikaTourneyWinText
	dw DisguiseManTourneyWinText
	dw FrankieTourneyWinText
	dw LedianRangerTourneyWinText
	dw ArmstrongTourneyWinText
	dw MasterTourneyWinText
	
StanleyTourneyWinText:
	text "My strategy!"
	
	para "It wasn't enough!"
	done
RodneyTourneyWinText:
	text "Amazing!"
	
	para "You withstood the"
	line "waves!"
	done
	
WendyTourneyWinText:
	text "Well, you shot"
	line "me down!"
	done
	
CharlieTourneyWinText:
	text "You didn't even"
	line "break a sweat!"
	done
	
PollyTourneyWinText:
	text "No fair!"
	
	para "Whatever."
	line "I had fun!"
	done
	
LeilaniTourneyWinText:
	text "Hehehe."
	
	para "Too bad."
	done
	
RockyTourneyWinText:
	text "Impressive"
	line "as usual."
	done
	
DarcyTourneyWinText:
	text "Ohhhh!"
	done
	
MinaTourneyWinText:
	text "Ah!"
	line "Of course!"
	done
	
ErikaTourneyWinText:
	text "Sorry, girls."
	line "I lost."
	
	para "I concede defeat."
	done
	
DisguiseManTourneyWinText:
	text "That battle truly"
	line "was sublime."
	
	para "Of course you won"
	line "one final time!"
	done
	
FrankieTourneyWinText:
	text "…"
	
	para "Grrrr…"
	done
	
LedianRangerTourneyWinText:
	text "Go! <WAIT_S>Go!<WAIT_S>"
	line "LEDIAN RANGER!"
	
	para "COMET PUNCH to…<WAIT_M>"
	line "…defeat?"
	done
	
ArmstrongTourneyWinText:
	text "GRAHH!!!"
	line "Not again!"
	done
	
MasterTourneyWinText:
	text "…<WAIT_M>!"
	done
	
TourneyOppPostBattleText:
	dw -1
	dw StanleyTourneyText2
	dw RodneyTourneyText2
	dw WendyTourneyText2
	dw CharlieTourneyText2
	dw PollyTourneyText2
	dw LeilaniTourneyText2
	dw RockyTourneyText2
	dw DarcyTourneyText2
	dw MinaTourneyText2
	dw ErikaTourneyText2
	dw DisguiseManTourneyText2
	dw FrankieTourneyText2
	dw LedianRangerTourneyText2
	dw ArmstrongTourneyText2
	dw MasterTourneyText2
	
StanleyTourneyText2:
	text "Well, you've out-"
	line "smarted me again."
	
	para "I may be top of"
	line "my class, but"
	cont "that doesn't mean"
	cont "I'm the best."
	
	para "I'll just have to"
	line "study and train"
	cont "even harder!"
	done
	
RodneyTourneyText2:
	text "Hahaha!"
	
	para "Way to go, kid!"
	
	para "The way you battle"
	line "is so fierce!"
	
	para "Just like an"
	line "unstoppable"
	cont "tsunami."
	
	para "You've really"
	line "earned my respect!"
	done
	
WendyTourneyText2:
	text "I never should"
	line "have given you"
	cont "a ride here…"
	
	para "Hehehe!"
	line "Just kidding!"
	
	para "You've earned your"
	line "spot this high."
	
	para "I'll be rooting for"
	line "you, so go all the"
	cont "way to the top!"
	done
	
CharlieTourneyText2:
	text "Aw yeah!"
	
	para "You've still"
	line "got it!"
	
	para "We gave it our"
	line "best shot, and"
	cont "you still burned"
	cont "us out."
	
	para "Well, don't relax"
	line "yet."
	
	para "You still got"
	line "plenty of work"
	cont "ahead of you!"
	done
	
PollyTourneyText2:
	text "I thought you"
	line "might win."
	
	para "Nah, actually, I"
	line "expected it."
	
	para "You, like,"
	line "always beat me."
	
	para "I guess it's kinda"
	line "cool to have a"
	cont "goal to work to."
	
	para "Or whatever…"
	done
	
LeilaniTourneyText2:
	text "Well, you beat"
	line "GRAMMA."
	
	para "I'm so proud of"
	line "you, sweetie!"
	
	para "Now don't you go"
	line "losing, you hear?"
	
	para "I'll be watching."
	done
	
RockyTourneyText2:
	text "Well, “chosen one”"
	line "or not, you're"
	cont "one impressive"
	cont "TRAINER for sure."
	
	para "I guess I have"
	line "a lot of catching"
	cont "up to do."
	
	para "At this rate, even"
	line "my kid sister is"
	cont "gonna surpass me!"
	done
	
DarcyTourneyText2:
	text "…"
	
	para "Sigh…"
	
	para "Good battle,"
	line "<PLAYER>."
	
	para "One day I'll prove"
	line "myself against you"
	cont "for sure!"
	
	para "That's what it'll"
	line "take for me to be"
	cont "a worthy village"
	cont "champion!"
	done
	
MinaTourneyText2:
	text "How many times is"
	line "that now?"
	
	para "Heh heh heh…"
	
	para "Some things never"
	line "change."
	
	para "I'm glad we met,"
	line "<PLAYER>!"
	
	para "You made my trip"
	line "across ONWA some-"
	cont "thing special."
	
	para "I'll be cheering"
	line "for you!"
	
	para "ALOLA!"
	done
	
ErikaTourneyText2:
	text "Well, that was"
	line "a delightful"
	cont "match."
	
	para "Losing leaves a"
	line "bitter aftertaste,"
	
	para "but I'll be"
	line "alright."
	
	para "I just hope the"
	line "girls won't be"
	cont "too disappointed."
	done
	
DisguiseManTourneyText2:
	text "I have to say"
	line "congrats to you."
	
	para "And now I leave"
	line "without ado."
	
	para "As all good things"
	line "must surely end."
	
	para "It's sad, but true,"
	line "my little friend."
	
	para "But do not cry,"
	line "and do not sob."
	
	para "It's been great"
	line "fun when we've"
	cont "hobnobbed."
	
	para "So raise your chin"
	line "and dry your eyes,"
	
	para "for I'm the MASTER"
	line "OF DISGUISE!"
	done
	
FrankieTourneyText2:
	text "Beaten by the"
	line "NIDOKINGS again,"
	cont "huh?"
	
	para "…<WAIT_M>Alright, fine."
	
	para "The BUNEARY BOYS"
	line "will stand down"
	cont "for now."
	
	para "Our new hideout is"
	line "better anyway."
	
	para "Less smelly."
	
	para "But don't get it"
	line "twisted,"
	
	para "we'll be back"
	line "someday!"
	
	para "You can't keep the"
	line "BUNEARY BOYS down!"
	done
	
LedianRangerTourneyText2:
	text "Done in!"
	
	para "And by my own"
	line "sidekick, no less!"
	
	para "Is this the end of"
	line "the LEDIAN RANGER?"
	
	para "…<WAIT_L>Yes.<WAIT_M>"
	line "Yes, it is."
	
	para "I don't deserve"
	line "to wear this"
	cont "helmet."
	done
	
ArmstrongTourneyText2:
	text "YOU!"
	
	para "YOU!"

	para "DISRESPECTFUL!"
	
	para "LITTLE!!"
	
	para "WHEEEEEEEELP!!!"
	
	para "GRAAAAAAHHH!!!!"
	
	para "…"
	
	para "Spending time on"
	line "you ain't good for"
	cont "my blood pressure…"
	done
	
MasterTourneyText2:
	text "…<WAIT_L><WAIT_L>Very well…"
	done
	
TourneyOppTextboxSpeakers:
	db -1
	db TEXTBOX_STANLEY
	db TEXTBOX_RODNEY
	db TEXTBOX_WENDY
	db TEXTBOX_CHARLIE
	db TEXTBOX_POLLY
	db TEXTBOX_LEILANI
	db TEXTBOX_ROCKY
	db TEXTBOX_DARCY
	db TEXTBOX_MINA
	db TEXTBOX_ERIKA
	db TEXTBOX_DISGUISEMAN
	db TEXTBOX_FRANKIE
	db TEXTBOX_LEDIAN_RANGER
	db TEXTBOX_ARMSTRONG
	db TEXTBOX_MASTER

PokemonLeagueArenaCallback:
	writebyte (1 << 7) | (PAL_OW_PINK << 4)
	special Special_SetPlayerPalette
	changeblock 0, 0, 1
	checkevent EVENT_ARENA_SCREEN
	iftrue .screen
	scall PokemonLeagueArenaScreen2
	return
.screen
	scall PokemonLeagueArenaScreen
	return
	
PokemonLeagueArenaScreen:
	changeblock 12, 4, 27
	changeblock 14, 4, 36
	checkevent EVENT_PLAYER_IS_FEMALE
	iftrue .girl
	changeblock 10, 4, 37
	jump .cont
.girl
	changeblock 10, 4, 38
.cont
	checkscene
	if_equal 1, .round1
	if_equal 2, .round2
	if_equal 3, .round3
	if_equal 4, .round4
	end
.round1
	changeblock 10, 6, 40
	changeblock 12, 6, 41
	changeblock 14, 6, 42
	end
.round2
	changeblock 10, 6, 40
	changeblock 12, 6, 41
	changeblock 14, 6, 43
	jump .cont2
.round3
	changeblock 10, 6, 40
	changeblock 12, 6, 41
	changeblock 14, 6, 46
	jump .cont2
.round4
	changeblock 10, 6, 40
	changeblock 12, 6, 41
	changeblock 14, 6, 47
	jump .cont2
.cont2
	changeblock 10, 6, 40
	changeblock 12, 6, 41
	changeblock 12, 4, 27
	changeblock 14, 4, 36
	callasm TourneyLoadScreenOppTiles
	end
	
PokemonLeagueArenaScreen2:
	checkscene
	if_equal 1, .round1
	if_equal 2, .round2
	if_equal 3, .round3
;.round4
	changeblock 10, 2, 15
	changeblock 12, 2, 15
	changeblock 14, 2, 15
	changeblock 10, 4, 84
	changeblock 12, 4, 85
	changeblock 14, 4, 89
	changeblock 10, 6, 23
	changeblock 12, 6, 23
	changeblock 14, 6, 23
	callasm GenericFinishBridge
	end
.round1
	changeblock 10, 2, 15
	changeblock 12, 2, 15
	changeblock 14, 2, 15
	changeblock 10, 4, 84
	changeblock 12, 4, 85
	changeblock 14, 4, 86
	changeblock 10, 6, 23
	changeblock 12, 6, 23
	changeblock 14, 6, 23
	callasm GenericFinishBridge
	end
.round2
	changeblock 10, 2, 15
	changeblock 12, 2, 15
	changeblock 14, 2, 15
	changeblock 10, 4, 84
	changeblock 12, 4, 85
	changeblock 14, 4, 87
	changeblock 10, 6, 23
	changeblock 12, 6, 23
	changeblock 14, 6, 23
	callasm GenericFinishBridge
	end
.round3
	changeblock 10, 2, 15
	changeblock 12, 2, 15
	changeblock 14, 2, 15
	changeblock 10, 4, 84
	changeblock 12, 4, 85
	changeblock 14, 4, 88
	changeblock 10, 6, 23
	changeblock 12, 6, 23
	changeblock 14, 6, 23
	callasm GenericFinishBridge
	end

PokemonLeagueArenaFindNextOppAsm:
	farcall TourneyFindNextOpp
	ld [wScriptVar], a
	ret
	
PokemonLeagueArenaSetOppSprite:
	farcall TourneyFindNextOpp
	push af
	add 23	;number of player states before PLAYER_STANLEY
	ld [wPlayerState], a
	pop af
	dec a
	ld e, a
	ld d, 0
	ld hl, ArenaOWSprites
	add hl, de
	ld a, [hl]
	ld [wPlaceBallsY], a
	ret
	
ArenaIncTrigger:
	ld a, [wPokemonLeagueArenaTrigger]
	inc a
	ld [wPokemonLeagueArenaTrigger], a
	ret
	
ArenaTurnOffLights:
;lights
	changeblock 8, 2, 59
	changeblock 8, 4, 63
	changeblock 8, 6, 67
	changeblock 16, 2, 76
	changeblock 16, 4, 77
	changeblock 16, 6, 78
;screen
	changeblock 10, 2, 17
	changeblock 12, 2, 17
	changeblock 14, 2, 17
	changeblock 10, 4, 0
	changeblock 12, 4, 0
	changeblock 14, 4, 0
	changeblock 10, 6, 25
	changeblock 12, 6, 25
	changeblock 14, 6, 25
;floor first row
	changeblock 6, 8, 79
	changeblock 8, 8, 49
	changeblock 10, 8, 64
	changeblock 12, 8, 65
	changeblock 14, 8, 66
	changeblock 16, 8, 50
	changeblock 18, 8, 75
;floor second row
	changeblock 4, 10, 33
	changeblock 6, 10, 51
	changeblock 8, 10, 71
	changeblock 10, 10, 68
	changeblock 12, 10, 69
	changeblock 14, 10, 70
	changeblock 16, 10, 71
	changeblock 18, 10, 55
	changeblock 20, 10, 33
;floor third floor
	changeblock 6, 12, 35
	changeblock 8, 12, 72
	changeblock 10, 12, 71
	changeblock 12, 12, 73
	changeblock 14, 12, 71
	changeblock 16, 12, 74
	changeblock 18, 12, 39
	callasm GenericFinishBridge
	end
	
ArenaTurnOnLights:
;lights
	changeblock 8, 2, 16
	changeblock 8, 4, 20
	changeblock 8, 6, 24
	changeblock 16, 2, 18
	changeblock 16, 4, 22
	changeblock 16, 6, 26
	changeblock 10, 6, 80
	changeblock 12, 6, 80
	changeblock 14, 6, 80
;floor first row
	changeblock 6, 8, 9
	changeblock 8, 8, 30
	changeblock 10, 8, 52
	changeblock 12, 8, 53
	changeblock 14, 8, 54
	changeblock 16, 8, 31
	changeblock 18, 8, 8
;floor second row
	changeblock 4, 10, 34
	changeblock 6, 10, 4
	changeblock 8, 10, 4
	changeblock 10, 10, 56
	changeblock 12, 10, 57
	changeblock 14, 10, 58
	changeblock 16, 10, 4
	changeblock 18, 10, 4
	changeblock 20, 10, 32
;floor third floor
	changeblock 6, 12, 28
	changeblock 8, 12, 60
	changeblock 10, 12, 4
	changeblock 12, 12, 61
	changeblock 14, 12, 4
	changeblock 16, 12, 62
	changeblock 18, 12, 29
	playsound SFX_BURN
	callasm GenericFinishBridge
	end
	
ArenaTurnOnScreen:
;screen
	changeblock 10, 2, 15
	changeblock 12, 2, 81
	changeblock 14, 2, 15
	changeblock 10, 4, 19
	changeblock 12, 4, 82
	changeblock 14, 4, 19
	changeblock 10, 6, 23
	changeblock 12, 6, 83
	changeblock 14, 6, 23
	playsound SFX_HORN_ATTACK
	callasm GenericFinishBridge
	end
	
TourneyLoadScreenOppTiles:
	ld hl, TourneyScreenOppGFX
	call TourneyLoadOppText
	lb bc, BANK(StanleyScreenFace), 16
	ld de, VTiles2 tile $30
	call DecompressRequest2bpp
	ret
	
TourneyScreenOppGFX:
	dw -1
	dw StanleyScreenFace
	dw RodneyScreenFace
	dw WendyScreenFace
	dw CharlieScreenFace
	dw PollyScreenFace
	dw LeilaniScreenFace
	dw RockyScreenFace
	dw DarcyScreenFace
	dw MinaScreenFace
	dw ErikaScreenFace
	dw DisguiseManScreenFace
	dw FrankieScreenFace
	dw LedianRangerScreenFace
	dw ArmstrongScreenFace
	dw MasterScreenFace
	
StanleyScreenFace:
	INCBIN "gfx/tourney/stanley.2bpp.lz"
	
RodneyScreenFace:
	INCBIN "gfx/tourney/rodney.2bpp.lz"
	
WendyScreenFace:
	INCBIN "gfx/tourney/wendy.2bpp.lz"
	
CharlieScreenFace:
	INCBIN "gfx/tourney/charlie.2bpp.lz"
	
PollyScreenFace:
	INCBIN "gfx/tourney/polly.2bpp.lz"
	
LeilaniScreenFace:
	INCBIN "gfx/tourney/leilani.2bpp.lz"
	
RockyScreenFace:
	INCBIN "gfx/tourney/rocky.2bpp.lz"
	
DarcyScreenFace:
	INCBIN "gfx/tourney/darcy.2bpp.lz"
	
MinaScreenFace:
	INCBIN "gfx/tourney/mina.2bpp.lz"
	
ErikaScreenFace:
	INCBIN "gfx/tourney/erika.2bpp.lz"
	
DisguiseManScreenFace:
	INCBIN "gfx/tourney/disguise.2bpp.lz"
	
FrankieScreenFace:
	INCBIN "gfx/tourney/frankie.2bpp.lz"
	
LedianRangerScreenFace:
	INCBIN "gfx/tourney/ledian.2bpp.lz"
	
ArmstrongScreenFace:
	INCBIN "gfx/tourney/armstrong.2bpp.lz"
	
MasterScreenFace:
	INCBIN "gfx/tourney/master.2bpp.lz"
	
ArenaIntroText1:
	text "Ladies and"
	line "gentlemen!"
	
	para "Welcome to the"
	line "ONWA #MON"
	cont "LEAGUE TOURNAMENT!"
	done
	
ArenaIntroText2:
	text "The TRAINERS here"
	line "have proven them-"
	cont "selves as some of"
	cont "the best in the"
	cont "ONWA REGION!"
	done
	
ArenaIntroText3:
	text "They'll be duking"
	line "it out one-on-one"
	cont "in four rounds for"
	cont "the chance to take"
	cont "on the CHAMPION!"
	done
	
ArenaIntroText4:
	text "ANDRE!"
	done
	
ArenaIntroText5:
	text "And now, without"
	line "further ado,"
	
	para "let's get started"
	line "with ROUND 1!"
	done
	
ArenaIntroText6:
	text "WOOO!!<WAIT_S>"
	line "YEAH!!"
	done
	
ArenaTextRound2:
	text "Now it's time"
	line "to get started"
	cont "with ROUND 2!"
	done
	
ArenaTextRound3:
	text "Here we go,"
	line "folks!"
	
	para "It's time for"
	line "ROUND 3!"
	done
	
ArenaTextRound4:
	text "Ladies and"
	line "gentlemen!"
	
	para "It's time for"
	line "ROUND 4!"
	
	para "Whoever wins this"
	line "round will earn"
	cont "the right to take"
	cont "on the CHAMPION!"
	
	para "Are you ready?"
	done
	
ArenaText1:
	text "First up for"
	line "this round:"
	
	para "The rising"
	line "superstar."
	
	para "It's <WAIT_M><PLAYER>!"
	done
	
ArenaText2:
	text "And now…"
	done
	
ArenaText3:
	text "Let the battle"
	line "begin!"
	done
	
TourneyRoundWinText:
	text "And the winner is…<WAIT_L>"
	line "<PLAYER>!"
	done
	
PokemonLeagueArenaLedianRangerText:
	text "Go! <WAIT_S>Go!<WAIT_S>"
	line "LEDIAN RANGER!"
	
	para "COMET PUNCH to"
	line "victory!"
	done
	
PokemonLeagueArenaLedianRangerText2:
	text "Goodbye,"
	line "KID LEDYBA."
	
	para "Now you're the"
	line "LEDIAN RANGER."
	
	para "…<WAIT_L>I think I'm gonna"
	line "go home and lie"
	cont "down for a bit…"
	done
	
PokemonLeagueArenaLedianRangerText3:
	text "Go! <WAIT_S>Go!<WAIT_S>"
	line "LEDIAN RANGER!"
	
	para "COMET PUNCH to"
	line "depression!"
	done
	
PokemonLeagueArenaDisguiseManText:
	text "Ohohohoho!"
	
	para "Appearing right"
	line "before your eyes!"
	
	para "'Tis I, the MASTER"
	line "OF DISGUISE!"
	done
	
PokemonLeagueArenaDisguiseManText2:
	text "Ohohohoho!"
	done
	
PokemonLeagueArenaLedianRangerAnimation:
	pause 10
	spriteface PLAYER, DOWN
	pause 10
	loadvar wPlayerState, PLAYER_LEDIAN_RANGER2
	special MapCallbackSprites_LoadUsedSpritesGFX
	pause 6
	spriteface PLAYER, UP
	pause 12
	spriteface PLAYER, LEFT
	pause 20
	opentext TEXTBOX_LEDIAN_RANGER
	writetext PokemonLeagueArenaLedianRangerText
	waitbutton
	closetext
	end
	
ArenaOWSprites:
	db SPRITE_STANLEY
	db SPRITE_RODNEY
	db SPRITE_WENDY
	db SPRITE_CHARLIE
	db SPRITE_POLLY
	db SPRITE_LEILANI
	db SPRITE_ROCKY
	db SPRITE_DARCY
	db SPRITE_MINA
	db SPRITE_ERIKA
	db SPRITE_DISGUISE_MASTER
	db SPRITE_FRANKIE
	db SPRITE_LEDIAN_RANGER_MASK
	db SPRITE_SPA_WORKER
	db SPRITE_MASTER
	
Movement_ArenaMoveToScreen:
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	step_end
	
Movement_ArenaWalk1:
	step_right
	step_right
	step_right
	step_right
	step_right
	step_end
Movement_ArenaWalk1_2:
	step_right
	step_right
	step_right
	step_right
	step_right
	step_right
	step_right
	step_end
	
Movement_ArenaWalk2:
	step_left
	step_left
	step_left
	step_left
	step_left
	step_end
Movement_ArenaWalk2_2:
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_end
	
Movement_ArenaWalk3:
	slow_step_up
	slow_step_up
	slow_step_up
	slow_step_up
	step_end
	
Movement_ArenaWalk4:
	slow_step_down
	slow_step_down
	slow_step_down
	slow_step_down
	step_end
	
Movement_ArenaWalk5:
	slow_step_up
	slow_step_up
	slow_step_up
	slow_step_up
	step_end
	
Movement_ArenaWalkAway:
	step_right
	step_right
	step_right
	step_right
	step_right
	step_end
	
Movement_PokemonLeagueArena_DisguiseMan:
	turn_head_left
	turn_head_up
	turn_head_right
	turn_head_down
	turn_head_left
	turn_head_up
	turn_head_right
	turn_head_down
	turn_head_left
	turn_head_up
	turn_head_right
	step_sleep 1
	turn_head_down
	step_sleep 1
	turn_head_left
	step_sleep 1
	turn_head_up
	step_sleep 1
	turn_head_right
	step_sleep 2
	turn_head_down
	step_sleep 2
	turn_head_left
	step_sleep 2
	turn_head_up
	step_sleep 3
	turn_head_right
	step_sleep 6
	turn_head_down
	step_sleep 12
	step_end
	
Movement_PokemonLeagueArena_DisguiseMan2:
	turn_head_down
	step_sleep 12
	turn_head_left
	step_sleep 6
	turn_head_up
	step_sleep 3
	turn_head_right
	step_sleep 2
	turn_head_down
	step_sleep 2
	turn_head_left
	step_sleep 2
	turn_head_up
	step_sleep 1
	turn_head_right
	step_sleep 1
	turn_head_down
	step_sleep 1
	turn_head_left
	step_sleep 1
	turn_head_up
	turn_head_right
	turn_head_down
	turn_head_left
	turn_head_up
	turn_head_right
	turn_head_down
	turn_head_left
	turn_head_up
	turn_head_right
	turn_head_down
	step_end
	
ArenaWindowStuff:
	hlcoord 0, 12
	decoord 0, 0
	ld bc, 6 * BG_MAP_WIDTH
	call CopyBytes
	hlcoord 0, 12, wAttrMap
	decoord 0, 0, wAttrMap
	ld bc, 6 * BG_MAP_WIDTH
	call CopyBytes
	farcall HDMATransfer_OnlyTopSixRows
	ld hl, rIE
	set LCD_STAT, [hl]
	ld a, 7
	ldh [hWX], a
	ld a, 96
	ldh [hWY], a
	ld a, 2
	ldh [hLCDTrain], a
	ret
	
ArenaClearWindowStuff:
	ld hl, rIE
    res LCD_STAT, [hl]
    xor a
    ldh [hLCDTrain], a
    ld a, $B0
    ldh [hWY], a
	ld a, 7
    ldh [hWX], a
	ret
	
LetTheBattleBeginTilemap:
INCBIN "gfx/island_cutscene/let_the_battle_begin.tilemap"

LetTheBattleBeginAttrmap:
INCBIN "gfx/island_cutscene/let_the_battle_begin.attrmap"
	