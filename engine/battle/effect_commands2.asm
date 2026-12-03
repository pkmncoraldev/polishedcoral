BeakBlastBattleCommand:
	call CheckUsingBeakBlast
	ld a, [hl]
	cp 0
	ret nz
	ld a, 1
	ld [hl], a
	
	xor a
	ld [wNumHits], a
	ld a, $1
	ld [wKickCounter], a
	ld de, BEAK_BLAST
	farcall Call_PlayBattleAnim
	xor a
	ld [wKickCounter], a
	
	ld hl, BattleText_StartBeakBlast
	farcall StdBattleTextBox
	ld b, pickpocket_command
	farjp SkipToBattleCommandAfter

HandleBeakBlast:
	farcall SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	ld hl, wPlayerBeakBlastActive
	ldh a, [hBattleTurn]
	and a
	jr z, .okay
	ld hl, wEnemyBeakBlastActive

.okay
	ld a, [hl]
	cp 0
	ret z

	farcall HasUserEndturnSwitched
	jr nz, .do_beak_blast

	; Beak Blast misses automatically
	xor a
	ld [hl], a
	ld hl, BattleText_UsersBeakBlastMissed
	farjp StdBattleTextBox

.do_beak_blast
	push hl
	ld hl, BattleText_TargetWasHitByBeakBlast
	farcall StdBattleTextBox

	ld a, BATTLE_VARS_MOVE
	farcall GetBattleVarAddr
	push af
	ld a, BEAK_BLAST
	ld [hl], a

	farcall UpdateMoveData
	xor a
	ld [wAttackMissed], a
	ld [wAlreadyDisobeyed], a
	farcall DoMove
	xor a
	ld [wCurDamage], a
	ld [wCurDamage + 1], a

	ld a, BATTLE_VARS_MOVE
	farcall GetBattleVarAddr
	pop af
	ld [hl], a
	
	pop hl
	xor a
	ld [hl], a

	farcall UpdateBattleMonInParty
	jp UpdateEnemyMonInParty
	
CheckUsingBeakBlast:
	ld hl, wPlayerBeakBlastActive
	ldh a, [hBattleTurn]
	and a
	jr z, .okay
	ld hl, wEnemyBeakBlastActive
.okay
	ld a, [hl]
	and a
	ret
	
CheckBeakBlastBurn:
	ld hl, wEnemyBeakBlastActive
	ldh a, [hBattleTurn]
	and a
	jr z, .okay
	ld hl, wPlayerBeakBlastActive
.okay
	ld a, [hl]
	and a
	ret
	