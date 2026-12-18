mob/var/tmp
	Kage_Henshin=0
	Kage_Henshin_Transform_Rate=0



mob/proc
	Kage_Henshin()
		if(src.Kage_Henshin)
			src<<"You release the activity of the Bio-Web around your body."
			src.Kage_Henshin=0;src.overlays-='Icons/Player/Jutsu/KageWarriorForm.dmi';src.overlays-='Icons/Player/Jutsu/KageDragonForm.dmi'
			src.Kage_Henshin_Transform_Rate=0;src.Physique=src.Max_Physique
			return
		else
			src<<"You generate Chakra into your Bio-Web, slightly increasing your strength and speed!"
			src.Kage_Henshin=1;src.Kage_Henshin_Transform_Rate=0
			while(src.Kage_Henshin)
				src.Chakra-=((200*src.Kage_Henshin)/(src.Shadow_Chakra+1))
				src.Physique=src.Max_Physique+(((src.Max_Physique*(src.Kage_Henshin)))*(src.Shadow_Muscles/2))
				if(!src.Guarding)
					src.Endurance=src.MEndurance+(((src.MEndurance*src.Kage_Henshin))*src.Shadow_Endurance)

				sleep(rand(50,100))
