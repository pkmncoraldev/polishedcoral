Route33_MapScriptHeader:
	db 0 ; scene scripts

	db 0 ; callbacks

	db 17 ; warp events
	warp_event 14, 23, ROUTE_33_UNDERWATER, 13
	warp_event 15, 23, ROUTE_33_UNDERWATER, 14
	warp_event 13, 24, ROUTE_33_UNDERWATER, 15
	warp_event 14, 24, ROUTE_33_UNDERWATER, 16
	warp_event 15, 24, ROUTE_33_UNDERWATER, 17
	warp_event 16, 24, ROUTE_33_UNDERWATER, 18
	warp_event 13, 25, ROUTE_33_UNDERWATER, 19
	warp_event 14, 25, ROUTE_33_UNDERWATER, 20
	warp_event 15, 25, ROUTE_33_UNDERWATER, 21
	warp_event 16, 25, ROUTE_33_UNDERWATER, 22
	warp_event 14, 26, ROUTE_33_UNDERWATER, 23
	warp_event 15, 26, ROUTE_33_UNDERWATER, 24
	warp_event  9,  7, ROUTE_33_HOUSE, 1
	warp_event 30, 16, ROUTE_33_UNDERWATER, 25
	warp_event 31, 16, ROUTE_33_UNDERWATER, 26
	warp_event 30, 17, ROUTE_33_UNDERWATER, 27
	warp_event 31, 17, ROUTE_33_UNDERWATER, 28

	db 0 ; coord events

	db 0 ; bg events

	db 1 ; object events
	tmhmball_event 30, 10, TM_SOLAR_BEAM, EVENT_TM22
