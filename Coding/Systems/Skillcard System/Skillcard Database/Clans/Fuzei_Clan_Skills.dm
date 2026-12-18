obj/Slots
	Skillcards
		Roc_Stance
			icon_state="Roc Stance"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Wind_Bending_Stance=1
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				M.Wind_Bending_Stance=1
				M<<"You enter into the Roc Stance. Although you can't use any chakra based attacks that aren't Wind Release."