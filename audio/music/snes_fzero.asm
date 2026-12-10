Music_Snes_FZero:
	musicheader 4, 1, Music_Snes_FZero_Ch1
	musicheader 1, 2, Music_Snes_FZero_Ch2
	musicheader 1, 3, Music_Snes_FZero_Ch3
	musicheader 1, 4, Music_Snes_FZero_Ch4

Music_Snes_FZero_Ch1:
	tempo 92
	volume $77
	vibrato $9, $27
	notetype $c, $96
Music_Snes_FZero_Ch1_loop:
	dutycycle $0
	intensity $96
	octave 3
	note A#, 2
	note __, 10
	note A#, 2
	note G#, 2
	note __, 16
	note G#, 2
	note __, 10
	note G#, 2
	note A#, 2
	note __, 16
	
	note A#, 2
	note __, 10
	note A#, 2
	note G#, 2
	note __, 16
	note G#, 2
	note __, 10
	note G#, 2
	note F_, 10
	note __, 8
	
	dutycycle $2
	intensity $52
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	note F_, 2
	transpose 1, 10
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	transpose 0, 0
	note D#, 2
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	note F_, 2
	transpose 1, 10
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	callchannel Music_Snes_FZero_Ch1_1
	transpose 0, 0
	intensity $54
	octave 3
	note G#, 4
	octave 4
	note D#, 4
	
	intensity $76
	dutycycle $0
	octave 3
	note A#, 2
	note __, 2
	note A#, 2
	note __, 4
	note A#, 4
	octave 4
	note C_, 8
	note __, 4
	note C_, 2
	note __, 2
	note C_, 2
	octave 3
	note A#, 2
	note __, 2
	note A#, 2
	note __, 4
	note A#, 4
	note G#, 8
	note __, 4
	note G#, 2
	note __, 2
	note G#, 2
	note A#, 4
	note __, 2
	note A#, 2
	note __, 2
	note A#, 2
	note __, 2
	note A#, 2
	octave 4
	note C_, 4
	note __, 2
	note C_, 2
	note __, 2
	note C_, 2
	note __, 2
	note C_, 2
	intensity $78
	note D_, 16
	intensity $76
	note D_, 16
	loopchannel 0, Music_Snes_FZero_Ch1_loop
	
Music_Snes_FZero_Ch1_1:
	octave 3
	note A#, 2
	octave 4
	note F_, 2
	note A#, 2
	endchannel

Music_Snes_FZero_Ch2:
	vibrato $12, $25
	dutycycle $0
	notetype $c, $a7
	octave 3
	note F_, 2
	note __, 10
	note F_, 2
	note D#, 2
	note __, 16
	note D#, 2
	note __, 10
	note D#, 2
	note F_, 2
	note __, 16
	
	note F_, 2
	note __, 10
	note F_, 2
	note D#, 2
	note __, 16
	note D#, 2
	note __, 10
	note D#, 2
	note C_, 10
	note __, 8
	
	octave 4
	note F_, 6
	note D#, 4
	note C#, 2
	note C_, 2
	note C#, 10
	note C_, 2
	octave 3
	note A#, 2
	note G#, 2
	octave 4
	note C_, 12
	note C#, 2
	note C_, 2
	octave 3
	note G#, 16
	note __, 2
	octave 4
	note F_, 4
	octave 3
	note A#, 2
	octave 4
	note F_, 4
	note G#, 2
	note G_, 2
	note D#, 2
	note F_, 10
	note C#, 2
	note D#, 2
	note F_, 2
	note D#, 16
	note __, 16
	
	notetype $2, $a7
	note A#, 8
	note F_, 8
	note C#, 8
	note A#, 8
	note F_, 8
	note C#, 8
	notetype $c, $a7
	note A#, 2
	octave 5
	note C_, 2
	note C#, 2
	note C_, 10
	octave 4
	note G#, 8
	notetype $2, $a7
	note A#, 8
	note F_, 8
	note C#, 8
	note A#, 8
	note F_, 8
	note C#, 8
	notetype $c, $a7
	note A#, 2
	octave 5
	note C_, 2
	note F_, 2
	note D#, 10
	note C_, 2
	note C#, 2
	note C_, 2
	octave 4
	note G#, 2
	note F#, 4
	note G#, 2
	note A#, 4
	octave 5
	note C_, 2
	note C#, 2
	note F_, 2
	note D#, 4
	note C#, 2
	note C_, 4
	note C#, 2
	note C_, 2
	octave 4
	note G#, 2
	notetype $c, $a8
	note A#, 16
	notetype $c, $87
	note A#, 16
	
	loopchannel 0, Music_Snes_FZero_Ch2

