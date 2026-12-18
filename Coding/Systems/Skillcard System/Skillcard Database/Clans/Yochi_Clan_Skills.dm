obj/Slots
	Skillcards
		Terra_Stance
			icon_state="Terra Stance"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Earth_Bending_Stance=1
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				M.Earth_Bending_Stance=1
				M<<"You enter into the Terra Stance. Although you can't use any chakra based attacks that aren't Earth Release."