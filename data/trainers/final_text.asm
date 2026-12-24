WriteFinalPkmnText::
	call GetFinalPkmnTextPointer
	jp BattleTextBox

GetFinalPkmnTextPointer::
	ld a, [wOtherTrainerClass]
	ld hl, FinalTextClassList
	call .findinarray
	jr nc, .nothing
	ld a, [wOtherTrainerID]
.loop
	dec a
	cp 0
	jr z, .finish
	inc hl
	inc hl
	jr .loop

.findinarray:
	push de
	ld de, 3
	call IsInArray
	pop de
	ret nc
	inc hl
.finish:
	ld a, [hli]
	ld h, [hl]
	ld l, a
	or h
	jr z, .nothing
	scf
	ret

.nothing:
	xor a
	ret	

FinalTextClassList:
	dbw STANLEY, .FinalText_Stanley
	dbw RODNEY, .FinalText_Rodney
	dbw WENDY, .FinalText_Wendy
	dbw CHARLIE, .FinalText_Charlie
	dbw POLLY, .FinalText_Polly
	dbw LEILANI, .FinalText_Leilani
	dbw ROCKY, .FinalText_Rocky
	dbw DARCY, .FinalText_Darcy
	dbw RIVAL, .FinalText_Rival
	dbw RIVAL_S, .FinalText_Rival_S
	dbw RIVAL_END, .FinalText_Rival_End
	dbw KAGE, .FinalText_Kage
	dbw LOCKE, .FinalText_Locke
	dbw FRANKIE, .FinalText_Frankie
	dbw MALL_COP, .FinalText_MallCop
	dbw DOJO_MASTER, .FinalText_DojoMaster
	dbw ERIKA, .FinalText_Erika
	dbw LEDIAN_RANGER, .FinalText_LedianRanger
	dbw POLICE_CAPTAIN, .FinalText_PoliceCaptain
	dbw SNARE_BOSS, .FinalText_SnareBoss
	dbw STANLEY_TOURNEY, .FinalText_Stanley2
	dbw RODNEY_TOURNEY, .FinalText_Rodney2
	dbw WENDY_TOURNEY, .FinalText_Wendy2
	dbw CHARLIE_TOURNEY, .FinalText_Charlie2
	dbw POLLY_TOURNEY, .FinalText_Polly2
	dbw LEILANI_TOURNEY, .FinalText_Leilani2
	dbw ROCKY_TOURNEY, .FinalText_Rocky2
	dbw DARCY_TOURNEY, .FinalText_Darcy2
	dbw MINA_TOURNEY, .FinalText_Mina
	dbw FRANKIE_TOURNEY, .FinalText_Frankie
	dbw DOJO_MASTER_TOURNEY, .FinalText_DojoMaster
	dbw ERIKA_TOURNEY, .FinalText_Erika
	dbw LEDIAN_RANGER_TOURNEY, .FinalText_LedianRanger
	dbw POLICE_CAPTAIN_TOURNEY, .FinalText_PoliceCaptain
	db -1

.FinalText_Stanley:
	dw Stanley_FirstBattleFinalPkmnText
	
.FinalText_Stanley2:
	dw Stanley_RematchFinalPkmnText
	
.FinalText_Rodney:
	dw Rodney_FirstBattleFinalPkmnText
	
.FinalText_Rodney2:
	dw Rodney_RematchFinalPkmnText
	
.FinalText_Wendy:
	dw Wendy_FirstBattleFinalPkmnText
	
.FinalText_Wendy2:
	dw Wendy_RematchFinalPkmnText
	
.FinalText_Charlie:
	dw Charlie_FirstBattleFinalPkmnText
	
.FinalText_Charlie2:
	dw Charlie_RematchFinalPkmnText
	
.FinalText_Polly:
	dw Polly_FirstBattleFinalPkmnText
	
.FinalText_Polly2:
	dw Polly_RematchFinalPkmnText
	
.FinalText_Leilani:
	dw Leilani_FirstBattleFinalPkmnText
	
.FinalText_Leilani2:
	dw Leilani_RematchFinalPkmnText
	
.FinalText_Rocky:
	dw Rocky_FirstBattleFinalPkmnText
	
.FinalText_Rocky2:
	dw Rocky_RematchFinalPkmnText
	
.FinalText_Darcy:
	dw Darcy_FirstBattleFinalPkmnText
	
