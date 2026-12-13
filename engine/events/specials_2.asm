SpecialGiveShinyDitto:

; Adding to the party.
	xor a
	ld [wMonType], a

; Level 5 Ditto.
	ld a, DITTO
	ld [wCurPartySpecies], a
	ld a, 5
	ld [wCurPartyLevel], a

	predef TryAddMonToParty
	jr nc, .NotGiven

; Caught data.
	lb bc, MALE, PREMIER_BALL
	farcall SetGiftPartyMonCaughtData

; Holding an Everstone for breeding natures.
	ld hl, wPartyMon1Item
	call _GetLastPartyMonAttribute
	ld [hl], EVERSTONE

; OT ID. Guaranteed to not be the same as the player's for Masuda method breeding.
	ld hl, wPartyMon1ID + 1
	call _GetLastPartyMonAttribute
	ld a, [wPlayerID + 1]
	add %01100101
	ld [hld], a
	ld a, [wPlayerID]
	adc %10100110
	ld [hl], a

; DVs and personality.
	ld hl, wPartyMon1DVs
	call _GetLastPartyMonAttribute
; Max IVs.
rept 3
	ld a, $ff
	ld [hli], a
endr
; Shiny with hidden ability.
	ld a, SHINY_MASK | HIDDEN_ABILITY | QUIRKY
	ld [hli], a
	ld a, MALE
	ld [hl], a

; Recalculate stats after changing DVs and Nature
	ld hl, wPartyMon1MaxHP
	call _GetLastPartyMonAttribute
	ld d, h
	ld e, l
	ld hl, wPartyMon1EVs - 1
	call _GetLastPartyMonAttribute
	ld b, TRUE
	predef CalcPkmnStats

; Nickname.
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonNicknames
	call SkipNames
	ld de, .Nickname
	call CopyName2

; OT.
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonOT
	call SkipNames
	ld de, .OT
	call CopyName2

	ld a, TRUE
	ld [wScriptVar], a
	ret

.NotGiven:
	xor a ; ld a, FALSE
	ld [wScriptVar], a
	ret

.OT:
	db "Mr.<PK><MN>@"
.Nickname:
	db "Masuda@"

_GetLastPartyMonAttribute:
	ld a, [wPartyCount]
	dec a
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	ret

Special_BillsGrandfather: ; 73f7
	farcall SelectMonFromParty
	jr c, .cancel
	ld a, [wCurPartySpecies]
	ld [wScriptVar], a
	ld [wNamedObjectIndexBuffer], a
	call GetPokemonName
	jp CopyPokemonName_Buffer1_Buffer3

.cancel
	xor a
	ld [wScriptVar], a
	ret

Special_HiddenPowerGuru:
	farcall SelectMonFromParty
	jr c, .cancel
	ld a, MON_IS_EGG
	call GetPartyParamLocation
	bit MON_IS_EGG_F, [hl]
	jr nz, .egg
	ld [wNamedObjectIndexBuffer], a
	call GetPokemonName
	call CopyPokemonName_Buffer1_Buffer3
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1DVs
	call GetPartyLocation
	farcall GetHiddenPowerType
	ld [wNamedObjectIndexBuffer], a
	farcall GetTypeName
	ld a, $2
.done
	ld [wScriptVar], a
	ret

.cancel
	ld a, $0
	jr .done

.egg
	ld a, $1
	jr .done

Special_YoungerHaircutBrother: ; 7413
	ld hl, Data_YoungerHaircutBrother
	jr MassageOrHaircut

Special_OlderHaircutBrother: ; 7418
	ld hl, Data_OlderHaircutBrother
	jr MassageOrHaircut

Special_DaisyMassage: ; 741d
	ld hl, Data_DaisyMassage
	jr MassageOrHaircut

Special_CianwoodPhotograph:
	ld hl, Data_CianwoodPhotograph
	jr MassageOrHaircut

Special_ReiBlessing:
	ld hl, Data_ReiBlessing

MassageOrHaircut: ; 7420
	push hl
	farcall SelectMonFromParty
	pop hl
	jr c, .nope
	ld a, MON_IS_EGG
	push hl
	call GetPartyParamLocation
	bit MON_IS_EGG_F, [hl]
	pop hl
	jr nz, .egg
	push hl
	call GetCurNick
	call CopyPokemonName_Buffer1_Buffer3
	pop hl
	call Random
