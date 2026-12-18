obj/Slots
	Skillcards
		Camellia_Dance
			icon_state="Camellia Dance"
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Change_Dance("Camellia")