.FinalText_Darcy2:
	dw Darcy_RematchFinalPkmnText

.FinalText_Rival:
	dw Rival_1_FinalPkmnText
	dw Rival_1_FinalPkmnText
	dw Rival_1_FinalPkmnText
	dw Rival_1_FinalPkmnText
	dw Rival_1_FinalPkmnText
	dw Rival_1_FinalPkmnText
	dw Rival_2_FinalPkmnText
	dw Rival_2_FinalPkmnText
	dw Rival_2_FinalPkmnText
	dw Rival_2_FinalPkmnText
	dw Rival_2_FinalPkmnText
	dw Rival_2_FinalPkmnText
	dw Rival_3_FinalPkmnText
	dw Rival_3_FinalPkmnText
	dw Rival_3_FinalPkmnText
	dw Rival_3_FinalPkmnText
	dw Rival_3_FinalPkmnText
	dw Rival_3_FinalPkmnText
	dw Rival_4_FinalPkmnText
	dw Rival_4_FinalPkmnText
	dw Rival_4_FinalPkmnText
	dw Rival_4_FinalPkmnText
	dw Rival_4_FinalPkmnText
	dw Rival_4_FinalPkmnText
	
.FinalText_Rival_S:
	dw Rival_S_1_FinalPkmnText
	dw Rival_S_1_FinalPkmnText
	dw Rival_S_1_FinalPkmnText
	dw Rival_S_1_FinalPkmnText
	dw Rival_S_1_FinalPkmnText
	dw Rival_S_1_FinalPkmnText
	dw Rival_S_2_FinalPkmnText
	dw Rival_S_2_FinalPkmnText
	dw Rival_S_2_FinalPkmnText
	dw Rival_S_2_FinalPkmnText
	dw Rival_S_2_FinalPkmnText
	dw Rival_S_2_FinalPkmnText
	dw Rival_S_3_FinalPkmnText
	dw Rival_S_3_FinalPkmnText
	dw Rival_S_3_FinalPkmnText
	dw Rival_S_3_FinalPkmnText
	dw Rival_S_3_FinalPkmnText
	dw Rival_S_3_FinalPkmnText
	
.FinalText_Rival_End
	dw Rival_End_FinalPkmnText

.FinalText_Kage:
	dw Kage_SunbeamFinalPkmnText
	dw Kage_InnFinalPkmnText
	dw Kage_NettFinalPkmnText
	
.FinalText_Locke:
	dw Locke_TrainFinalPkmnText
	dw Locke_MuseumFinalPkmnText
	dw Locke_NettFinalPkmnText
	
.FinalText_Mina
	dw Mina_FinalPkmnText
	
.FinalText_Frankie:
	dw Frankie_FinalPkmnText
	
.FinalText_MallCop:
	dw MallCop_FinalPkmnText
	
.FinalText_DojoMaster:
	dw DojoMaster_FinalPkmnText
	
.FinalText_Erika:
	dw Erika_FinalPkmnText
	
.FinalText_LedianRanger:
	dw LedianRanger_FinalPkmnText
	
.FinalText_PoliceCaptain:
	dw PoliceCaptain_FinalPkmnText
	
.FinalText_SnareBoss
	dw SnareBoss_FinalPkmnText	
	
Rival_2_FinalPkmnText:
	text "Come on!"
	
	para "What was that,"
	line "SNUBBULL!?"
	prompt
	
Rival_3_FinalPkmnText:
	text "How the-?"
	
	para "Argh!<WAIT_S> Get it"
	line "together!"
	prompt
	
Rival_4_FinalPkmnText:
	text "Maybe he's right"
	line "about you…"
	
	para "Maybe you really"
	line "ARE…"
	prompt
	
Rival_S_1_FinalPkmnText:
	text "Of course…"
	
	para "It's always the"
	line "same with you!"
	prompt
	
Rival_S_2_FinalPkmnText:
	text "This is a waste"
	line "of my time!"
	prompt
	
Rival_S_3_FinalPkmnText:
	text "DRAGON!<WAIT_S>"
	line "ARE YOU WATCHING?"
	
	para "NOW!<WAIT_S>"
	line "SHOW YOURSELF!"
	prompt
	
Rival_End_FinalPkmnText:
	text "Heh."
	
	para "Same as it"
	line "always is."
	prompt
	
