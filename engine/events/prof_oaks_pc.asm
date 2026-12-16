
ProfOaksPC:
	ret

ProfOaksPCBoot: ; 0x265ee
	call Rate
;	call PlaySFX ; sfx loaded by previous Rate function call
;	call JoyWaitAorB
	jp WaitSFX

ProfOaksPCRating:
	ret

Rate::
; calculate Seen/Owned
	ld hl, wPokedexSeen
	ld b, wEndPokedexSeen - wPokedexSeen
	call CountSetBits
	ld [wd002], a
	ld hl, wPokedexCaught
	ld b, wEndPokedexCaught - wPokedexCaught
	call CountSetBits
	ld [wd003], a

	call .UpdateRatingBuffers
	ld hl, OakPCText
	call PrintText
	call FindOakRating
	ret

.UpdateRatingBuffers: ; 0x26647
	ld hl, wStringBuffer3
	ld de, wd002
	call .UpdateRatingBuffer
	ld hl, wStringBuffer4
	ld de, wd003
	; fallthrough

.UpdateRatingBuffer: ; 0x2665a
	push hl
	ld a, "@"
	ld bc, ITEM_NAME_LENGTH
	call ByteFill
	pop hl
	lb bc, PRINTNUM_LEFTALIGN | 1, 3
	jp PrintNum

FindOakRating:
	ld c, a
	ld b, 1
.loop
	ld a, [hl]
	cp c
	jr nc, .match
	inc hl
	inc b
	jr .loop

.match
	ld a, b
	ld [wScriptVar], a
	ret

OakRatings: ; 0x2667f
	db  9	;OakRating01
	db  24	;OakRating02
	db  49	;OakRating03
	db  99	;OakRating04
	db 149	;OakRating05
	db 199	;OakRating06
	db 249	;OakRating07
	db 252	;OakRating08
	db 255	;OakRating09

OakPCText:
	text_jump _OakPCText
	db "@"
