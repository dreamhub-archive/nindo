obj/Slots
	Skillcards
		Left_Quick_Slash
			icon_state="Left Swift Slash"
			Activate(mob/M)
				src.DelayIt(100,M,"Ken")
				src.Uses+=1
				M.SwiftSlashTechnique("Left")
		Right_Quick_Slash
			icon_state="Right Swift Slash"
			Activate(mob/M)
				src.DelayIt(100,M,"Ken")
				src.Uses+=1
				M.SwiftSlashTechnique("Right")
		Left_Impale
			icon_state="Left Impale"
			Activate(mob/M)
				src.DelayIt(100,M,"Ken")
				src.Uses+=1
				M.ImpaleTechnique("Left")
		Right_Impale
			icon_state="Right Impale"
			Activate(mob/M)
				src.DelayIt(100,M,"Ken")
				src.Uses+=1
				M.ImpaleTechnique("Right")