Stanley_FirstBattleFinalPkmnText:
Stanley_RematchFinalPkmnText:
	text "Interesting…"
	
	para "But it's not"
	line "over yet!"
	prompt
	
Rodney_FirstBattleFinalPkmnText:
Rodney_RematchFinalPkmnText:
	text "GAH <WAIT_S>HA <WAIT_S>HA!"
	
	para "Here comes the"
	line "tsunami!"
	prompt
	
Wendy_FirstBattleFinalPkmnText:
Wendy_RematchFinalPkmnText:
	text "Woah, you aren't"
	line "kidding around."
	
	para "I'd better get"
	line "serious!"
	prompt

Charlie_FirstBattleFinalPkmnText:
Charlie_RematchFinalPkmnText:
	text "Keep it together"
	line "now, kid."
	
	para "Don't let the"
	line "heat get to you!"
	prompt

Polly_FirstBattleFinalPkmnText:
	text "Uhh… <WAIT_M>Wait.<WAIT_M>"
	line "What's going on?"
	
	para "What's this"
	line "feeling?"
	prompt
	
Polly_RematchFinalPkmnText:
	text "Yes! <WAIT_M>Yes!"
	
	para "That feeling"
	line "again!"
	prompt
	
Leilani_FirstBattleFinalPkmnText:
Leilani_RematchFinalPkmnText:
	text "Settle down, dear."
	
	para "You haven't got"
	line "the best of GRAMMA"
	cont "yet!"
	prompt
	
Rocky_FirstBattleFinalPkmnText:
	text "You really are"
	line "something, huh?"
	prompt
	
Rocky_RematchFinalPkmnText:
	text "Impressive"
	line "as usual."
	prompt
	
Darcy_FirstBattleFinalPkmnText:
	text "Come on, <PLAYER>!"
	
	para "It's time for"
	line "both of us to"
	cont "prove ourselves!"
	prompt
	
Darcy_RematchFinalPkmnText:
	text "It's no wonder"
	line "GRANDPA deemed"
	cont "you worthy!"
	prompt
	
Kage_SunbeamFinalPkmnText:
	text "You got guts, kid."
	line "I'll give you that."
	
	para "Not guts like my"
	line "URSARING, though!"
	prompt
	
Kage_InnFinalPkmnText:
	text "ENOUGH!"
	
	para "I WILL cut you"
	line "down to size,"
	cont "you brat!"
	prompt
	
Kage_NettFinalPkmnText:
	text "HRAAAAAH!!"
	prompt
	
Locke_TrainFinalPkmnText:
	text "Who do you think"
	line "you are?"
	
	para "TEAM SNARE isn't"
	line "to be trifled"
	cont "with!"
	prompt
	
Locke_MuseumFinalPkmnText:
	text "Is this what"
	line "I'm reduced to?"

	para "Just buying a"
	line "child some time?"
	prompt
	
Locke_NettFinalPkmnText:
	text "Just! Go!"
	line "Down!"
	prompt
	
Mina_FinalPkmnText:
	text "Even if I lose,"
	line "battling you is"
	cont "always a fun time."
	prompt
	
Frankie_FinalPkmnText:
	text "GRAAAHHHH!"
	
	para "NIDOKIIIIINGS!"
	prompt
	
MallCop_FinalPkmnText:
	text "We got an 87-12"
	line "here!"
	
	para "Code blue!"
	line "Code purple!"
	
	para "Requesting"
	line "backup!"
	prompt
	
Rival_1_FinalPkmnText:
DojoMaster_FinalPkmnText:
	text "…"
	prompt

Erika_FinalPkmnText:
	text "Amazing!"
	
	para "Let's finish out"
	line "strong!"
	prompt

LedianRanger_FinalPkmnText:
	text "Go! <WAIT_S>Go!<WAIT_S>"
	line "LEDIAN RANGER!"
	
	para "Activate HYPER"
	line "MECHA BATTLE MODE!"
	prompt

PoliceCaptain_FinalPkmnText:
	text "NO! <WAIT_S>NO! <WAIT_S>NO! <WAIT_S>NO! <WAIT_S>NO!"
	
	para "Respect my"
	line "authority!"
	prompt
	
SnareBoss_FinalPkmnText:
	text "…"
	
	para "My company…"
	
	para "My legacy…"
	
	para "It can't end like"
	line "this!"
	prompt
	