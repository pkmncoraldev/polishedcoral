Marts: ; 160a9
	dw SunsetMart
	dw GlintMart
	dw StarglowMart
	dw Route5GateMart
	dw LakeOnwaMart
	dw SunbeamMart
	dw EventideMart
	dw FlickerMart
	dw TwinkleMart
	dw LusterMart
	dw LusterMallElectronics
	dw LusterMallElectronics2
	dw LusterMallElectronics3
	dw LusterMallElectronics4
	dw LusterMallElectronicsTM
	dw LusterMallCoffee
	dw LusterMallCoffee2
	dw LusterMallAntique
	dw LusterMallHerb
	dw LusterMallStone
	dw LusterMallStone2
	dw LusterMallClothes
	dw LusterMallBall1
	dw LusterMallBall2
	dw LusterMallBall3
	dw LusterMallBall4
	dw ShimmerFishMarket
	dw ShimmerBerryMarket
	dw ShimmerMart
	dw BrilloMart
	dw BrilloMart
	dw CoinsMart1
	dw CoinsMart2
	dw CoinsMart3
	dw RadiantMart
	dw DuskMart
	dw KomoreMart
	dw ObscuraMart
	dw LusterMallElectronicsDeco
	dw LusterMallFurniture
	dw MooMoos1
	dw MooMoos2
	dw ShimmerCafe
	dw PollenMart
	dw OttoMart
	dw HealerMart
	dw LuminaBar
	dw LusterMallPosters
	dw LusterMallDoll
	dw BeaconMart
MartsEnd:


SunsetMart: ; 160ed
	db 5 ; # items
	db BERRY_JUICE
	db FRESH_WATER 
	db ORAN_BERRY
	db PECHA_BERRY
	db CHERI_BERRY
	db -1

GlintMart: ; 160f3
	db 5 ; # items
	db POKE_BALL
	db POTION
	db ANTIDOTE
	db PARALYZEHEAL
	db AWAKENING
	db -1

StarglowMart: ; 160fa
	db 7 ; # items
	db POKE_BALL
	db POTION
	db ESCAPE_ROPE
	db REPEL
	db ANTIDOTE
	db PARALYZEHEAL
	db AWAKENING
	db -1
	
Route5GateMart: ; 160fa
	db 5
	dbw BERRY_JUICE,   800
	dbw FRESH_WATER,   700
	dbw SODA_POP,      800
	dbw LEMONADE,      900
	dbw RAGECANDYBAR,  800
	db -1

LakeOnwaMart:
	db 9 ; # items
	db POKE_BALL
	db POTION
	db SUPER_POTION
	db ESCAPE_ROPE
	db REPEL
	db ANTIDOTE
	db PARALYZEHEAL
	db AWAKENING
	db BURN_HEAL
	db -1

SunbeamMart: ; 16106
	db 10 ; # items
	db POKE_BALL
	db GREAT_BALL
	db POTION
	db SUPER_POTION
	db ESCAPE_ROPE
	db REPEL
	db ANTIDOTE
	db PARALYZEHEAL
	db AWAKENING
	db BURN_HEAL
	db -1

EventideMart: ; 16118
	db 12 ; # items
	db POKE_BALL
	db GREAT_BALL
	db POTION
	db SUPER_POTION
	db ESCAPE_ROPE
	db REPEL
	db SUPER_REPEL
	db ANTIDOTE
	db PARALYZEHEAL
	db AWAKENING
	db BURN_HEAL
	db ICE_HEAL
	db -1
	
FlickerMart:
	db 12 ; # items
	db POKE_BALL
	db GREAT_BALL
	db POTION
	db SUPER_POTION
	db ESCAPE_ROPE
	db REPEL
	db SUPER_REPEL
	db ANTIDOTE
	db PARALYZEHEAL
	db AWAKENING
	db BURN_HEAL
	db ICE_HEAL
	db -1
	
