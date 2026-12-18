obj/Slots
	Skillcards
		Fuuma_Teleportation
			icon_state="Fuuma Teleportation"
			Activate(mob/M)
				if(!M.VillageGPS)
					M<<"Your headband needs to be equipped!";return
				if(M.Village!="Rain")
					M<<"You dont' seem to be from Rain Village!";return
				src.DelayIt(1000,M,"Nin")
				src.Uses+=1
				M.FuumaTeleport()

