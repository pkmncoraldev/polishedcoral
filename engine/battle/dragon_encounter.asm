DragonEncounter::
	ld hl, RivalFakeOutEndingText
	call StdBattleTextBox
	ld c, 25
	call DelayFrames
	ld de, MUSIC_NONE
	call PlayMusic
	eventflagset EVENT_DONT_ADJUST_CRY_VOLUME
	ld a, $33
	ld [wVolume], a
	ld a, DRAGONITE
	call PlayCry
	call WaitSFX
	ld a, $77
	ld [wVolume], a
	eventflagreset EVENT_DONT_ADJUST_CRY_VOLUME
	farcall EmptyBattleTextBox
	ld c, 50
	call DelayFrames
	ld hl, DragonEncounterText
	call StdBattleTextBox
	call WaitSFX
	ld c, 75
	call DelayFrames
	farcall EmptyBattleTextBox
	ld c, 25
	call DelayFrames
	ld hl, DragonEncounterText5
	call StdBattleTextBox
	ld c, 75
	call DelayFrames
	farcall EmptyBattleTextBox
	
	xor a
	ld [wBattleEnded], a
	call WaitSFX
;	ld c, 120
;	call DelayFrames
	ld a, 50	;dragonite level
	ld [wCurPartyLevel], a
	ld a, ALOLAN_FORM
	ld [wOTPartyMon1Form], a
	ld [wEnemyMonForm], a
	ld [wWildMonForm], a
;	ld [wBattleMonForm], a
	
	ld c, 10
	call DelayFrames
	ld a, DRAGONITE
	ld [wEnemyMonSpecies], a
	ld [wTempEnemyMonSpecies], a
	ld [wCurPartySpecies], a
	farcall FinalPkmnAnimationSlideOut
	ld c, 75
	call DelayFrames
	ld de, SFX_SWORDS_DANCE
	call PlaySFX
	ld c, 35
	call DelayFrames
	ld de, SFX_WHIRLWIND
	call PlaySFX
	farcall BattleWinSlideInEnemyTrainerFrontpic.outer_loop
	farcall InitEnemyWildmon
	ld a, TRAINER_BATTLE
	ld [wBattleMode], a
	
	ld c, 100
	call DelayFrames
	ld hl, DragonEncounterText2
	call StdBattleTextBox
	call WaitSFX
	ld c, 25
	call DelayFrames
	farcall PlayMonAnimAfterFormChange
	call WaitSFX
	ld c, 50
	call DelayFrames
	ld hl, DragonEncounterText3
	call StdBattleTextBox
	ld de, MUSIC_RIVAL_BATTLE_2
	call PlayMusic
	ld a, 70
	ld [wPorygonEncounterNumber], a	;used to draw ?? instead of level
	farcall BattleAnimRestoreHuds
	ld hl, DragonEncounterText4
	call StdBattleTextBox
	ld c, 100
	call DelayFrames
	eventflagreset EVENT_START_DRAGON_ENCOUNTER
	ld a, RIVAL_END
	ld [wTrainerClass], a
	ret
	
RivalFakeOutEndingText:
	text "Of course.<WAIT_L>"
	line "But it's ok."
	
	para "The outcome didn't"
	line "matter this time."
	
	para "I think I finally"
	line "get what you have,"
	cont "that I lack."
	
	para "What separates a"
	line "TRAINER like you"
	cont "from one like me."
	
	para "I think it's"
	line "time I-"
	done
	
DragonEncounterText:
	text "What the!?"
	done
	
DragonEncounterText2:
	text "<RIVAL>: Could it"
	line "be?"
	
	para "You've finally"
	line "revealed yourself!"
	
	para "But why now?"
	
	para " "
	done
	
DragonEncounterText3:
	text "<RIVAL>:…<WAIT_L><WAIT_M>I think"
	line "I understand."
	
	para "Ok, <PLAYER>!"
	
	para "One last time!"
	
	para " <WAIT_L><WAIT_M>"
	done
	
DragonEncounterText4:
	text "Go all out"
	line "against us!"
	done
	
DragonEncounterText5:
	text "What is that!?"
	done