TwinkleMart:
	db 14 ; # items
	db POKE_BALL
	db GREAT_BALL
	db SUPER_POTION
	db ESCAPE_ROPE
	db SUPER_REPEL
	db PARALYZEHEAL
	db AWAKENING
	db BURN_HEAL
	db ICE_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SPCL_ATK
	db X_SPCL_DEF
	db -1
	
LusterMart:
	db 14 ; # items
	db POKE_BALL
	db GREAT_BALL
	db ULTRA_BALL
	db SUPER_POTION
	db ESCAPE_ROPE
	db REPEL
	db SUPER_REPEL
	db ANTIDOTE
	db FULL_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SPCL_ATK
	db X_SPCL_DEF
	db -1
	
LusterMallElectronics:
	db 6 ; # items
	db UP_GRADE
	db LINK_CABLE
	db WIDE_LENS
	db ZOOM_LENS
	db SCOPE_LENS
	db LIGHT_BALL
	db -1
	
LusterMallElectronics2:
	db 7 ; # items
	db UP_GRADE
	db LINK_CABLE
	db WIDE_LENS
	db ZOOM_LENS
	db SCOPE_LENS
	db LIGHT_BALL
	db ELECTIRIZER
	db -1
	
LusterMallElectronics3:
	db 7 ; # items
	db UP_GRADE
	db LINK_CABLE
	db WIDE_LENS
	db ZOOM_LENS
	db SCOPE_LENS
	db LIGHT_BALL
	db MAGMARIZER
	db -1
	
LusterMallElectronics4:
	db 8 ; # items
	db UP_GRADE
	db LINK_CABLE
	db WIDE_LENS
	db ZOOM_LENS
	db SCOPE_LENS
	db LIGHT_BALL
	db ELECTIRIZER
	db MAGMARIZER
	db -1
	
LusterMallElectronicsTM:
	db 12 ; # items
	dbw TM_SAFEGUARD, 		6000
	dbw TM_SUBSTITUTE, 		6000
	dbw TM_PROTECT, 		6000
	dbw TM_LIGHT_SCREEN, 	8000
	dbw TM_REFLECT,		 	8000
	dbw TM_REST,		 	8000
	dbw TM_TOXIC,		 	8000
	dbw TM_THUNDERPUNCH, 	12000
	dbw TM_FIRE_PUNCH, 		12000
	dbw TM_ICE_PUNCH,	 	12000
	dbw TM_HYPER_BEAM, 		21000
	dbw TM_GIGA_IMPACT,		21000
	db -1
	
LusterMallElectronicsDeco:
	db 7 ; # items
	dbw SMW_BUY, 			8000
	dbw F_ZERO_BUY, 		8000
	dbw ZELDA_BUY, 			8000
	dbw POCKY_ROCKY_BUY, 	8000
	dbw EARTHBOUND_BUY, 	8000
	dbw METROID_BUY, 		8000
	dbw KIRBY_BUY, 			8000
	db -1
	
LusterMallFurniture:
	db 12 ; # items
	dbw PINK_BED_BUY, 			5000
	dbw BLUE_BED_BUY, 			5000
	dbw YELLOW_BED_BUY, 		5000
	dbw GREEN_BED_BUY, 			5000
	dbw RED_CARPET_BUY, 		4000
	dbw BLUE_CARPET_BUY, 		4000
	dbw YELLOW_CARPET_BUY, 		4000
	dbw GREEN_CARPET_BUY, 		4000
	dbw MAGNAPLANT_BUY, 		3000
	dbw TROPICPLANT_BUY, 		3000
	dbw JUMBOPLANT_BUY, 		3000
	dbw SPIKEYPLANT_BUY, 		3000
	db -1
	
LusterMallCoffee:
	db 6 ; # items
	db FRESH_WATER
	db BERRY_JUICE
	db SODA_POP
	db RAGECANDYBAR
	db BIG_MALASADA
	db SWEET_HONEY
	db -1
	
LusterMallCoffee2:
	db 7 ; # items
	db BLOSSOM_TEA
	db FRESH_WATER
	db BERRY_JUICE
	db SODA_POP
	db RAGECANDYBAR
	db BIG_MALASADA
	db SWEET_HONEY
	db -1
	
