obj/Slots
	Skillcards
		Create_Clay_Bird
			icon_state="Create Clay Bird"
			BunshinAble=0
			Activate(mob/M)
				M.Create_Clay("Bird")
				src.DelayIt(100,M)
				src.Uses+=1
		Create_Clay_Spider
			icon_state="Create Clay Spider"
			BunshinAble=0
			Activate(mob/M)
				M.Create_Clay("Spider")
				src.DelayIt(100,M)
				src.Uses+=1