.loop
	sub [hl]
	jr c, .ok
	inc hl
	inc hl
	inc hl
	jr .loop

.ok
	inc hl
	ld a, [hli]
	ld [wScriptVar], a
	ld c, [hl]
	jp ChangeHappiness

.nope
	xor a
	ld [wScriptVar], a
	ret

.egg
	ld a, 1
	ld [wScriptVar], a
	ret

INCLUDE "data/events/happiness_probabilities.asm"

CopyPokemonName_Buffer1_Buffer3: ; 746e
	ld hl, wStringBuffer1
	ld de, wStringBuffer3
	ld bc, PKMN_NAME_LENGTH
	rst CopyBytes
	ret

DEF CINDY_EGGY_ID EQU 18297

SpecialGiveShinyTogepi:
; Adding to the party.
	xor a
	ld [wMonType], a

; Level 10 Togepi
	ld a, TOGEPI
	ld [wCurPartySpecies], a
	ld a, 18
	ld [wCurPartyLevel], a
	ld [wTempMonCaughtLevel], a

	predef TryAddMonToParty
	jp nc, .NotGiven

; Caught data.
	lb bc, FEMALE, POKE_BALL
	farcall SetGiftPartyMonCaughtData

; Holding a Rare Candy.
	ld hl, wPartyMon1Item
	call _GetLastPartyMonAttribute
	ld [hl], RARE_CANDY

; OT ID.
	ld hl, wPartyMon1ID
	call _GetLastPartyMonAttribute
	ld a, CINDY_EGGY_ID / $100
	ld [hli], a
	ld [hl], CINDY_EGGY_ID % $100

; DVs and personality.
	ld hl, wPartyMon1DVs
	call _GetLastPartyMonAttribute
; Good IVs.
rept 3
	ld a, $bb
	ld [hli], a
endr
; Shiny with hidden ability.
	ld a, SHINY_MASK | HIDDEN_ABILITY | BASHFUL
	ld [hli], a
	ld a, MALE
	ld [hl], a

; Recalculate stats after changing DVs and Nature
	ld hl, wPartyMon1MaxHP
	call _GetLastPartyMonAttribute
	ld d, h
	ld e, l
	ld hl, wPartyMon1EVs - 1
	call _GetLastPartyMonAttribute
	ld b, TRUE
	predef CalcPkmnStats
	
; Fill HP
	call FillGiftMonHP

; Nickname.
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonNicknames
	call SkipNames
	ld de, .Nickname
	call CopyName2

; OT.
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonOT
	call SkipNames
	ld de, .OT
	call CopyName2

	ld a, TRUE
	ld [wScriptVar], a
	
; Happiness
	ld hl, wPartyMon1Happiness
	call _GetLastPartyMonAttribute
	ld [hl], 140
	
; Caught Level
	ld hl, wPartyMon1CaughtLevel
	call _GetLastPartyMonAttribute
	ld [hl], 18
	
; Caught Location
	ld hl, wPartyMon1CaughtLocation
	call _GetLastPartyMonAttribute
	ld a, [wCurrentLandmark]
	ld [hl], a
	ret

.NotGiven:
	xor a ; ld a, FALSE
	ld [wScriptVar], a
	ret

.OT:
	db "CINDY@"
.Nickname:
	db "EGGY@"
	
DEF RIVAL_ID EQU 63474

SpecialGiveRivalStarter:
; Adding to the party.
	xor a
	ld [wMonType], a
	
; Rival's starter final evo stored in wSunsetLighthouseTrigger.
	ld a, [wSunsetLighthouseTrigger]
	ld [wCurPartySpecies], a
	ld [wd265], a
	ld a, 55
	ld [wCurPartyLevel], a

	predef TryAddMonToParty
	jp nc, .NotGiven

; Caught data.
	lb bc, MALE, POKE_BALL
	farcall SetGiftPartyMonCaughtData

; Holding nothing.
	ld hl, wPartyMon1Item
	call _GetLastPartyMonAttribute
	ld [hl], NO_ITEM

