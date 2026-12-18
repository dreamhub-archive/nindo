obj/Slots
	Skillcards
		Diagnosis
			icon_state="Diagnosis"
			Target_Required=1
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Diagnosis=0
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses++

				M.Diagnosis()
		Mystical_Palm
			icon_state="Mystical Palm"
			Deactivate(mob/M)
				M.Healing=0
				src.TurnedOn=0
			Activate(mob/M)
		//		if(M.Healing)
		//			src.TurnedOn=1;src.Deactivate(M);return
				src.TurnedOn=1
				src.Uses++
				M.Mystical_Hand_Technique()
		Human_Body_Derangement
			icon_state="Human Body Derangement"
			Activate(mob/M)
				src.DelayIt(350,M,"Nin")
				src.Uses+=1
				M.Chaotic_Mental_Collision()
		Chakra_Scalpel
			icon_state="Chakra Scalpel"
			Deactivate(mob/M)
				M.scalpel=0;src.DelayIt(300,M,"Nin")
				src.TurnedOn=0
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses+=1
				M.Chakra_Scalpel()

		Chakra_Enhanced_Punch
			icon_state="Chakra Enhanced Punch"
			Activate(mob/M)
				src.DelayIt(600-(M.Collision_Speed*10),M,"Nin")
				src.Uses+=1
				M.ChakraPunch()
		Chakra_Enhanced_Kick
			icon_state="Chakra Enhanced Kick"
			Activate(mob/M)
				src.DelayIt(600-(M.Collision_Speed*10),M,"Nin")
				src.Uses+=1
				M.ChakraKick()