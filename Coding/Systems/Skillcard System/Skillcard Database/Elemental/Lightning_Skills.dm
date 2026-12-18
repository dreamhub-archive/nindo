obj/Slots
	Skillcards
		Electric_Wave
			icon_state="Electric Wave"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(150,M)
				M.Electric_Wave()
		Lightning_Bolt_Fang
			icon_state="Lightning Bolt Fang"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M,"Nin")
				src.Uses+=1
				M.IkazuchiKiba()
		Lightning_Armor
			icon_state="Lightning Release Armor"
			Deactivate(mob/M)
				if(M.RaiArmor)
					M.overlays-='RaiArmor.dmi'
					M.tempmix='ChakraAura.dmi';M.tempmix+=rgb(224,197,2)
					var/icon/Q=icon(M.tempmix);M.overlays-=Q
					M.RaiArmor=0;M.Touei=0
				src.TurnedOn=0
				src.DelayIt(700,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Raiton_Armor()
		Flicker_Of_Light
			icon_state="Flicker Of Light"
			Activate(mob/M)
				src.DelayIt(450,M)
				src.Uses+=1
				M.Touei()


		Lightning_Ball
			icon_state="Lightning Ball"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(300,M)
				src.Uses+=1
				M.Raikyuuz()
		Pulse_Orb
			icon_state="Pulse Orb"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(50,M)
				src.Uses+=1
				M.Pulse_Orb()
		Electromagnetic_Murder
			icon_state="Electromagnetic Murder"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(500,M)
				src.Uses+=1
				M.Jibashi()




		Lightning_Dragon
			icon_state="Lightning Dragon"
			BunshinAble=0
			Deactivate(mob/M)
				src.DelayIt(350,M)
				for(var/obj/Jutsu/Elemental/Raiton/RairyuuTatsumaki/K in world)
					if(K.Owner==src)
						del(K)
				M.TatsumakiOn=0
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)
				src.Uses+=1
				src.TurnedOn=1
				M.Tatsumaki()
		Rotating_Lightning
			icon_state="Rotating Lightning"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(450,M)
				src.Uses+=1
				M.RairyuuGarou()
		False_Darkness
			icon_state="False Darkness"
			Activate(mob/M)

				src.DelayIt(1200,M)
				src.Uses+=1
				M.Gian()