LusterMallAntique:
	db 8 ; # items
	db KINGS_ROCK
	db DRAGON_SCALE
	db METAL_COAT
	db RAZOR_CLAW
	db RAZOR_FANG
	db PAINTBRUSH
	db FOCUS_BAND
	db FOCUS_SASH
	db -1
	
LusterMallHerb:
	db 7 ; # items
	db ENERGYPOWDER
	db ENERGY_ROOT
	db HEAL_POWDER
	db REVIVAL_HERB
	db MENTAL_HERB
	db POWER_HERB
	db WHITE_HERB
	db -1
	
LusterMallStone:
	db 9 ; # items
	db LEAF_STONE
	db FIRE_STONE
	db WATER_STONE
	db THUNDERSTONE
	db MOON_STONE
	db SUN_STONE
	db DUSK_STONE
	db DAWN_STONE
	db EVERSTONE
	db -1
	
LusterMallStone2:
	db 10 ; # items
	db LEAF_STONE
	db FIRE_STONE
	db WATER_STONE
	db THUNDERSTONE
	db MOON_STONE
	db SUN_STONE
	db DUSK_STONE
	db DAWN_STONE
	db SHINY_STONE
	db EVERSTONE
	db -1
	
LusterMallClothes:
	db 7 ; # items
	dbw RED_CLOTHES, 	5000
	dbw BLUE_CLOTHES, 	5000
	dbw GREEN_CLOTHES, 	5000
	dbw BROWN_CLOTHES,	5000
	dbw PURPLE_CLOTHES, 5000
	dbw TEAL_CLOTHES, 	5000
	dbw PINK_CLOTHES, 	5000
	db -1
	
LusterMallBall1:
	db 10
	dbw POKE_BALL,     400
	dbw GREAT_BALL,    800
	dbw ULTRA_BALL,   1000
	dbw LEVEL_BALL,    800
	dbw LURE_BALL,     800
	dbw MOON_BALL,     800
	dbw FRIEND_BALL,   800
	dbw FAST_BALL,     800
	dbw HEAVY_BALL,    800
	dbw LOVE_BALL,     800
	db -1
	
LusterMallBall2:
	db 10
	dbw POKE_BALL,     150
	dbw GREAT_BALL,    400
	dbw ULTRA_BALL,    500
	dbw LEVEL_BALL,    400
	dbw LURE_BALL,     400
	dbw MOON_BALL,     400
	dbw FRIEND_BALL,   400
	dbw FAST_BALL,     400
	dbw HEAVY_BALL,    400
	dbw LOVE_BALL,     400
	db -1
	
LusterMallBall3:
	db 9
	dbw HEAL_BALL,     500
	dbw REPEAT_BALL,  1000
	dbw TIMER_BALL,   1000
	dbw NEST_BALL,	  1000
	dbw NET_BALL,	  1000
	dbw DIVE_BALL,	  1000
	dbw LUXURY_BALL,  1000
	dbw QUICK_BALL,	  1000
	dbw DUSK_BALL,    1000
	db -1
	
LusterMallBall4:
	db 9
	dbw HEAL_BALL,     250
	dbw REPEAT_BALL,   750
	dbw TIMER_BALL,    750
	dbw NEST_BALL,	   750
	dbw NET_BALL,	   750
	dbw DIVE_BALL,	   750
	dbw LUXURY_BALL,   750
	dbw QUICK_BALL,	   750
	dbw DUSK_BALL,     750
	db -1
	
ShimmerFishMarket:
	db 5 ; # items
	dbw BUYMON_MAGIKARP, 	500
	dbw BUYMON_CHINCHOU, 	3000
	dbw BUYMON_HORSEA, 	5000
	dbw BUYMON_CARVANHA, 	5000
	dbw BUYMON_STARYU, 	3000
	db -1
	
