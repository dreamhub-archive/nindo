obj/Slots
	Skillcards
		Crow_Clone
			icon_state="Crow Clone"
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Crow_Clone()
		Murder_Of_Crows
			name="Summon: Murder Of Crows"
			icon_state="Summon Murder Of Crows"
			Deactivate(mob/M)
				M.Murder_Of_Crows()
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				M.Murder_Of_Crows()
				src.TurnedOn=1
		Crow_Subsitution
			icon_state="Crow Subsitution"
			Activate(mob/M)
				src.Uses+=1
				M.Crow_Substitute=1
				spawn(30)
					M.Crow_Substitute=0
				M<<"Click on a crow to quickly trade places with."
				src.DelayIt(50,M,"Nin")

