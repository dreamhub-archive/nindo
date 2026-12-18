obj/Slots
	Skillcards
		Mind_Transfer
			icon_state="Mind Transfer"
			Activate(mob/M)
				M.Mind_Transfer()
				src.Uses+=1
				src.DelayIt(300,M)