ShimmerBerryMarket:
	db 8 ; # items
	dbw ORAN_BERRY, 200
	dbw SITRUS_BERRY, 600
	dbw CHERI_BERRY, 600
	dbw CHESTO_BERRY, 500
	dbw PECHA_BERRY, 500
	dbw RAWST_BERRY, 500
	dbw ASPEAR_BERRY, 500
	dbw PERSIM_BERRY, 700
	db -1
	
ShimmerMart:
	db 10 ; # items
	db POKE_BALL
	db GREAT_BALL
	db ULTRA_BALL
	db SUPER_POTION
	db HYPER_POTION
	db REVIVE
	db ESCAPE_ROPE
	db SUPER_REPEL
	db MAX_REPEL
	db FULL_HEAL
	db -1
	
BrilloMart:
	db 14 ; # items
	db GREAT_BALL
	db ULTRA_BALL
	db SUPER_POTION
	db HYPER_POTION
	db REVIVE
	db ESCAPE_ROPE
	db SUPER_REPEL
	db MAX_REPEL
	db FULL_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SPCL_ATK
	db X_SPCL_DEF
	db -1
	
CoinsMart1:
	db 15 ; # items
	dbw PLUME_FOSSIL,  1500
	dbw ABILITY_CAP,  1500
	dbw THICK_CLUB,  100
	dbw LUCKY_PUNCH,  250
	dbw TOXIC_ORB, 250
	dbw FLAME_ORB, 250
	dbw CHOICE_BAND, 500
	dbw CHOICE_SCARF, 500
	dbw CHOICE_SPECS, 500
	dbw HP_UP,  50
	dbw PROTEIN,  50
	dbw IRON,  50
	dbw CARBOS,  50
	dbw CALCIUM,  50
	dbw ZINC,  50
	db -1
	
CoinsMart2:
	db 15 ; # items
	dbw COVER_FOSSIL,  1500
	dbw ABILITY_CAP,  1500
	dbw THICK_CLUB,  100
	dbw LUCKY_PUNCH,  250
	dbw TOXIC_ORB, 250
	dbw FLAME_ORB, 250
	dbw CHOICE_BAND, 500
	dbw CHOICE_SCARF, 500
	dbw CHOICE_SPECS, 500
	dbw HP_UP,  50
	dbw PROTEIN,  50
	dbw IRON,  50
	dbw CARBOS,  50
	dbw CALCIUM,  50
	dbw ZINC,  50
	db -1
	
CoinsMart3:
	db 14 ; # items
	dbw ABILITY_CAP,  1500
	dbw THICK_CLUB,  250
	dbw LUCKY_PUNCH,  250
	dbw TOXIC_ORB, 250
	dbw FLAME_ORB, 250
	dbw CHOICE_BAND, 500
	dbw CHOICE_SCARF, 500
	dbw CHOICE_SPECS, 500
	dbw HP_UP,  50
	dbw PROTEIN,  50
	dbw IRON,  50
	dbw CARBOS,  50
	dbw CALCIUM,  50
	dbw ZINC,  50
	db -1
	
RadiantMart:
	db 14 ; # items
	db POKE_BALL
	db GREAT_BALL
	db ULTRA_BALL
	db SUPER_POTION
	db HYPER_POTION
	db REVIVE
	db SUPER_REPEL
	db MAX_REPEL
	db FULL_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SPCL_ATK
	db X_SPCL_DEF
	db -1
	
DuskMart:
	db 14 ; # items
	db POKE_BALL
	db GREAT_BALL
	db ULTRA_BALL
	db SUPER_POTION
	db HYPER_POTION
	db REVIVE
	db SUPER_REPEL
	db MAX_REPEL
	db FULL_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SPCL_ATK
	db X_SPCL_DEF
	db -1
	
KomoreMart:
	db 14 ; # items
	db POKE_BALL
	db GREAT_BALL
	db ULTRA_BALL
	db HYPER_POTION
	db REVIVE
	db ESCAPE_ROPE
	db SUPER_REPEL
	db MAX_REPEL
	db FULL_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SPCL_ATK
	db X_SPCL_DEF
	db -1
	
