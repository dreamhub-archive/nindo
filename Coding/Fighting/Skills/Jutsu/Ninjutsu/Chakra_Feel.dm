mob/proc
	Chakra_Scan()
		for(var/mob/M in oview(30,src))
			if(/*M.client&&*/M.Chakra>0)
				var/Villager=""
				var/Text=""
				var/DaName=""
		//		var/Chakra_Picture
				if(src.Village_Sense)
					Villager="([M.Village])"
				if(src.Chakra_Ranging)
					Text="([M.Chakra]/[M.Max_Chakra])"
				if(M in src.namesknown)
					DaName="([M.name])"
			//	if(src.Chakra_Picture)
				//	Chakra_Picture=M.icon
			//		Chakra_Picture+=M.overlays
				src<<"\icon[M][Villager][Text][DaName]Source is [src.x-M.x],[src.y-M.y] away from you."
			sleep(1)