Music_Snes_FZero_Ch3:
	stereopanning $ff
	notetype $c, $28
	dutycycle 1
	vibrato $00, $22
	octave 2
	note A#, 2
	note __, 10
	note A#, 2
	note G#, 2
	note __, 16
	note G#, 2
	note __, 10
	note G#, 2
	note A#, 2
	note __, 16
	
	note A#, 2
	note __, 10
	note A#, 2
	note G#, 2
	note __, 16
	note G#, 2
	note __, 10
	note G#, 2
	note F_, 10
	note __, 8
	
	callchannel Music_Snes_FZero_Ch3_1
	callchannel Music_Snes_FZero_Ch3_1
	transpose 1, 10
	callchannel Music_Snes_FZero_Ch3_1
	transpose 0, 0
	note G#, 2
	octave 3
	note C#, 2
	note C_, 2
	octave 2
	note G#, 2
	octave 3
	note C#, 2
	note C_, 2
	octave 2
	note G#, 2
	note A_, 2
	callchannel Music_Snes_FZero_Ch3_1
	callchannel Music_Snes_FZero_Ch3_1
	transpose 1, 10
	callchannel Music_Snes_FZero_Ch3_1
	transpose 0, 0
	note __, 2
	note G#, 2
	note A#, 2
	octave 3
	note C_, 2
	notetype $2, $28
	note C#, 16
	note C_, 16
	octave 2
	note G#, 16
	
	notetype $c, $28
	note F#, 2
	note __, 2
	note F#, 2
	note __, 4
	note F#, 4
	note G#, 16
	note __, 2
	note F#, 2
	note __, 2
	note F#, 2
	note __, 4
	note F#, 4
	note F_, 16
	note __, 2
	
	transpose 1, 8
	callchannel Music_Snes_FZero_Ch3_1
	transpose 1, 10
	callchannel Music_Snes_FZero_Ch3_1
	transpose 0, 0
	callchannel Music_Snes_FZero_Ch3_1
	callchannel Music_Snes_FZero_Ch3_1
	loopchannel 0, Music_Snes_FZero_Ch3

Music_Snes_FZero_Ch3_1:
	note A#, 2
	note A#, 2
	note A#, 2
	note A#, 2
	note A#, 2
	note A#, 2
	note A#, 2
	note A#, 2
	endchannel

Music_Snes_FZero_Ch4:
	togglenoise $5
	notetype $c
Music_Snes_FZero_Ch4_loop:
	callchannel Music_Snes_FZero_Ch4_1
	callchannel Music_Snes_FZero_Ch4_1
	callchannel Music_Snes_FZero_Ch4_1
	note B_, 4
	note C_, 4
	note B_, 2
	note B_, 2
	note C_, 2
	note B_, 4
	note B_, 2
	note B_, 2
	note B_, 2
	note B_, 2
	note B_, 2
	note C_, 2
	note C_, 2
	callchannel Music_Snes_FZero_Ch4_1
	callchannel Music_Snes_FZero_Ch4_1
	callchannel Music_Snes_FZero_Ch4_1
	callchannel Music_Snes_FZero_Ch4_1
	callchannel Music_Snes_FZero_Ch4_2
	callchannel Music_Snes_FZero_Ch4_2
	callchannel Music_Snes_FZero_Ch4_1
	note B_, 4
	note C_, 4
	note B_, 2
	note B_, 2
	note C_, 2
	note B_, 4
	note B_, 2
	note C_, 4
	note B_, 2
	note C_, 4
	note C_, 2
	loopchannel 0, Music_Snes_FZero_Ch4_loop
	
Music_Snes_FZero_Ch4_1:
	note B_, 4
	note C_, 4
	note B_, 2
	note B_, 2
	note C_, 2
	note B_, 4
	note B_, 2
	note C_, 4
	note B_, 4
	note C_, 4
	endchannel
	
Music_Snes_FZero_Ch4_2:
	note B_, 4
	note C_, 6
	note C_, 4
	note C_, 4
	note B_, 2
	note B_, 4
	note B_, 2
	note B_, 4
	note C_, 2
	endchannel
