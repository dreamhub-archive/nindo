obj/Slots
	Skillcards
		Striking_Stun
			icon_state="Striking Stun"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(70,usr,"Tai")
				src.Uses+=1
				M.Striking_Stun()


