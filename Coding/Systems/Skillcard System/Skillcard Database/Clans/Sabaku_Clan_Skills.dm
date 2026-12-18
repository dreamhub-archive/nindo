obj/Slots
	Skillcards
		Sand_Cleaning
			icon_state="Sand Cleaning"
			Target_Required=1
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(50,M)
				M.Sand_Cleaning()
		Sand_Collecting
			icon_state="Sand Collecting"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.icon_state=""
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Sand_Collecting()
		Sand_Protection
			icon_state="Sand Protection"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.icon_state=""
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Sand_Protection()

		Shield_Of_Sand
			icon_state="Shield Of Sand"
			Activate(mob/M)
				src.Uses+=1
				M.SunaNoTate()
		Spiked_Shield_Of_Sand
			icon_state="Spiked Shield Of Sand"
			Activate(mob/M)
				src.Uses+=1
				M.Spiked_Shield_Of_Sand()
				src.DelayIt(100,M)
		Shield_Of_Sand_Shuriken
			icon_state="Shield Of Sand Shuriken"
			Activate(mob/M)
				src.Uses+=1
				M.Shield_Of_Sand_Shuriken()
				src.DelayIt(100,M)
		Shield_Of_Sand_Drizzle
			icon_state="Shield Of Sand Drizzle"
			Activate(mob/M)
				src.Uses+=1
				M.Shield_Of_Sand_Drizzle()
				src.DelayIt(100,M)
		Desert_Coffin
			icon_state="Desert Coffin"
			Target_Required=1
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(500,M)
				M.Desert_Coffin()
		Desert_Funeral
			icon_state="Desert Funeral"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(500,M)
				M.Desert_Funeral()


		Sand_Shuriken_Left
			icon_state="Sand Shuriken Left"
			Activate(mob/M)
				src.Uses+=1
				M.Sand_Shuriken("Left")
		Sand_Shuriken_Right
			icon_state="Sand Shuriken Right"
			Activate(mob/M)
				src.Uses+=1
				M.Sand_Shuriken("Right")


		Sand_Eye
			icon_state="Sand Eye"
			Activate(mob/M)
				src.Uses+=1
				M.Sandeye()


		Sand_Manipulation
			icon_state="Sand Manipulation"
			Activate(mob/M)
				if(M.SunaMode)
					if(M&&M.SunaMode)
						M<<"You release the sand!"
						src.DelayIt(100,M)
						M.SunaMode=0
						M.firing=0
						M.controlled=null
						M.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE
						M.client.eye=usr
						for(var/mob/Sand/Suna/P in M.JutsuList) if(P.Owner == M) del(P)
						for(var/obj/Jutsu/Sand/Suna2/MM in M.JutsuList) if(MM.Owner == M) del(MM)
						return
				else
					M.Sunasoujuu()
					src.Uses+=1
		Spiked_Sand_Manipulation
			icon_state="Spiked Sand Manipulation"
			Activate(mob/M)
				src.Uses+=1
				M.Spiked_Sand_Manipulation()
				src.DelayIt(100,M)
		Arms_Of_Shukaku
			icon_state="Arms Of Shukaku"
			Activate(mob/M)
				src.Uses+=1
				M.Arms_Of_Shukaku()
				src.DelayIt(100,M)


		Sand_Sphere
			icon_state="Sand Sphere"
			Activate(mob/M)
				if(M.sphere)
					M.Frozen2=0;M.firing=0
					for(var/obj/Jutsu/Sand/Sphere/Zzz in M.JutsuList)
						if(Zzz.Owner==M)
							del(Zzz)
					M.sphere=0;M<<"You take down the sand sphere.";M.usingS=0
					src.DelayIt(250,M)
					return
				else
					M.SandSphere()
					src.Uses+=1











