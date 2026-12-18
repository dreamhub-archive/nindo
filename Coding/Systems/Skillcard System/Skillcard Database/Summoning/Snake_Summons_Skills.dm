obj/Slots
	Skillcards
		Summon_Generic_Snakes
			name="Summon: Generic Snakes"
			icon_state="Summon Generic Snakes"
			Deactivate(mob/M)
				M.Unsummon("Generic Snakes")
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				M.SummoningJutsu("Generic Snakes",1,30000,1)
				src.TurnedOn=1

		Binding_Snake_Glare_Spell
			icon_state="Binding Snake Glare Spell"
			Deactivate(mob/M)
				if(!M.BindingSpell)
					src.TurnedOn=0;return
				M.BindingSpell=0
				src.TurnedOn=0
				src.DelayIt(250,M,"Nin")
			Activate(mob/M)
				src.Uses++
				M.Binding_Snake_Glare_Spell()
				src.TurnedOn=1