obj/Slots
	Skillcards
		Rasengan
			icon_state="Rasengan"
			Activate(mob/M)
				if(M.Rasenganon)
					M<<output("You're already using Rasengan!","Attack");return
				else

					src.DelayIt(1000,M)
					src.Uses+=1
					M.Rasengan()
		Giant_Rasengan
			icon_state="Giant Rasengan"
			Activate(mob/M)
				if(!M.Rasenganon||M.RasenganCharge)
					M<<"You must have Rasengan on!"
					src.DelayIt(100,M);return
				else

					src.DelayIt(600,M)
					src.Uses+=1
					M.Giant_Rasengan()