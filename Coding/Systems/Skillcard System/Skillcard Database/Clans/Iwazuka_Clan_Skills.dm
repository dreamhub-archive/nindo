obj/Slots
	Skillcards
		Fire_Polarity
			icon_state="Fire Polarity"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Set_Polarity("")
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Set_Polarity("Fire")
		Earth_Polarity
			icon_state="Earth Polarity"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Set_Polarity("")
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Set_Polarity("Earth")
		Wind_Polarity
			icon_state="Wind Polarity"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Set_Polarity("")
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Set_Polarity("Wind")
		Water_Polarity
			icon_state="Water Polarity"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Set_Polarity("")
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Set_Polarity("Water")
		Lightning_Polarity
			icon_state="Lightning Polarity"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.Set_Polarity("")
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Set_Polarity("Lightning")


		Bring_Life_To_Clay
			icon_state="Bring Life To Clay"
			Activate(mob/M)
				src.Uses+=1
				M.Bring_Life_To_Clay()
		Detonation_Clay
			icon_state="Detonation Clay"
			Activate(mob/M)
				src.Uses+=1
				M.Detonation_Clay()