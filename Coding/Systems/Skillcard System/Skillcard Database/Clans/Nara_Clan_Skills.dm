obj/Slots
	Skillcards
		Shadow_Possession
			icon_state="Shadow Possession"
			Activate(mob/M)
				src.Uses+=1
				M.kageshibari()
		Shadow_Neckbind
			name="Shadow Neck-Bind"
			icon_state="Shadow Neck-Bind"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(140,M)
				M.KageKubiShibaru()
		Shadow_Sewing
			icon_state="Shadow Sewing"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M)
				M.KageNuiI()
		Shadow_Field
			icon_state="Shadow Field"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(90,M)
				M.KageHara()