_SpruceText6::
	text "Excellent!"

	para "Now, <WAIT_S>what did you"
	line "say your name was?"
	prompt

_SpruceText7::
	text "That's right!<WAIT_M>"
	line "<RIVAL>."
	prompt
	done

_SpruceText8::
	text "Ah, <WAIT_S><PLAYER>?"
	
	para "I'll try to"
	line "remember that."
	prompt
	done

_SpruceText9::
	text "This boy here, <WAIT_S>you"
	line "know him from"
	cont "school."
	
	para "What did you say"
	line "his name was?"
	prompt
	done
	
_SpruceTextA::
	text "I hope you're"
	line "ready, <PLAYER>."

	para "You have many"
	line "challenges ahead,"
	
	para "but I know if you"
	line "put your trust"
	cont "in your #MON,"
	
	para "nothing is"
	line "insurmountable!"
	
	para "I look forward to"
	line "properly meeting"
	cont "you."
	
	para "Now go out and"
	line "begin your #MON"
	cont "adventure!"
	done
	
_SpruceTextB::
	text "So tell me,"
	
	para "are you a boy"
	line "or a girl?"
	prompt
	done
	
_SpruceTextC::
	text "And what is your"
	line "favorite color?"
	prompt
	done
	
_SpruceTextD::
	text "So this is you?"
	done

_SpruceTextE::
	text "This world"
	done
	
_SpruceTextF::
	text "Got it!"
	prompt
	done
	
UnknownText_0x1c40e6::
	text "The clock's time"
	line "may be wrong."

	para "Please reset the"
	line "time."
	prompt

UnknownText_0x1c411c::
	text "Set with the"
	line "Control Pad."

	para "Confirm: A Button"
	line "Cancel:  B Button"
	done

UnknownText_0x1c415b::
	text "Is this OK?"
	done

UnknownText_0x1c4168::
	text "The clock has been"
	line "reset."
	done

UnknownText_0x1c4183::
	text "Too much time has"
	line "elapsed. Please"
	cont "try again."
	prompt

UnknownText_0x1c41b1::
	text "If you trade that"
	line "#MON, you won't"
	cont "be able to battle."
	prompt

UnknownText_0x1c41e6::
	text "Your friend's"
	line "@"
	text_from_ram wStringBuffer1
	text " appears"
	cont "to be abnormal!"
	prompt

UnknownText_0x1c4212::
	text "Trade @"
	text_from_ram wd004
	text ""
	line "for @"
	text_from_ram wStringBuffer1
	text "?"
	done

UnknownText_0x1c454b::
	text "Would you like to"
	line "save the game?"
	done

UnknownText_0x1c456d::
	text "Saving… Don't turn"
	line "off the power!"
	done

UnknownText_0x1c4590::
	text "<PLAYER> saved"
	line "the game."
	done

UnknownText_0x1c45d9::
	text "Warning! There is"
	line "a save file from"
	cont "another game."

	para "Is it OK to over-"
	line "write the other"
	cont "save file?"
	done

UnknownText_0x1c460d::
	text "The save file is"
	line "corrupted!"
	prompt
	
UnknownText_ClownSaveText::
	text "Clowns can't do"
	line "that!"
	prompt

UnknownText_0x1c462a::
	text "When you change a"
	line "#MON BOX, data"
	cont "will be saved. OK?"
	done

UnknownText_0x1c465f::
	text "Each time you move"
	line "a #MON, data"
	cont "will be saved. OK?"
	done

UnknownText_0x1c46b7::
	text "No windows avail-"
	line "able for popping."
	done

_ObjectEventText::
	text "Object event"
	done

UnknownText_0x1c4719::
	text "<PLAYER> received"
	line "@"
	text_from_ram wStringBuffer4
	text "."
	done

UnknownText_0x1c472c::
	text "<PLAYER> put the"
	line "@"
	text_from_ram wStringBuffer1
	text " in"
	cont "the @"
	text_from_ram wStringBuffer3
	text "."
	prompt
	
