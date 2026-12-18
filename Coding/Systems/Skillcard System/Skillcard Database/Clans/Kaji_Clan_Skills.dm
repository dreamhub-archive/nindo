obj/Slots
	Skillcards
		Sun_Stance
			icon_state="Sun Stance"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Fire_Bending_Stance=1
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				M.Fire_Bending_Stance=1
				M<<"You enter into the Sun Stance. Although you can't use any chakra based attacks that aren't Fire Release."


		Dance_Of_The_Fire_Dragon
			icon_state="Dance Of The Fire Dragon"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(250,M)
				M.Dance_Of_The_Fire_Dragon()