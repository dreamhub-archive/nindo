obj/Slots
	Skillcards
		Kage_Henshin
			icon_state="Kage Henshin"
			Deactivate(mob/M)
				M.Kage_Henshin()
				src.TurnedOn=0
			Activate(mob/M)
				if(M.GateIn!="")
					M<<"You have to turn off Gates first!";return
				src.TurnedOn=1
				M.Kage_Henshin()
				src.Uses+=1