UnknownText_tmhmtext::
	text "<PLAYER> put @"
	text_from_ram wStringBuffer1
	text " "
	line "in the @"
	text_from_ram wStringBuffer3
	text "."
	prompt

UnknownText_0x1c474b::
	text "The @"
	text_from_ram wStringBuffer3
	text ""
	line "is full…"
	prompt

UnknownText_0x1c4b92::
	text "Congratulations!<WAIT_S>"
	line "Your @"
	text_from_ram wStringBuffer2
	db "@@"

UnknownText_0x1c4baf::
	text ""
	para "evolved into"
	line "@"
	text_from_ram wStringBuffer1
	text "!"
	done
	
UnknownText_0x1c4baf2::
	text ""
	para "changed to its"
	line "ancient form!"
	done

UnknownText_0x1c4bc5::
	text "Huh? <WAIT_S>@"
	text_from_ram wStringBuffer2
	text ""
	line "stopped evolving!"
	prompt

UnknownText_0x1c4be3::
	text "What? <WAIT_S>@"
	text_from_ram wStringBuffer2
	text ""
	line "is evolving!"
	done
	
UnknownText_0x1c4be32::
	text "The transformation"
	line "is about to begin!"
	done

UnknownText_0x1c4bfd::
	text "How many?"
	done

UnknownText_0x1c4c08::
	deciram wItemQuantityChangeBuffer, 1, 2
	text " @"
	text_from_ram wStringBuffer2
	text "(s)"
	line "will be ¥@"
	deciram hMoneyTemp, 3, 7
	text "."
	done
	
UnknownText_Pollen_CostsThisMuch::
	text "That's @"
	deciram hMoneyTemp, 3, 7
	text " PUFFs."
	done
	
UnknownText_Pollen_InsufficientFunds::
	text "Oops!<WAIT_S>"
	line "Not enough PUFFs!"
	done
	
BallMartEmployeeDiscountText::
	deciram wItemQuantityChangeBuffer, 1, 2
	text " @"
	text_from_ram wStringBuffer2
	text "(s)"
	line "with your employee"
	cont "discount will be"
	cont "¥@"
	deciram hMoneyTemp, 3, 7
	text "."
	done

UnknownText_0x1c4c28::
	text "Hey sweetie."

	para "Welcome to"
	line "THE WEEPIN' BELL!"

	para "What can I get ya?"
	done

UnknownText_0x1c4ca3::
	text "How many?"
	done
	
UnknownText_0x1c4d2a::
	text "Come back anytime,<WAIT_S>"
	line "sweetie!"
	done

UnknownText_FishMarket_Intro::
	text "I buy and sell"
	line "FISH #MON."
	
	para "How can I help"
	line "you?"
	done
	
UnknownText_FishMarket_AnythingElse::
	text "Anything else?"
	done
	
UnknownText_FishMarket_Cant_Buy_That_Mon::
	text "I can't buy that"
	line "#MON!"
	done
	
UnknownText_FishMarket_Last_Mon::
	text "I can't buy your"
	line "only #MON!"
	done
	
UnknownText_BerryMarket_Intro::
	text "I sell BERRIES"
	line "here that I grow"
	cont "myself."
	
	para "Would you like"
	line "some?"
	done
	
UnknownText_StoneShop_Intro::
	text "Hello."
	
	para "Anything catch"
	line "your eye?"
	done
	
UnknownText_StoneShop_ComeAgain::
	text "Very well."
	
	para "Have a pleasant"
	line "day."
	done
	
UnknownText_StoneShop_HereYouGo::
	text "Excellent."
	done
	
UnknownText_AntiqueShop_Intro::
	text "Hi there."
	
	para "See anything you'd"
	line "like to take home?"
	done
	
UnknownText_TMMart_HowMayIHelpYou::
	text "Welcome to"
	line "MAGNETON BROS."
	cont "ELECTRONICS."
	
	para "This is the TM"
	line "CORNER."
	
	para "How can I help"
	line "you?"
	done
	