; OT ID.
	ld hl, wPartyMon1ID
	call _GetLastPartyMonAttribute
	ld a, RIVAL_ID / $100
	ld [hli], a
	ld [hl], RIVAL_ID % $100

; DVs and personality.
	ld hl, wPartyMon1DVs
	call _GetLastPartyMonAttribute
; Good IVs.
rept 3
	ld a, $bb
	ld [hli], a
endr
	ld a, ABILITY_1 | HARDY
	ld [hli], a
	ld a, MALE
	ld [hl], a

; Recalculate stats after changing DVs and Nature
	ld hl, wPartyMon1MaxHP
	call _GetLastPartyMonAttribute
	ld d, h
	ld e, l
	ld hl, wPartyMon1EVs - 1
	call _GetLastPartyMonAttribute
	ld b, TRUE
	predef CalcPkmnStats
	
; Fill HP
	call FillGiftMonHP

; Nickname.
	; ld a, [wPartyCount]
	; dec a
	; ld hl, wPartyMonNicknames
	; call SkipNames
	; ld de, .Nickname
	; call CopyName2

; OT.
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonOT
	call SkipNames
	ld de, .OT
	call CopyName2

	ld a, TRUE
	ld [wScriptVar], a
	
; Happiness
	ld hl, wPartyMon1Happiness
	call _GetLastPartyMonAttribute
	ld [hl], 70
	
; Caught Level
	ld hl, wPartyMon1CaughtLevel
	call _GetLastPartyMonAttribute
	ld [hl], 5
	
; Caught Location
	ld hl, wPartyMon1CaughtLocation
	call _GetLastPartyMonAttribute
	ld a, SUNSET_CAPE
	ld [hl], a
	
; Moves
	ld hl, wPartyMon1Moves
	call _GetLastPartyMonAttribute
	push hl
	call GetRivalStarterMoves
	pop hl
	call WriteRivalStarterMoves
	call GetPokemonName
	ret

.NotGiven:
	xor a ; ld a, FALSE
	ld [wScriptVar], a
	ret

.OT:
	db "<RIVAL>@"
	
FillGiftMonHP:
	ld hl, wPartyMon1MaxHP
	call _GetLastPartyMonAttribute
	push hl
	ld hl, wPartyMon1HP
	call _GetLastPartyMonAttribute
	pop de
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hl], a
	ret
	
GetRivalStarterMoves:
	ld a, [wCurPartySpecies]
	ld d, a
	ld hl, RivalStarterMoves
.loop
	ld a, [hl]
	cp -1
	ret z
	cp d
	jr z, .got_it
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	jr .loop
.got_it
	inc hl
	ld e, l
	ld d, h
	ret
	
WriteRivalStarterMoves:
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	inc de
	ld [hli], a
	ret
	
RivalStarterMoves:
	db VENUSAUR
		db LEECH_SEED, GIGA_DRAIN, TOXIC, SLUDGE
	db CHARIZARD
		db FLAME_BURST, SAND_ATTACK_SMOKESCREEN_FLASH, AIR_SLASH, DRAGON_RAGE
	db BLASTOISE
		db BODY_SLAM, CALM_MIND, PETAL_DANCE, SYNTHESIS_MOONLIGHT_MORNING_SUN
	db MEGANIUM
		db BODY_SLAM, CALM_MIND, PETAL_DANCE, SYNTHESIS_MOONLIGHT_MORNING_SUN
	db TYPHLOSION
		db FLAMETHROWER, SAND_ATTACK_SMOKESCREEN_FLASH, FLAME_CHARGE, QUICK_ATTACK
	db FERALIGATR
		db ICE_FANG, SCARY_FACE_COTTON_SPORE_STRING_SHOT, AQUA_JET, CRUNCH
	db -1
	
	
Special_StartRanchRaceTimer: ; 11490
	farjp StartRanchRaceTimer
	
Special_StopLandmarkTimer:
	xor a
	ld [wLandmarkSignTimer], a
	ret
	
Special_StartLandmarkTimer:
	ld a, $6f
	ld [wLandmarkSignTimer], a
	ret
	