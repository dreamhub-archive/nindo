obj/Slots
	Skillcards
		Summon_Generic_Slugs
			name="Summon: Generic Slugs"
			icon_state="Summon Generic Slugs"
			Deactivate(mob/M)
				M.Unsummon("Generic Slugs")
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				M.SummoningJutsu("Generic Slugs",1,30000,1)
				src.TurnedOn=1
		Summon_Katsuya
			name="Summon: Katsuya"
			icon_state="Summon Katsuya"
			Deactivate(mob/M)
				M.Unsummon("Katsuya")
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				M.SummoningJutsu("Katsuya",3,75000,1)
				src.TurnedOn=1