UnknownText_ElectronicsShop_Intro::
	text "Welcome to"
	line "MAGNETON BROS."
	cont "ELECTRONICS."
	
	para "How can I help"
	line "you?"
	done
	
UnknownText_0x1c4cae::
	deciram wItemQuantityChangeBuffer, 1, 2
	text " @"
	text_from_ram wStringBuffer2
	text "(s)"
	line "will be ¥@"
	deciram hMoneyTemp, 3, 7
	text "."
	done

UnknownText_CoffeeShop_Intro::
	text "Welcome to"
	line "THE KOFFING BEAN."
	
	para "What can I get"
	line "started for you?"
	done
	
UnknownText_0x1c4d47::
	text "Hiya!"
	
	para "Like… <WAIT_M>you want"
	line "some refreshments?"
	done

UnknownText_0x1c4db0::
	text_from_ram wStringBuffer2
	text " costs"
	line "¥@"
	deciram hMoneyTemp, 3, 7
	text ". Want it?"
	done

UnknownText_0x1c4dcd::
	text "Thanks."
	done

UnknownText_0x1c4dcd2::
	text "Like… <WAIT_M>here ya go!"
	done
	
UnknownText_0x1c4dd6::
	text "Uh-oh, your PACK"
	line "is chock-full."
	done

UnknownText_0x1c4df7::
	text "You bought that"
	line "already. I'm all"
	cont "sold out of it."
	done

UnknownText_0x1c4e28::
	text "Uh-oh, you're"
	line "short on funds!"
	
	para "There's an ATM"
	line "right over there!"
	done

UnknownText_0x1c4e46::
	text "Like… <WAIT_M>come again!"
	done

UnknownText_0x1c4e5f::
	text "What's up? Need"
	line "some medicine?"
	done

UnknownText_0x1c4e7e::
	text "How many?"
	done

UnknownText_0x1c4e89::
	deciram wItemQuantityChangeBuffer, 1, 2
	text " @"
	text_from_ram wStringBuffer2
	text "(s)"
	line "will cost ¥@"
	deciram hMoneyTemp, 3, 7
	text "."
	done

UnknownText_0x1c4eab::
	text "Thanks much!"
	done
	
UnknownText_CoffeeShop_HereYouGo::
	text "Coming right up!"
	done

UnknownText_0x1c4eb9::
	text "You don't have any"
	line "more space."
	done

UnknownText_0x1c4ed8::
	text "Huh? That's not"
	line "enough money."
	done

UnknownText_0x1c4ef6::
	text "All right.<WAIT_M>"
	line "See you around."
	done
	
UnknownText_BallMart_Intro::
	text "Welcome to"
	line "AZALEA BALL CO."
	
	para "How can I help"
	line "you today?"
	done

UnknownText_0x1c4f33::
	text "How many?"
	done

UnknownText_0x1c4f3e::
	text "I can pay you"
	line "¥@"
	deciram hMoneyTemp, 3, 7
	text "."

	para "Is that OK?"
	done

UnknownText_Mart_Clothes_Intro::
	text "What do you want?"
	done
	
UnknownText_Mart_Clothes_ComeAgain::
	text "Come again!<WAIT_M>"
	line "Or don't."
	done
	
ClothesMartHereYouGoText::
	text "Fine. <WAIT_S>Here."
	done
	
UnknownText_0x1c4f62::
	text "Welcome! <WAIT_S>How may I"
	line "help you?"
	done

UnknownText_0x1c4f80::
	text "Here you are.<WAIT_M>"
	line "Thank you!"
	done
	
UnknownText_CoinMart_HereYouGo::
	text "Alright, here."
	done
	
UnknownText_CoinMart_InsufficientFunds::
	text "You don't have"
	line "enough COINs."
	done
	
UnknownText_CoinMart_CostsThisMuch::
	text "That'll be"
	line "@"
	deciram hMoneyTemp, 3, 7
	text " COINs."
	done

