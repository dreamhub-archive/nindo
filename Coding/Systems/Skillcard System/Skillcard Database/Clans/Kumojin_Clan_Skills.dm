obj/Slots
	Skillcards
		Spider_Cobweb_Region
			icon_state="Spider Cobweb Region"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(150,M)
				M.Kumosouiki()
		Spider_Bind
			icon_state="Spider Bind"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(370,M)
				if(!M.Reloading_Web)
					for(var/obj/Slots/Skillcards/Spider_Cobweb_Flower/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Web_Unrolling/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Sticky_Wall/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Cacoon/A in M.Techniques)
						A.DelayIt(370,M)
				M.KumoshibariZ()
		Spider_Cobweb_Flower
			icon_state="Spider Cobweb Flower"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(370,M)
				if(!M.Reloading_Web)
					for(var/obj/Slots/Skillcards/Spider_Bind/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Web_Unrolling/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Sticky_Wall/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Cacoon/A in M.Techniques)
						A.DelayIt(370,M)
				M.KumosoukaZ()
		Spider_Web_Unrolling
			icon_state="Spider Web Unrolling"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(370,M)
				if(!M.Reloading_Web)
					for(var/obj/Slots/Skillcards/Spider_Bind/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Cobweb_Flower/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Sticky_Wall/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Cacoon/A in M.Techniques)
						A.DelayIt(370,M)
				M.Spider_Web_Unrolling()
		Sticky_Wall
			icon_state="Sticky Wall"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(370,M)
				if(!M.Reloading_Web)
					for(var/obj/Slots/Skillcards/Spider_Bind/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Cobweb_Flower/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Web_Unrolling/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Cacoon/A in M.Techniques)
						A.DelayIt(370,M)
				M.Sticky_Wall()
		Spider_Cacoon
			icon_state="Spider Cacoon"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(370,M)
				if(!M.Reloading_Web)
					for(var/obj/Slots/Skillcards/Spider_Bind/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Cobweb_Flower/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Spider_Web_Unrolling/A in M.Techniques)
						A.DelayIt(370,M)
					for(var/obj/Slots/Skillcards/Sticky_Wall/A in M.Techniques)
						A.DelayIt(370,M)
				M.Spider_Cacoon()




		Armor_Of_Sticky_Gold
			icon_state="Armor Of Sticky Gold"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(10,M)
				M.NenkinNoYoroi()



		Golden_Dagger
			icon_state="Golden Dagger"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(30,M)
				M.NenkinShoot("KDagger")
		Golden_Spit
			icon_state="Golden Spit"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(30,M)
				M.NenkinShoot("KSpit")


		Kumosenkyuu
			icon_state="Spider War Bow"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(30,M)
				M.Kumosenkyuu()


	/*	Spider_Baby
			icon_state="Spider Baby"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(10,M)
				M.SpiderSummon()*/