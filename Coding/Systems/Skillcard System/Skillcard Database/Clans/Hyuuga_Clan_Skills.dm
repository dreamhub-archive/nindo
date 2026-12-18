obj/Slots
	Skillcards
		Byakugan
			icon_state="Byakugan"
			Activate(mob/M)
				src.Uses+=1
				if(M.bya)
					M.ByakuganOn()
					src.DelayIt(100,M)
					return
				if(M.knockedout)
					return
				M.ByakuganOn()
				src.Uses+=1
		Rotation
			icon_state="Rotation"
			Activate(mob/M)
				if(!M.client) return
				if(M.DoingPalms) return
				src.DelayIt(250,M)
				for(var/obj/Slots/Skillcards/Reverse_Rotation/A in M.Techniques)
					A.DelayIt(250,M)
				src.Uses+=1
				M.Kaiten()
		Reverse_Rotation
			icon_state="Reverse Rotation"
			Activate(mob/M)
				if(!M.client) return
				if(M.DoingPalms) return
				src.DelayIt(600,M)
				src.Uses+=1
				for(var/obj/Slots/Skillcards/Rotation/A in M.Techniques)
					A.DelayIt(250,M)
				M.KaitenKizu()
		Rokujuu
			name="64 Palms"
			icon_state="64 Palms"
			Activate(mob/M)
				if(!M.bya&&!M.Tenketsu_Memory)
					M<<"You must have Byakugan on!";src.DelayIt(15,M);return
				src.DelayIt(600,M)
				src.Uses+=1
				M.HakkeRokujonyonshou()
		Hyakuni
			name="128 Palms"
			icon_state="128 Palms"
			Activate(mob/M)
				src.DelayIt(600,M)
				src.Uses+=1
				M.HakkeHyakunijuuhachishouz()

		Divine_Air_Palm
			icon_state="Air Palm"
			Activate(mob/M)
				src.DelayIt(17,M,"Clan")
				src.Uses+=1
				M.Kuusho()


			/*
	TenketsuHagemi
		name="Chakra Point Rejuvenation"
		icon_state="TenketsuHagemi"
		Activate(mob/M)
			if(!M.bya)
				M<<"You must have Byakugan on!";src.DelayIt(15,M);return
			src.DelayIt(600,M)
			src.Uses+=1
			M.TenketsuHagemi()*/