obj/Slots
	Skillcards
		Tame
			icon_state="Tame"
			Activate(mob/M)
				if(M.Pet_Owner)
					src<<"You have already tamed a pet.";del(src)
				src.Uses+=1
				for(var/mob/NPC/Animals/D in get_step(M,M.dir))
					M.Tame(D)
					return

		Drop_Pet
			icon_state="Drop Pet"
			Activate(mob/M)
				M.Drop_Pet()
		Pickup_Pet
			icon_state="Pickup Pet"
			Activate(mob/M)
				M.Pickup_Pet()
		Come
			icon_state="Come"
			Activate(mob/M)
				M.Come()
		Aggression
			icon_state="Aggression"
			Activate(mob/M)
				M.Aggressive()