obj/Slots
	Skillcards
		Body_Expansion
			name="Body Expansion"
			icon_state="Body Expansion"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(600,M)
				M.BaikaNoJutsu()
		Human_Boulder
			icon_state="Human Boulder"
			Deactivate(mob/M)
				if(M.intank)
					M.intank=0;M.Normal();M.overlays-='AkimichiTechniques.dmi';M.firing=0
					walk(M,0)
					src.DelayIt(250,M)
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Nikudan()
		Fire_Human_Boulder
			icon_state="Fire Human Boulder"
			Deactivate(mob/M)
				if(M.intank)
					M.intank=0;M.Normal();M.overlays-='AkimichiTechniques.dmi';M.firing=0
					walk(M,0)
					src.DelayIt(250,M)
				src.TurnedOn=0
			Activate(mob/M)
				if(M.intank)
					return
				src.Uses+=1
				src.TurnedOn=1
				M.Nikudan("Fire")
		Lightning_Human_Boulder
			icon_state="Lightning Human Boulder"
			Deactivate(mob/M)
				if(M.intank)
					M.intank=0;M.Normal();M.overlays-='AkimichiTechniques.dmi';M.firing=0
					walk(M,0)
					src.DelayIt(250,M)
				src.TurnedOn=0
			Activate(mob/M)
				if(M.intank)
					return
				src.Uses+=1
				src.TurnedOn=1
				M.Nikudan("Lightning")
		Partial_Body_Expansion
			icon_state="Partial Body Expansion"
			Activate(mob/M)
				src.DelayIt(450,M)
				src.Uses+=1
				M.BubunBaika()