UnknownText_0x1c4f9a::
	text "You don't have"
	line "enough money."
	done

UnknownText_0x1c4fb7::
	text "You can't carry"
	line "any more items."
	done
	
UnknownText_0x1c4fb72::
	text "Your party is"
	line "full!"
	done

UnknownText_0x1c4fd7::
	text "Sorry, <WAIT_S>I can't buy"
	line "that from you."
	prompt

UnknownText_0x1c4ff9::
	text "Please come again!"
	done

UnknownText_0x1c500d::
	text "Can I do anything"
	line "else for you?"
	done

UnknownText_0x1c502e::
	text "Got ¥@"
	deciram hMoneyTemp, 3, 7
	text " for"
	line "@"
	text_from_ram wStringBuffer2
	text "(s)."
	done

UnknownText_0x1c5049::
	text "Bet how many"
	line "COINs?"
	done

TMMartCostsThisMuchText::
	text "@"
	text_from_ram wStringBuffer2
	text " @"
	text_from_ram wStringBuffer1
	text ""
	line "will be ¥@"
	deciram hMoneyTemp, 3, 7
	text "."
	done
	
ClothesMartCostsThisMuchText::
	text "That will be"
	line "¥@"
	deciram hMoneyTemp, 3, 7
	text "."
	done

BTMartHowMayIHelpYouText::
	text "Welcome to the"
	line "Exchange Service"
	cont "Corner!"

	para "You can trade your"
	line "BP for prizes."
	done

BTMartCostsThisMuchText::
	deciram wItemQuantityChangeBuffer, 1, 2
	text " @"
	text_from_ram wStringBuffer1
	text "(s)"
	line "will cost @"
	deciram hMoneyTemp, 3, 3
	text " BP."
	done

BTMartInsufficientFundsText::
	text "I'm sorry, but you"
	line "don't have enough"
	cont "BP."
	done

BTMartBagFullText::
	text "I'm sorry, but your"
	line "PACK is full."
	done

BTMartComeAgainText::
	text "Please come back"
	line "any time you want!"
	done

UnknownText_BrilloMartSecret1::
	text "<PLAYER> said"
	line "<WAIT_S>“STORM DRAIN”."
	done
	
UnknownText_BrilloMartSecret2::
	text "Alright, let's make"
	line "it quick!"
	done
	
UnknownText_PollenShopText::
	text "Which would you"
	line "like?"
	done
	
UnknownText_0x1c505e::
	text "Start!"
	done

UnknownText_0x1c5066::
	text "Not enough"
	line "COINs."
	prompt

UnknownText_0x1c5079::
	text "Darn… <WAIT_S>Ran out of"
	line "COINs…"
	done

UnknownText_0x1c5092::
	text "Play again?"
	done

UnknownText_0x1c509f::
	text "lined up!"
	line "Won @"
	text_from_ram wStringBuffer2
	text " COINs!"
	done

UnknownText_0x1c50bb::
	text "Darn!"
	done

UnknownText_0x1c5565::
	text "Huh? <WAIT_S>Sorry, wrong"
	line "number!"
	done

UnknownText_0x1c5580::
	text "Click!"
	done

UnknownText_0x1c5588::
	text "……"
	done

UnknownText_0x1c558b::
	text "That number is out"
	line "of the area."
	done

UnknownText_0x1c55ac::
	text "Just go talk to"
	line "that person!"
	done

UnknownText_0x1c55db::
	text "Select Continue to"
	line "set the time."
	prompt

UnknownText_0x1c561c::
	text "Reset the clock?"
	done

UnknownText_0x1c564a::
	text "Clear all save"
	line "data?"
	done

Text_ClearAllSaveDataPositive::
	text "Are you sure?"
	done
	
Text_ClearAllSaveDataDone::
	text "All save data"
	line "cleared."
	prompt

