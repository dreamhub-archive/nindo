obj/Slots
	Skillcards
		Summon_Fairy_Joy
			name="Summon: Fairy Joy"
			icon_state="Summon Fairy Joy"
			Deactivate(mob/M)
				M.Unsummon("Fairy Joy")
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				M.SummoningJutsu("Fairy Joy",1,500)
				src.TurnedOn=1
		Summon_Fairy_Ene
			name="Summon: Fairy Ene"
			icon_state="Summon Fairy Ene"
			Deactivate(mob/M)
				M.Unsummon("Fairy Ene")
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				M.SummoningJutsu("Fairy Ene",1,500)
				src.TurnedOn=1
		Summon_Fairy_Nega
			name="Summon: Fairy Nega"
			icon_state="Summon Fairy Nega"
			Deactivate(mob/M)
				M.Unsummon("Fairy Nega")
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				M.SummoningJutsu("Fairy Nega",1,500)
				src.TurnedOn=1
		Summon_Fairy_Inf
			name="Summon: Fairy Inf"
			icon_state="Summon Fairy Inf"
			Deactivate(mob/M)
				M.Unsummon("Fairy Inf")
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				M.SummoningJutsu("Fairy Inf",1,500)
				src.TurnedOn=1