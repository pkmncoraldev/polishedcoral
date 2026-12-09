Music_Snes_Earthbound:
	musicheader 4, 1, Music_Snes_Earthbound_Ch1
	musicheader 1, 2, Music_Snes_Earthbound_Ch2
	musicheader 1, 3, Music_Snes_Earthbound_Ch3
	musicheader 1, 4, Music_Snes_Earthbound_Ch4

Music_Snes_Earthbound_Ch1:
	tempo 144
	volume $77
	vibrato $9, $27
	dutycycle $3
	notetype $c, $86
	octave 3
	note __, 10
Music_Snes_Earthbound_Ch1_loop:
	callchannel Music_Snes_Earthbound_Ch1_1
	callchannel Music_Snes_Earthbound_Ch1_1
	transpose 0, 2
	callchannel Music_Snes_Earthbound_Ch1_1
	callchannel Music_Snes_Earthbound_Ch1_1
	transpose 1, 11
	callchannel Music_Snes_Earthbound_Ch1_1
	callchannel Music_Snes_Earthbound_Ch1_1
	callchannel Music_Snes_Earthbound_Ch1_1
	transpose 0, 0
	note D_, 1
	note __, 1
	note D_, 1
	note __, 1
	note D_, 1
	note __, 11
	
	loopchannel 0, Music_Snes_Earthbound_Ch1_loop
	
Music_Snes_Earthbound_Ch1_1:
	note __, 2
	note D#, 3
	note __, 1
	note D#, 1
	note __, 3
	note D#, 1
	note __, 3
	note D#, 1
	note __, 1
	endchannel

Music_Snes_Earthbound_Ch2:
	vibrato $12, $25
	dutycycle $1
	notetype $c, $95
	octave 1
	note __, 10
Music_Snes_Earthbound_Ch2loop:
	callchannel Music_Snes_Earthbound_Ch2_low
	note C_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G_, 3
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note D#, 2
	note G_, 1
	note __, 1
	note G_, 1
	note __, 1
	octave 1
	note G_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G_, 1
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note C_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G_, 3
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note D#, 2
	note G_, 1
	note __, 1
	note G_, 1
	note __, 1
	octave 1
	note G_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G_, 1
	note __, 1
	
	callchannel Music_Snes_Earthbound_Ch2_low
	note F_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G#, 3
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note G#, 1
	note __, 3
	note G#, 1
	note __, 1
	note C_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G#, 1
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note F_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G#, 3
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note G#, 1
	note __, 3
	note G#, 1
	note __, 1
	note C_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G#, 1
	note __, 1
	
	callchannel Music_Snes_Earthbound_Ch2_low
	octave 1
	note A#, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note F_, 3
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note D_, 1
	note __, 3
	note D_, 1
	note __, 1
	note F_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note F_, 1
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	octave 1
	note A#, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note F_, 3
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note D_, 1
	note __, 3
	note D_, 1
	note __, 1
	note F_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note F_, 1
	note __, 1
	
	callchannel Music_Snes_Earthbound_Ch2_low
	note G_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G_, 3
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note B_, 1
	note __, 3
	note B_, 1
	note __, 1
	note D_, 2
	callchannel Music_Snes_Earthbound_Ch2_hi
	note G_, 1
	note __, 1
	callchannel Music_Snes_Earthbound_Ch2_low
	note G_, 1
	note __, 1
	note G_, 1
	note __, 1
	note G_, 1
	note __, 11
	
	loopchannel 0, Music_Snes_Earthbound_Ch2loop
	
Music_Snes_Earthbound_Ch2_hi:
	vibrato $12, $25
	dutycycle $3
	intensity $87
	octave 3
	endchannel
	
Music_Snes_Earthbound_Ch2_low:
	vibrato $12, $25
	dutycycle $1
	intensity $87
	octave 2
	endchannel

Music_Snes_Earthbound_Ch3:
	stereopanning $ff
	notetype $c, $13
	dutycycle 1
	vibrato $00, $22
	octave 4
	note G_, 2
	octave 5
	note D#, 2
	note D_, 2
	note C_, 2
	note G#, 2
	note G_, 16
	intensity $23
	note G_, 6
	intensity $13
	octave 4
	note G_, 2
	octave 5
	note C_, 2
	note D_, 2
	note D#, 2
	note F_, 2
	note G_, 6
	note G#, 1
	note G_, 1
	note F_, 14
	intensity $23
	note F_, 2
	intensity $13
	note F_, 3
	note F_, 3
	note G_, 2
	note F_, 6
	note D#, 1
	note F_, 1
	note D#, 6
	note D_, 1
	note D#, 1
	note D_, 2
	intensity $23
	note D_, 2
	intensity $13
	note C_, 2
	octave 4
	note A#, 2
	note G#, 2
	intensity $23
	note G#, 1
	intensity $13
	note G#, 3
	note A#, 2
	note G#, 8
	note G_, 8
	note F_, 1
	note __, 1
	note F_, 1
	note __, 1
	note F_, 1
	note __, 1
	loopchannel 0, Music_Snes_Earthbound_Ch3

Music_Snes_Earthbound_Ch4:
	togglenoise $4
	notetype $c
	note __, 10
Music_Snes_Earthbound_Ch4_loop:
	callchannel Music_Snes_Earthbound_Ch4_1
	callchannel Music_Snes_Earthbound_Ch4_1
	callchannel Music_Snes_Earthbound_Ch4_1
	callchannel Music_Snes_Earthbound_Ch4_1
	callchannel Music_Snes_Earthbound_Ch4_1
	callchannel Music_Snes_Earthbound_Ch4_1
	callchannel Music_Snes_Earthbound_Ch4_1
	note F_, 1
	note __, 1
	note F_, 1
	note __, 1
	note F_, 1
	note __, 11
	loopchannel 0, Music_Snes_Earthbound_Ch4_loop
	endchannel

Music_Snes_Earthbound_Ch4_1:
	note __, 2
	note F_, 2
	note __, 2
	note F_, 2
	note __, 2
	note G#, 2
	note F#, 2
	note F#, 2
	endchannel