UnknownText_0x1c5660::
	text_from_ram wMonOrItemNameBuffer
	text " learned"
	line "@"
	text_from_ram wStringBuffer2
	text "!@"
	sound_dex_fanfare_50_79
	text_waitbutton
	db "@@"

UnknownText_0x1c5678::
	text "Which move should"
	next "be forgotten?"
	prompt

UnknownText_0x1c5699::
	text "Stop learning"
	line "@"
	text_from_ram wStringBuffer2
	text "?"
	done

UnknownText_0x1c56af::
	text_from_ram wMonOrItemNameBuffer
	text ""
	line "did not learn"
	cont "@"
	text_from_ram wStringBuffer2
	text "."
	prompt

UnknownText_0x1c56c9::
	text_from_ram wMonOrItemNameBuffer
	text ""
	line "wants to learn"
	cont "@"
	text_from_ram wStringBuffer2
	text "!"

	para "Should it forget"
	line "an old move for"
	cont "@"
	text_from_ram wStringBuffer2
	text "?"
	done

UnknownText_0x1c5740::
	text "1, 2 and…@"
	interpret_data
	db "@@"

UnknownText_0x1c574e::
	text " Poof!@"
	interpret_data
	text ""
	para "@"
	text_from_ram wMonOrItemNameBuffer
	text " forgot"
	line "@"
	text_from_ram wStringBuffer1
	text "."

	para "And…"
	prompt

UnknownText_0x1c5772::
	text "HM moves can't be"
	line "forgotten now."
	prompt

UnknownText_0x1c5793::
	text "Play with 3"
	line "COINs?"
	done

UnknownText_0x1c57ab::
	text "Not enough COINs…"
	prompt

UnknownText_0x1c57be::
	text "Choose a card."
	done

UnknownText_0x1c57ce::
	text "Place your bet."
	done

UnknownText_0x1c57df::
	text "Want to play"
	line "again?"
	done

UnknownText_0x1c57f4::
	text "The cards have"
	line "been shuffled."
	prompt

UnknownText_0x1c5813::
	text "Yeah!"
	done

UnknownText_0x1c581a::
	text "Darn…"
	done

UnknownText_0x1c5821::
	current_day
	db "@@"

UnknownText_0x1c5824::
	text "……"
	done

UnknownText_0x1c5827::
	text "You're out of the"
	line "service area."
	prompt

NoUseText::
	text "Teehee!"
	
	para "It's no use trying"
	line "to call for help"
	cont "now…"
	done

UnknownText_0x1c5847::
	text "Who to call?"
	done

UnknownText_0x1c5862::
	text "Press any button"
	line "to exit."
	done

UnknownText_0x1c587d::
	text "Delete this stored"
	line "phone number?"
	done

UnknownText_0x1c589f::
	text "You can cash in"
	line "your saved points"

	para "for a lovely prize"
	line "of your choice!"

	para "Which prize would"
	line "you like?"
	done

UnknownText_0x1c58bc::
	text_from_ram wStringBuffer1
	text "?<WAIT_M>"
	line "Is that right?"
	done

UnknownText_0x1c58d1::
	text "Here you go!"
	done

UnknownText_0x1c58e0::
	text "You don't have"
	line "enough points."
	done

UnknownText_0x1c58ff::
	text "You have no room"
	line "for it."
	done

UnknownText_0x1c591a::
	text "Oh. <WAIT_S>Please come"
	line "back again!"
	done

Text_ExcuseMeYoureNotReady::
	text "Excuse me."
	line "You're not ready."
	para ""
	done

UnknownText_0x1c5962::
	text "Please return when"
	line "you're ready."
	done

Text_OnlyThreePkmnMayBeEntered::
	text "Three #MON"
	line "must be entered."
	para ""
	done

Text_ThePkmnMustAllBeDifferentKinds::
	text "The three #MON"
	line "must all be"
	cont "different kinds."
	para ""
	done

Text_ThePkmnMustNotHoldTheSameItems::
	text "The three #MON"
	line "must not hold the"
	cont "same items."
	para ""
	done

