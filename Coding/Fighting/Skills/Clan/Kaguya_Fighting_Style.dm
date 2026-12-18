mob/var/tmp
	Kaguya_Dance=""


mob/proc
	Change_Dance(Dance="")
		if(src.Kaguya_Dance==Dance)
			src<<"You shift out of the stance.";src.Kaguya_Dance="";return
		else
			src<<"You change your Fighting Stance into [Dance]."
			src.Kaguya_Dance="[Dance]"
			if(Dance=="Camellia")
				src<<"While in this Dance, as long as you attack with One-Sword, all Caemillia Dance passives will be activated."

