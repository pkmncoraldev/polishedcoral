Music_Snes_Metroid:
	musicheader 4, 1, Music_Snes_Metroid_Ch1
	musicheader 1, 2, Music_Snes_Metroid_Ch2
	musicheader 1, 3, Music_Snes_Metroid_Ch3
	musicheader 1, 4, Music_Snes_Metroid_Ch4

Music_Snes_Metroid_Ch1:
	tempo 184
	volume $77
	vibrato $12, $25
	dutycycle $1
	notetype $c, $38
	octave 4
	note __, 16
	note __, 16
	note __, 7
	callchannel Music_Snes_Metroid_Ch1_1
	note __, 16
	callchannel Music_Snes_Metroid_Ch1_1
	note __, 9
	
	dutycycle $2
	octave 2
	callchannel Music_Snes_Metroid_Ch1_2
	callchannel Music_Snes_Metroid_Ch1_2
	intensity $48
	dutycycle $3
	octave 3
	note F#, 16
	note F#, 8
	intensity $68
	note B_, 8
	intensity $78
	octave 4
	note C_, 8
	note D#, 8
	note D#, 8
	note D_, 8
	intensity $68
	note D_, 4
	intensity $67
	note D_, 12
	note __, 16
	note __, 16
	note __, 16
	
	loopchannel 0, Music_Snes_Metroid_Ch1
	
Music_Snes_Metroid_Ch1_1:
	note __, 16
	note F#, 16
	note F_, 16
	endchannel
	
Music_Snes_Metroid_Ch1_2:
	vibrato $0, $00
	intensity $58
	note A#, 16
	vibrato $12, $25
	intensity $57
	note A#, 16
	endchannel

Music_Snes_Metroid_Ch2:
	vibrato $9, $27
	notetype $c, $96
	dutycycle $0
	octave 1
	callchannel Music_Snes_Metroid_Ch2_1
	loopchannel 14, Music_Snes_Metroid_Ch2
	transpose 0, 6
	callchannel Music_Snes_Metroid_Ch2_2
	transpose 0, 5
	callchannel Music_Snes_Metroid_Ch2_2
	transpose 0, 3
	callchannel Music_Snes_Metroid_Ch2_2
	transpose 0, 11
	callchannel Music_Snes_Metroid_Ch2_2
	transpose 1, 5
	callchannel Music_Snes_Metroid_Ch2_2
	transpose 1, 9
	callchannel Music_Snes_Metroid_Ch2_2
	transpose 0, 10
	callchannel Music_Snes_Metroid_Ch2_2
	callchannel Music_Snes_Metroid_Ch2_2
	transpose 0, 0
	intensity $48
	callchannel Music_Snes_Metroid_Ch2_3
	callchannel Music_Snes_Metroid_Ch2_3
	callchannel Music_Snes_Metroid_Ch2_3
	callchannel Music_Snes_Metroid_Ch2_3
	loopchannel 0, Music_Snes_Metroid_Ch2
	
Music_Snes_Metroid_Ch2_1:
	intensity $c6
	note D#, 1
	intensity $96
	note D#, 1
	intensity $c6
	note F#, 1
	intensity $96
	note F#, 1
	intensity $c6
	note F_, 1
	intensity $96
	note F_, 1
	intensity $c6
	note G#, 1
	intensity $96
	note G#, 1
	intensity $c6
	note F#, 1
	intensity $96
	note F#, 1
	intensity $c6
	note B_, 1
	intensity $96
	note B_, 1
	intensity $c6
	note A#, 1
	intensity $96
	note A#, 1
	intensity $c6
	note D_, 1
	intensity $96
	note D_, 1
	endchannel
	
Music_Snes_Metroid_Ch2_2:
	intensity $c6
	note C_, 1
	intensity $96
	note C_, 1
	intensity $c6
	note C_, 1
	intensity $96
	note C_, 1
	intensity $c6
	note C_, 1
	intensity $96
	note C_, 1
	intensity $c6
	note C_, 1
	intensity $96
	note C_, 1
	endchannel
	
Music_Snes_Metroid_Ch2_3:
	note D#, 12
	note D#, 1
	note D#, 1
	note D#, 1
	note D#, 1
	endchannel

Music_Snes_Metroid_Ch3:
	stereopanning $ff
	notetype $c, $33
	dutycycle 1
	vibrato $00, $22
	
	note __, 16
	note __, 15
Music_Snes_Metroid_Ch3_loop:
	octave 3
	intensity $25
	note D#, 1
	octave 2
	intensity $35
	note D#, 15
	octave 5
	intensity $11
	note F#, 12
	intensity $21
	note F#, 4
	intensity $11
	note F_, 16
	intensity $21
	note F_, 8
	intensity $31
	note F_, 4
	note __, 4
	loopchannel 2, Music_Snes_Metroid_Ch3_loop
	note __, 1
	intensity $14
	octave 4
	note D#, 1
	note __, 1
	octave 3
	note A#, 1
	octave 4
	note D#, 1
	note A#, 6
	note G#, 2
	note F_, 2
	note G#, 2
	note F_, 2
	note __, 1
	note C#, 1
	octave 3
	note A#, 8
	note __, 4
	
	octave 4
	note D#, 1
	note __, 1
	octave 3
	note A#, 1
	octave 4
	note D#, 1
	note A#, 6
	note G#, 2
	note F_, 2
	note G#, 2
	octave 5
	note C#, 2
	note __, 1
	octave 4
	note G#, 1
	note A#, 8
	note __, 4
	
	note F#, 1
	note __, 1
	note C#, 1
	note F#, 1
	note A#, 6
	note G#, 2
	note F_, 2
	note __, 2
	note C#, 1
	note __, 1
	octave 3
	note A#, 1
	octave 4
	note C#, 1
	note F#, 6
	note D#, 2
	octave 3
	note B_, 2
	octave 4
	note D#, 2
	note F_, 8
	note D#, 8
	note A#, 16
	callchannel Music_Snes_Metroid_Ch3_1
	callchannel Music_Snes_Metroid_Ch3_1
	callchannel Music_Snes_Metroid_Ch3_1
	callchannel Music_Snes_Metroid_Ch3_1
	note __, 16
	note __, 15
	loopchannel 0, Music_Snes_Metroid_Ch3_loop
	
Music_Snes_Metroid_Ch3_1:
	intensity $25
	octave 3
	note D#, 1
	intensity $35
	note D#, 1
	intensity $25
	octave 2
	note D#, 1
	note D#, 1
	note D#, 1
	note __, 1
	note D#, 1
	note __, 3
	note D#, 1
	note __, 1
	intensity $25
	octave 3
	note D#, 1
	note D#, 1
	note D#, 1
	note D#, 1
	endchannel

Music_Snes_Metroid_Ch4:
	togglenoise $1
	notetype $c
Music_Snes_Metroid_Ch4_loop:
	callchannel Music_Snes_Metroid_Ch4_1
	callchannel Music_Snes_Metroid_Ch4_1
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	note __, 16
	loopchannel 0, Music_Snes_Metroid_Ch4_loop
	
Music_Snes_Metroid_Ch4_1:
	note __, 16
	note __, 16
	note __, 6
	note A#, 1
	note A#, 1
	note __, 14
	note A#, 1
	note A#, 1
	note __, 8
	endchannel	
