obj/Slots
	Skillcards
		Reverse_Summon_Monkey
			name="Reverse Summon: Mountain Of Flowers & Fruits"
			icon_state="Reverse Summon Monkey"
			Activate(mob/M)
				src.Uses+=1
				M.Reverse_Summoning("Monkey")
				src.TurnedOn=1

		Monkey_Sage_Mode
			name="Sage Mode: Heavenly Chakra (Sun Wukong)"
			icon_state="Monkey Sage Mode"
			Deactivate(mob/M)
				if(usr.SageMode!="")
					M.icon_state="handseal"
					M<<"You disactivate Sage Mode."
					if(M.SageMode=="Monkey")
						M.overlays-='SageMonkeyTail.dmi'
						var/icon/A='Base2.dmi'
						A+=rgb(M.BaseR,M.BaseG,M.BaseB);M.icon=null;M.icon=A
						M.Capacity=M.Max_Capacity;M.Control=M.Max_Control;M.Physique=M.Max_Physique
					M.SageMode=""
					M.icon_state=""
					src.DelayIt(300,M,"Nin")

			Activate(mob/M)
				M.SageMode(300,60,"Monkey")
				src.Uses+=1
				src.TurnedOn=1