Text_YouCantTakeAnEgg::
	text "You can't take an"
	line "Egg!"
	para ""
	done

Text_UberRestriction::
	text_from_ram wStringBuffer1
	text " must be"
	line "<LV>70 or higher."
	para ""
	done

UnknownText_0x1c5aa6::
	text "Oh no! The #MON"
	line "broke free!"
	prompt

UnknownText_0x1c5ac3::
	text "Aww! It appeared"
	line "to be caught!"
	prompt

UnknownText_0x1c5ae3::
	text "Aargh!<WAIT_S>"
	line "Almost had it!"
	prompt

UnknownText_0x1c5afa::
	text "Shoot! <WAIT_S>It was so"
	line "close too!"
	prompt

UnknownText_0x1c5b17::
	text "Gotcha! <WAIT_S>@"
	text_from_ram wEnemyMonNick
	text ""
	line "was caught!@"
	sound_caught_mon
	db "@@"

Text_Waitbutton_2::
	text_waitbutton
	db "@@"

UnknownText_0x1c5b38::
	text_from_ram wMonOrItemNameBuffer
	text " was"
	line "sent to ALAN's PC."
	prompt

UnknownText_0x1c5b53::
	text_from_ram wEnemyMonNick
	text "'s data"
	line "was newly added to"
	cont "the #DEX.@"
	sound_slot_machine_start
	text_waitbutton
	db "@@"

UnknownText_0x1c5b7f::
	text "Give a nickname to"
	line "@"
	text_from_ram wStringBuffer1
	text "?"
	done

UnknownText_0x1c5b9a::
	text_from_ram wStringBuffer1
	text "'s"
	line "@"
	text_from_ram wStringBuffer2
	text " rose."
	prompt

UnknownText_0x1c5bac::
	text "That can't be used"
	line "on this #MON."
	prompt

Text_RepelUsedEarlierIsStillInEffect::
	text "The REPEL used"
	line "earlier is still"
	cont "in effect."
	prompt

UnknownText_0x1c5c5e::
	text "You now have"
	line "@"
	deciram wBlueCardBalance, 1, 2
	text " points."
	done

UnknownText_0x1c5c7b::
	text "COINs:"
	line "@"
	deciram wCoins, 2, 5
	db "@@"
	
PollenPouchText::
	text "POLLEN PUFFS:"
	line "@"
	deciram wPollenSteps, 2, 4
	db "@@"
	
ShinyCharmOnText::
	text "SHINY CHARM is"
	line "now on."
	done
	
ShinyCharmOffText::
	text "SHINY CHARM is"
	line "now off."
	done
	
ExpCharmOnText::
	text "EXP CHARM is"
	line "now on."
	done
	
ExpCharmOffText::
	text "EXP CHARM is"
	line "now off."
	done

Text_RaiseThePPOfWhichMove::
	text "Raise the PP of"
	line "which move?"
	done

Text_RestoreThePPOfWhichMove::
	text "Restore the PP of"
	line "which move?"
	done

Text_PPIsMaxedOut::
	text_from_ram wStringBuffer2
	text "'s PP"
	line "is maxed out."
	prompt

Text_PPsIncreased::
	text_from_ram wStringBuffer2
	text "'s PP"
	line "increased."
	prompt

Text_PPsMaximized::
	text_from_ram wStringBuffer2
	text "'s PP"
	line "maximized."
	prompt

UnknownText_0x1c5cf1::
	text "PP was restored."
	prompt

UnknownText_0x1c5d3e::
	text "It looks bitter…"
	prompt

UnknownText_SaveBottleCap::
	text "Better save the"
	line "BOTTLE CAP."
	prompt
	
UnknownText_MixSweetHoney::
	text "<PLAYER>"
	line "mixed in some"
	cont "SWEET HONEY."
	
	para "Yum!"
	prompt
	
UnknownText_OutOfSweetHoney::
	text "That was your last"
	line "SWEET HONEY!"
	prompt
	
