obj/Slots
	Skillcards
		Create_Origami_Bird
			icon_state="Create Origami Bird"
			BunshinAble=0
			Activate(mob/M)
				M.Create_Paper("Bird")
				src.DelayIt(100,M)
				src.Uses+=1
		Create_Origami_Spider
			icon_state="Create Origami Spider"
			BunshinAble=0
			Activate(mob/M)
				M.Create_Paper("Spider")
				src.DelayIt(100,M)
				src.Uses+=1
