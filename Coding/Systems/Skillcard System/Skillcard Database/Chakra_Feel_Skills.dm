obj/Slots
	Skillcards
		Chakra_Scan
			icon_state="Chakra Scan"
			Activate(mob/M)
				src.Uses++
				src.DelayIt(200,M,"Nin")
				M.Chakra_Scan()