UnknownText_0x1c5d50::
	text "That can't be used"
	line "on an EGG."
	prompt

UnknownText_0x1c5db6::
	text "It won't have any"
	line "effect."
	prompt

UnknownText_0x1c5dd0::
	text "The trainer"
	line "blocked the BALL!"
	prompt
	
UnknownText_BallPhasedThru::
	text "It <WAIT_M>phased through"
	line "the #MON!?"
	
	para "Is it an illusion?"
	prompt

UnknownText_0x1c5def::
	text "Don't be a thief!"
	prompt

UnknownText_0x1c5e3a::
	text "The #MON BOX"
	line "is full. That"
	cont "can't be used now."
	prompt

Text_MonIsHiddenFromBall::
	text "The #MON can't"
	line "be seen!"
	prompt

Text_MonCantBeCaught::
	text "The #MON can't"
	line "be caught!"
	prompt

Text_NuzlockeBallFailure::
	text "You already"
	line "encountered a"
	cont "#MON here."
	prompt

Text_NuzlockeReviveFailure::
	text "You can't revive"
	line "#MON in"
	cont "NUZLOCKE MODE!"
	prompt

UnknownText_0x1c5e68::
	text "<PLAYER> used the@"
	text_low
	text_from_ram wStringBuffer2
	text "."
	done

UnknownText_0x1c5ea8::
	text_from_ram wStringBuffer1
	text " knows"
	line "@"
	text_from_ram wStringBuffer2
	text "."
	prompt

UnknownText_0x1c5eba::
	text "That #MON knows"
	line "only one move."
	done

UnknownText_0x1c5eda::
	text "Oh, <WAIT_S>make it forget"
	line "@"
	text_from_ram wStringBuffer1
	text "?"
	done

UnknownText_0x1c5ef5::
	text "Done! <WAIT_S>Your #MON"
	line "forgot the move."
	done

UnknownText_0x1c5f17::
	text "An EGG doesn't"
	line "know any moves!"
	done

UnknownText_0x1c5f36::
	text "No? <WAIT_S>Come visit me"
	line "again."
	done

UnknownText_0x1c5f50::
	text "Which move should"
	line "it forget, then?"
	prompt

UnknownText_0x1c5f74::
	text "Um… <WAIT_M>Oh, <WAIT_S>yes, I'm"
	line "the MOVE DELETER."

	para "I can make #MON"
	line "forget moves."

	para "Shall I make a"
	line "#MON forget?"
	done

UnknownText_0x1c5fd1::
	text "Which #MON?"
	prompt

Text_DSTIsThatOK::
	text " DST,"
	line "is that OK?"
	done

UnknownText_0x1c5ff1::
	text ","
	line "is that OK?"
	done

UnknownText_0x1c6000::
	text "Do you want to"
	line "switch to DAYLIGHT"
	cont "SAVING TIME?"
	done

UnknownText_0x1c6030::
	text "I set the clock"
	line "forward by one"
	cont "hour."
	prompt

UnknownText_0x1c6056::
	text "Is DAYLIGHT SAVING"
	line "TIME over?"
	done

UnknownText_0x1c6075::
	text "I put the clock"
	line "back one hour."
	prompt

UnknownText_0x1c6095::
	text "Do you want to"
	line "adjust your clock"

	para "for DAYLIGHT"
	line "SAVING TIME?"
	done

UnknownText_0x1c60d1::
	text "I lost the in-"
	line "struction booklet"
	cont "for the #GEAR."

	para "Come back again in"
	line "a while."
	prompt

WonderTradeQuestionText::
	text "Would you like to"
	line "trade?"
	done

WonderTradePromptText::
	text "Which #MON do"
	line "you want to trade?"
	prompt

;WonderTradeCantTradeEggText::
;	text "Sorry. We can't"
;	line "accept an Egg."
;	prompt

;UnknownText_0x613c8::
;	text "Sorry, but your"
;	line "#MON appears to"
;
;	para "be abnormal. We"
;	line "can't accept it."
;	prompt

