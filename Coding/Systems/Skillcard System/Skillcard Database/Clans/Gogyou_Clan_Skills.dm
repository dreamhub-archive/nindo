obj/Slots
	Skillcards
		Wave_Stance
			icon_state="Wave Stance"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Water_Bending_Stance=1
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				M.Water_Bending_Stance=1
				M<<"You enter into the Wave Stance. Although you can't use any chakra based attacks that aren't Water Release."