ObscuraMart:
	db 14 ; # items
	db POKE_BALL
	db GREAT_BALL
	db ULTRA_BALL
	db HYPER_POTION
	db MAX_POTION
	db REVIVE
	db ESCAPE_ROPE
	db MAX_REPEL
	db FULL_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SPCL_ATK
	db X_SPCL_DEF
	db -1
	
BeaconMart:
	db 14 ; # items
	db POKE_BALL
	db ULTRA_BALL
	db HYPER_POTION
	db MAX_POTION
	db FULL_RESTORE
	db REVIVE
	db SUPER_REPEL
	db MAX_REPEL
	db FULL_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SPCL_ATK
	db X_SPCL_DEF
	db -1
	
MooMoos1:
	db 4 ; # items
	db MOOMOO_MILK
	db FRESH_WATER
	db BERRY_JUICE
	db SODA_POP
	db -1
	
MooMoos2:
	db 5 ; # items
	db MOOMOO_BREW
	db MOOMOO_MILK
	db FRESH_WATER
	db BERRY_JUICE
	db SODA_POP
	db -1
	
ShimmerCafe:
	db 4 ; # items
	db BERRY_JUICE
	db FRESH_WATER 
	db SODA_POP
	db RAGECANDYBAR
	db -1
	
PollenMart:
	db 7 ; # items
	dbw NUGGET,				 500
	dbw SUNSHINE_TEA,		 100
	dbw CHLOROPHIAL,		  75
	dbw BLOSSOM_TEA,		  50
	dbw SWEET_HONEY,		  40
	dbw BERRY_JUICE,		  30
	dbw BOTTLE_CAP,			  25
	db -1
	
OttoMart:
	db 4 ; # items
	db ENERGYPOWDER
	db ENERGY_ROOT
	db HEAL_POWDER
	db REVIVAL_HERB
	db -1
	
HealerMart:
	db 7 ; # items
	db ENERGYPOWDER
	db ENERGY_ROOT
	db HEAL_POWDER
	db REVIVAL_HERB
	db MENTAL_HERB
	db POWER_HERB
	db WHITE_HERB
	db -1
	
LuminaBar:
	db 7 ; # items
	db SERPSPARILLA
	db MOOMOO_MILK
	db FRESH_WATER
	db BERRY_JUICE
	db SODA_POP
	db BLOSSOM_TEA
	db SWEET_HONEY
	db -1
	
LusterMallPosters:
	db 6 ; # items
	dbw POKEBALL_POSTER_BUY, 	4000
	dbw PIKACHU_POSTER_BUY, 	6000
	dbw CLEFAIRY_POSTER_BUY, 	6000
	dbw JIGGLYPUFF_POSTER_BUY, 	6000
	dbw EEVEE_POSTER_BUY, 		6000
	dbw MARILL_POSTER_BUY, 		6000
	db -1
	
LusterMallDoll:
	db 15 ; # items
	dbw DITTO_DOLL_BUY, 		6000
	dbw CORSOLA_DOLL_BUY, 		6000
	dbw PIKACHU_DOLL_BUY, 		3000
	dbw EEVEE_DOLL_BUY, 		3000
	dbw CLEFAIRY_DOLL_BUY, 		3000
	dbw JIGGLYPUFF_DOLL_BUY, 	3000
	dbw MEOWTH_DOLL_BUY, 		3000
	dbw MINCCINO_DOLL_BUY, 		4000
	dbw MARILL_DOLL_BUY, 		4000
	dbw TEDDIURSA_DOLL_BUY, 	4000
	dbw COTTONEE_DOLL_BUY, 		5000
	dbw GROWLITHE_DOLL_BUY, 	5000
	dbw BUIZEL_DOLL_BUY, 		5000
	dbw BIG_SNORLAX_DOLL_BUY, 	10000
	dbw BIG_LAPRAS_DOLL_BUY, 	10000
	db -1
