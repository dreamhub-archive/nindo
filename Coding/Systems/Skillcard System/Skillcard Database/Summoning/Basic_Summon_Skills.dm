obj/Slots
	Skillcards
		Summon_Rashoumon
			name="Summon: Rashoumon"
			icon_state="Summon Rashoumon"
			Activate(mob/M)
				src.Uses+=1
				M.SummoningJutsu("Rashoumon",1,500)
				src.DelayIt(300,M)