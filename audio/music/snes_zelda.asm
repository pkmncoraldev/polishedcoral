Music_Snes_Zelda:
	musicheader 4, 1, Music_Snes_Zelda_Ch1
	musicheader 1, 2, Music_Snes_Zelda_Ch2
	musicheader 1, 3, Music_Snes_Zelda_Ch3
	musicheader 1, 4, Music_Snes_Zelda_Ch4

Music_Snes_Zelda_Ch1:
	tempo 192
	volume $77
	vibrato $9, $27
	dutycycle $3
	notetype $c, $86
	octave 2
	note __, 4
Music_Snes_Zelda_Ch1_loop:
	callchannel Music_Snes_Zelda_Ch1_1
	callchannel Music_Snes_Zelda_Ch1_1
	note __, 2
	note G_, 2
	note A#, 2
	note G_, 2
	note A#, 2
	note G_, 2
	note __, 2
	note F_, 2
	note A_, 2
	note F_, 2
	note A_, 2
	note F_, 2
	note __, 2
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	note __, 2
	note G_, 2
	note B_, 2
	note G_, 2
	note B_, 2
	note G_, 2
	note __, 2
	note G_, 2
	note A#, 2
	note G_, 2
	note A#, 2
	note G_, 2
	note __, 2
	note F_, 2
	note A_, 2
	note F_, 2
	note A_, 2
	note F_, 2
	note __, 2
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	note __, 2
	note F_, 2
	note A#, 2
	note F_, 2
	
	intensity $48
	dutycycle $3
	octave 3
	intensity $28
	note D#, 4
	intensity $48
	note D#, 12
	note D#, 8
	note D#, 4
	note D_, 12
	note D_, 12
	note C_, 8
	note C_, 4
	note C_, 8
	note C_, 4
	octave 2
	note A#, 12
	intensity $47
	note A#, 6
	intensity $48
	note __, 2
	octave 3
	intensity $28
	note D#, 4
	intensity $48
	note D#, 12
	note D#, 8
	note D#, 4
	note D_, 8
	note D_, 4
	intensity $68
	note B_, 12
	intensity $48
	note G_, 12
	note F_, 8
	note D#, 4
	note D_, 12
	intensity $47
	note D_, 2
	
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	loopchannel 0, Music_Snes_Zelda_Ch1_loop
	
Music_Snes_Zelda_Ch1_1:
	note __, 2
	note F_, 2
	note A#, 2
	octave 3
	note D_, 2
	octave 2
	note A#, 2
	note F_, 2
	note __, 2
	note D_, 2
	note G_, 2
	note A#, 2
	note G_, 2
	note D_, 2
	note __, 2
	note G_, 2
	note A#, 2
	octave 3
	note F_, 2
	octave 2
	note A#, 2
	note G_, 2
	note __, 2
	note F_, 2
	octave 3
	note C_, 2
	note D#, 2
	note C_, 2
	octave 2
	note A_, 2
	endchannel

Music_Snes_Zelda_Ch2:
	vibrato $12, $25
	dutycycle $1
	notetype $c, $95
	intensity $87
	octave 1
	note __, 4
Music_Snes_Zelda_Ch2loop:
	callchannel Music_Snes_Zelda_Ch2_1
	callchannel Music_Snes_Zelda_Ch2_1
	
	note D#, 12
	note F_, 12
	note D_, 12
	note G_, 12
	octave 2
	note C_, 12
	octave 1
	note F_, 12
	note A#, 12
	note A#, 8
	
	callchannel Music_Snes_Zelda_Ch2_hi
	note A#, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note D#, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note G_, 2
	note A#, 2
	note G_, 2
	note A#, 2
	note G_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note D#, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A_, 2
	note F_, 2
	note A_, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note D_, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note D_, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note C_, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note G_, 2
	note A#, 2
	note G_, 2
	note A#, 2
	note G_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A_, 2
	note F_, 2
	note A_, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note A#, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note G#, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note D#, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note G_, 2
	note A#, 2
	note G_, 2
	note A#, 2
	note G_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note D#, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A_, 2
	note F_, 2
	note A_, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note D_, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note G_, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note G_, 2
	note B_, 2
	note G_, 2
	note B_, 2
	note G_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note C_, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note G_, 2
	note A#, 2
	note G_, 2
	note A#, 2
	note G_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A_, 2
	note F_, 2
	note A_, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note A#, 2
	callchannel Music_Snes_Zelda_Ch2_hi
	note F_, 2
	note A#, 2
	note F_, 2
	note A#, 2
	note F_, 2
	callchannel Music_Snes_Zelda_Ch2_low
	note A#, 12
	loopchannel 0, Music_Snes_Zelda_Ch2loop
	
Music_Snes_Zelda_Ch2_1:
	note A#, 12
	note G_, 12
	octave 2
	note C_, 12
	octave 1
	note F_, 12
	endchannel
	
Music_Snes_Zelda_Ch2_hi:
	vibrato $9, $27
	dutycycle $3
	intensity $86
	octave 2
	endchannel
	
Music_Snes_Zelda_Ch2_low:
	vibrato $12, $25
	dutycycle $1
	intensity $87
	octave 1
	endchannel

Music_Snes_Zelda_Ch3: ; f0247
	stereopanning $ff
	notetype $c, $11
	dutycycle 1
	vibrato $00, $22
	callchannel Music_Snes_Zelda_Ch3_1
	callchannel Music_Snes_Zelda_Ch3_1
	note F_, 4
	note G_, 12
	octave 4
	note A_, 8
	octave 5
	note G_, 4
	note F_, 12
	note D_, 12
	note D_, 12
	note D_, 8
	note C_, 4
	octave 4
	note A#, 12
	intensity $21
	note A#, 6
	intensity $12
	note __, 2
	
	
	callchannel Music_Snes_Zelda_Ch3_2
	note A#, 12
	note F_, 12
	note D#, 8
	note D_, 4
	note D#, 8
	note F_, 4
	note D_, 12
	intensity $22
	note D_, 6
	intensity $12
	note __, 2
	callchannel Music_Snes_Zelda_Ch3_2
	note A#, 8
	note F_, 4
	octave 5
	note F_, 12
	note D#, 12
	note D_, 8
	note C_, 4
	octave 4
	note A#, 12
	intensity $22
	note A#, 6
	intensity $11
	note __, 2
	loopchannel 0, Music_Snes_Zelda_Ch3

Music_Snes_Zelda_Ch3_1:
	octave 4
	note F_, 4
	note A#, 8
	note F_, 4
	octave 5
	note D_, 8
	octave 4
	note A#, 4
	octave 5
	note F_, 12
	intensity $21
	note F_, 8
	intensity $11
	endchannel
	
Music_Snes_Zelda_Ch3_2:
	note A#, 4
	note A#, 12
	note A_, 8
	octave 5
	note C_, 4
	octave 4
	endchannel

Music_Snes_Zelda_Ch4: ; f031e
	togglenoise $3
	notetype $c
	note __, 2
	loopchannel 0, Music_Snes_Zelda_Ch4
	endchannel
; f0386