WonderTradeCantTradeGSBallText::
	text "Sorry, <WAIT_S>but your"
	line "#MON is holding"

	para "a strange item. We"
	line "can't accept it."
	prompt

WonderTradeConfirmText::
	text "Offer to trade"
	line "@"
	text_from_ram wStringBuffer1
	text "?"
	done

WonderTradeSetupText::
	text "Searching for a"
	line "trade partner…"
	prompt

WonderTradeReadyText::
	text "A trade partner"
	line "has been found."
	prompt

WonderTradeCompleteText::
	text "It's your new"
	line "partner."

	para "Please take care"
	line "of it with love."
	prompt

WonderTradeDoneFanfare::
	sound_dex_fanfare_80_109
	interpret_data
	db "@@"

WonderTradeForGSBallPichuText::
	text "…But what's this?"
	line "Is something wrong"

	para "with the WONDER"
	line "TRADE machine?"

	para "It seems like you"
	line "just traded a"

	para "#MON with"
	line "yourself."

	para "But that can't be"
	line "right… You can't"

	para "be in two places"
	line "at once."

	para "Besides, the ma-"
	line "chine communicates"

	para "through space,"
	line "not time…"

	para "And what is that"
	line "strange BALL it's"

	para "holding? Is it an"
	line "APRICORN BALL?"

	para "…………"

	para "Well, a #MON"
	line "is a #MON."

	para "Please look after"
	line "it carefully."
	prompt

SilphMartIntroText::
	text "Employees like me"
	line "have access to"
	cont "company swag!"

	para "Want to buy some?"
	done

SilphMartComeAgainText::
	text "Come again! I"
	line "could use the"
	cont "side income."
	done

AdventurerMartIntroText::
	text "I picked up some"
	line "rare items abroad!"
	done

AdventurerMartComeAgainText::
	text "Come by again!"
	done

InformalMartIntroText::
	text "Hey, <PLAYER>."
	
	para "What can I get you"
	line "today?"
	done
	
BartenderMartIntroText::
	text "So, what'll it be?"
	done

BazaarMartIntroText::
	text "Come take a look"
	line "at my wares!"
	done

AlreadyHaveTMText::
	text "You already have"
	line "that TM."
	done

AlreadyHaveClothesText::
	text "You're already"
	line "wearing that!"
	done
	
AlreadyHaveDecoText::
	text "You already own"
	line "that one!"
	done
	
MartPremierBallText::
	text "You also get a"
	line "PREMIER BALL as"
	cont "an added bonus."
	done
	
MartMiltankDollText::
	text "That's a lot of"
	line "milk!"
	
	para "Take this for"
	line "bein' such a great"
	cont "customer!"
	done
	
GiveMiltankDollText::
	text "<PLAYER> received"
	line "MILTANK DOLL!"
	done
	
PutAwayMiltankDollText::
	text "MILTANK DOLL"
	line "was sent to the PC"
	cont "in <PLAYER>'s room."
	done
	
MartMaractusDollText::
	text "And as a special"
	line "first-timer bonus,"
	cont "take this."
	done
	
GiveMaractusDollText::
	text "<PLAYER> received"
	line "MARACTUS DOLL!"
	done
	
PutAwayMaractusDollText::
	text "MARACTUS DOLL"
	line "was sent to the PC"
	cont "in <PLAYER>'s room."
	done
	
RefreshmentsMartExtraItemText::
	text "Oh!"
	
	para "Looks like she"
	line "accidentally gave"
	cont "you an extra!"
	done

ItemCantBeSelectedText::
	text "That item can't be"
	line "selected."
	prompt
	
TorchWentOutText::
	text "Your TORCH went"
	line "out."
	done
	
BetterNotText::
	text "Better not…"
	done

TextCountdown3::
	text "3…"
	done
	
TextCountdown2::
	text "2…"
	done
	
TextCountdown1::
	text "1…"
	done
	
TextCountdownGo::
	text "GO!"
	done
