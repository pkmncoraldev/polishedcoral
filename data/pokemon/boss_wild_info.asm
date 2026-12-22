BossWildInfo:
	; species, form/battle, stat levels, moves
	; stat levels replace enemy's level for calculation of specific stats. HP skipped.
	; example: defense level 30 applied to a level 20 mon would mean def is calculated as if it were level 30. 0 = no adjustment.
	; used to adjust wild bosses' stats without effecting their real level when caught.
	; atk, def, spd, sat, sdf
	
	db LEDIAN, PLAIN_FORM, 0, 0, 0, 0, 0, LIGHT_SCREEN, REFLECT, SWIFT, PSYBEAM
	db MAGMAR, PLAIN_FORM, 25, 30, 25, 25, 30, FIERY_DANCE, FLAME_BURST, CLEAR_SMOG, FEINT_ATTACK
	db ELECTABUZZ, PLAIN_FORM, 20, 30, 25, 25, 30, BELLY_DRUM, THUNDERPUNCH, ROCK_SMASH, SWIFT
	db SUDOWOODO, PLAIN_FORM, 27, 30, 27, 27, 30, MEAN_LOOK_BLOCK_SPIDER_WEB, TRANSFORM_SKETCH_MIMIC_SPLASH_METRO, TAKE_DOWN, ROCK_THROW
	db SNORLAX, FIRST_BATTLE, 25, 25, 25, 25, 25, REST, SNORE, HEADBUTT, BITE
	db SPIRITOMB, PLAIN_FORM, 0, 32, 0, 0, 32, HEX, PSYCHIC_M, CALM_MIND, DISABLE
	db MAMOSWINE, PLAIN_FORM, 0, 40, 0, 0, 40, TAKE_DOWN, HAIL, ICE_FANG, HAZE
	db MUK, ALOLAN_FORM, 0, 42, 0, 0, 42, CRUNCH, BARRIER_IRON_DEFENSE_ACID_ARMOR, POISON_FANG, MINIMIZE
	db PORYGON, PLAIN_FORM, 0, 45, 0, 0, 45, TRI_ATTACK, ZAP_CANNON, SOFTBOILED_MILK_DRINK_RECOVER, CONVERSION
	db VOLCARONA, PLAIN_FORM, 45, 50, 50, 45, 50, FIERY_DANCE, LEECH_LIFE, QUIVER_DANCE, AMNESIA
	db MIMIKYU, PLAIN_FORM, 50, 55, 50, 50, 55, FAKE_OUT, SHADOW_CLAW, SWORDS_DANCE, PLAY_ROUGH
	db CLEFABLE, PLAIN_FORM, 50, 55, 50, 50, 55, MOONBLAST, COSMIC_POWER, TRANSFORM_SKETCH_MIMIC_SPLASH_METRO, SYNTHESIS_MOONLIGHT_MORNING_SUN
	db DRAKLOAK, PLAIN_FORM, 50, 55, 50, 50, 55, SHADOW_CLAW, DRAGON_DARTS, DRAGON_DANCE, PURSUIT
	db MAROWAK, ALOLAN_FORM, 0, 55, 0, 0, 55, SHADOW_BONE, FLARE_BLITZ, BONEMERANG, TAUNT
	db NOIVERN, PLAIN_FORM, 0, 55, 0, 0, 55, DRAGON_PULSE, CRUNCH, LEECH_LIFE, HYPER_VOICE
	db DITTO, PLAIN_FORM, 60, 60, 60, 60, 60, TRANSFORM_SKETCH_MIMIC_SPLASH_METRO, 0, 0, 0
	db CURSOLA, PLAIN_FORM, 0, 60, 0, 0, 55, CURSE, SOFTBOILED_MILK_DRINK_RECOVER, POWER_GEM, SHADOW_BALL	
	db LAPRAS, PLAIN_FORM, 58, 58, 58, 58, 58, HYDRO_PUMP, CONFUSE_RAY, ICE_BEAM, PERISH_SONG
	db SNORLAX, SECOND_BATTLE, 55, 55, 55, 55, 55, REST, GIGA_IMPACT, BULK_UP, CRUNCH
	db VILEPLUME, PLAIN_FORM, 0, 60, 60, 0, 60, GIGA_DRAIN, SOLAR_BEAM, HEAL_BELL_AROMA, SPORE
	db ARTICUNO, PLAIN_FORM, 60, 60, 60, 60, 60, ANCIENTPOWER, AGILITY_ROCK_POLISH, AURORA_BEAM, REFLECT
	db ZAPDOS, PLAIN_FORM, 60, 60, 60, 60, 60, ANCIENTPOWER, SHOCK_WAVE, AGILITY_ROCK_POLISH, LIGHT_SCREEN
	db MOLTRES, PLAIN_FORM, 60, 60, 60, 60, 60, ANCIENTPOWER, FLAME_BURST, SAFEGUARD, AIR_SLASH
	db -1
	
BossWildAbilities:
	db LEDIAN, HIDDEN_ABILITY
	db MAGMAR, HIDDEN_ABILITY
	db ELECTABUZZ, HIDDEN_ABILITY
	db SUDOWOODO, ABILITY_2
	db SNORLAX, ABILITY_2
	db SPIRITOMB, ABILITY_1
	db MAMOSWINE, HIDDEN_ABILITY
	db MUK, ABILITY_1
	db PORYGON, HIDDEN_ABILITY
	db VOLCARONA, ABILITY_1
	db MIMIKYU, ABILITY_1
	db CLEFABLE, ABILITY_2
	db DRAKLOAK, HIDDEN_ABILITY
	db MAROWAK, HIDDEN_ABILITY
	db NOIVERN, ABILITY_2
	db DITTO, HIDDEN_ABILITY
	db CURSOLA, ABILITY_1
	db LAPRAS, HIDDEN_ABILITY
	db VILEPLUME, HIDDEN_ABILITY
	db ARTICUNO, ABILITY_1
	db ZAPDOS, ABILITY_1
	db MOLTRES, ABILITY_1
	db -1
	
FindBossWildAbility::
	ld a, [wTempEnemyMonSpecies]
	ld hl, BossWildAbilities
	ld de, 2
    call IsInArray
    jr nc, .default
	ld a, b
	ld bc, 2
	ld hl, BossWildAbilities
	inc hl
	call AddNTimes
	ld a, [hl]
	jr .load
	
.default
	ld a, ABILITY_1
.load
	ld [wBuffer1], a
	ret
	
BoostStatLevels::
	push hl
	push de
	push bc
	
	ld a, [wTempEnemyMonSpecies]
	ld c, a
	ld a, [wEnemyMonForm]
	and FORM_MASK
	ld b, a
	ld hl, BossWildInfo
.loop
	ld a, [hli] ; species
	cp -1
	jr z, .no_adjustment
	cp c
	jr nz, .inc10andloop
	ld a, [hli] ; form
	and FORM_MASK
	cp b
	jr nz, .inc9andloop
	
	pop bc
	ld a, c
	push bc
	cp 1	;skip HP
	jr z, .no_adjustment
	dec a
.loop2
	dec a
	cp 0
	jr z, .found_stat
	inc hl
	jr .loop2
	
.found_stat
	ld a, [hl]
	cp 0
	jr z, .no_adjustment
;	ld a, c
	ld [wCurPartyLevel], a
.no_adjustment
	pop bc
	pop de
	pop hl
	ret
.inc10andloop
	inc hl
.inc9andloop
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	jr .loop
