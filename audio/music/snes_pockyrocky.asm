Music_Snes_PockyRocky:
	musicheader 4, 1, Music_Snes_PockyRocky_Ch1
	musicheader 1, 2, Music_Snes_PockyRocky_Ch2
	musicheader 1, 3, Music_Snes_PockyRocky_Ch3
	musicheader 1, 4, Music_Snes_PockyRocky_Ch4

Music_Snes_PockyRocky_Ch1:
	tempo 144
	volume $77
	vibrato $9, $27
	notetype $c, $77
Music_Snes_PockyRocky_Ch1_loop:
	dutycycle $1
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 10
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 0, 0
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 10
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 8
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 10
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 0, 0
	callchannel Music_Snes_PockyRocky_Ch1_1
	note D_, 1
	note __, 1
	octave 3
	note D_, 1
	note __, 1
	octave 2
	note C_, 1
	note __, 1
	octave 3
	note C_, 1
	note __, 1
	transpose 1, 8
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 7
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 5
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 3
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 8
	callchannel Music_Snes_PockyRocky_Ch1_1
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 10
	callchannel Music_Snes_PockyRocky_Ch1_1
	callchannel Music_Snes_PockyRocky_Ch1_1
	
	transpose 0, 0
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 10
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 0, 0
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 10
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 8
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 10
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 0, 0
	callchannel Music_Snes_PockyRocky_Ch1_1
	note D_, 1
	note __, 1
	octave 3
	note D_, 1
	note __, 1
	octave 2
	note C_, 1
	note __, 1
	octave 3
	note C_, 1
	note __, 1
	transpose 1, 8
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 7
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 5
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 3
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 8
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 1, 10
	callchannel Music_Snes_PockyRocky_Ch1_1
	transpose 0, 0
	octave 1
	note F_, 1
	note __, 1
	octave 2
	note F_, 1
	note __, 1
	octave 1
	note A_, 1
	note __, 1
	octave 2
	note A_, 1
	note __, 1
	octave 2
	note C_, 1
	note __, 1
	octave 3
	note C_, 1
	note __, 1
	octave 2
	note E_, 1
	note __, 1
	octave 3
	note E_, 1
	note __, 1
	loopchannel 0, Music_Snes_PockyRocky_Ch1_loop

Music_Snes_PockyRocky_Ch1_1:
	octave 2
	note D_, 1
	note __, 1
	note D_, 1
	note __, 1
	octave 3
	note D_, 1
	note __, 1
	octave 2
	note D_, 1
	note __, 1
	endchannel

Music_Snes_PockyRocky_Ch2:
	vibrato $12, $25
	dutycycle $0
	notetype $c, $68
	octave 3
	callchannel Music_Snes_PockyRocky_Ch2_1
	note D_, 8
	note D_, 8
	note E_, 8
	note E_, 8
	callchannel Music_Snes_PockyRocky_Ch2_1
	note D_, 8
	note E_, 8
	octave 2
	note A_, 4
	octave 3
	note C_, 4
	note F_, 4
	note A_, 4
	loopchannel 0, Music_Snes_PockyRocky_Ch2
	
Music_Snes_PockyRocky_Ch2_1:
	note F_, 8
	note E_, 8
	note F_, 8
	note C_, 8
	note D_, 8
	note E_, 8
	note F_, 8
	note F_, 4
	note E_, 4
	note D_, 8
	note E_, 8
	note F_, 8
	note C_, 8
	endchannel

Music_Snes_PockyRocky_Ch3:
	stereopanning $ff
	notetype $c, $11
	dutycycle 1
	vibrato $00, $00
	callchannel Music_Snes_PockyRocky_Ch3_1
	note G_, 4
	octave 6
	note C_, 4
	octave 5
	note A_, 8
	note G_, 2
	note __, 2
	note C_, 4
	callchannel Music_Snes_PockyRocky_Ch3_1
	note G_, 2
	note A_, 1
	note G_, 1
	note F_, 2
	note G_, 2
	note F_, 16
	loopchannel 0, Music_Snes_PockyRocky_Ch3
	
Music_Snes_PockyRocky_Ch3_1:
	octave 5
	note D_, 4
	note F_, 4
	note G_, 4
	octave 6
	note C_, 4
	octave 5
	note A_, 4
	note G_, 2
	note A_, 1
	note G_, 1
	note F_, 4
	note C_, 4
	note D_, 4
	note F_, 4
	note G_, 2
	note A_, 1
	note G_, 1
	note F_, 2
	octave 6
	note C_, 2
	octave 5
	note A_, 12
	octave 6
	note C_, 4
	
	note D_, 4
	note F_, 4
	note E_, 2
	note C_, 2
	octave 5
	note G_, 2
	octave 6
	note C_, 2
	octave 5
	note A_, 4
	note G_, 2
	note A_, 1
	note G_, 1
	note F_, 4
	note C_, 4
	note D_, 4
	note F_, 4
	endchannel

Music_Snes_PockyRocky_Ch4:
	togglenoise $5
	notetype $c
Music_Snes_PockyRocky_Ch4_loop:
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	note B_, 2
	note C_, 2
	note B_, 2
	note C_, 2
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	note B_, 2
	note C_, 2
	note B_, 2
	note C_, 2
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	callchannel Music_Snes_PockyRocky_Ch4_1
	loopchannel 0, Music_Snes_PockyRocky_Ch4_loop
	
Music_Snes_PockyRocky_Ch4_1:
	note B_, 2
	note E_, 2
	note C_, 2
	note E_, 2
	endchannel
