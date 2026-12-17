	dw .frame1
	dw .frame2
	dw .frame3
	dw .frame4
	dw .frame5
.frame1
	db $00 ; bitmask
	db $31, $00, $32, $33, $34, $35, $36, $37, $38, $39, $3a, $3b
.frame2
	db $01 ; bitmask
	db $3c, $3d, $3e, $3f, $40, $41, $42
.frame3
	db $02 ; bitmask
	db $43, $00, $32, $33, $44, $3f, $41, $36, $37, $38, $45, $00, $39, $3a, $3b
.frame4
	db $03 ; bitmask
	db $3c, $3d, $3e, $3f, $40, $41, $42, $45, $00
.frame5
	db $04 ; bitmask
