obj/Slots
	Skillcards
		Chakra_Absorbing_Hand
			icon_state="Chakra Absorbing"
			Deactivate(mob/M)
				M.ChakraAbsorbing=0
				src.TurnedOn=0
			Activate(mob/M)
				if(M.ChakraAbsorbing)
					src.TurnedOn=1;src.Deactivate(M);return
				src.TurnedOn=1
				src.Uses++
				M.Chakra_Absorbing_Hand()