obj/Slots
	Skillcards
		Summon_Bees
			icon_state="Summon Bees"
			Activate(mob/M)
				src.DelayIt(10,M)
				src.Uses+=1
				M.SummonBees()
		Unsummon_Bees
			name="Dismiss Bees"
			icon_state="Unsummon Bees"
			Activate(mob/M)
				M.unsummonBees()

