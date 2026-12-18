obj/Slots
	Skillcards
		Water_Creation
			icon_state="Water Creation"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M,"Nin")
				src.Uses+=1
				M.CreateWater()
		Exploding_Water_Colliding_Wave
			icon_state="Bursting Collision Waves"
			Activate(mob/M)
				src.DelayIt(700,M,"Element")
				src.Uses+=1
				M.Exploding_Water_Colliding_Wave()

		Poseidon_Anger
			icon_state="Poseidon Anger"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(100,M,"Nin")
				src.Uses+=1
				M.Poseidon_Anger()
		Water_Sight
			icon_state="Water Sight"
			Deactivate(mob/M)
				M.Water_Sight=0
				M<<"You release your ability to see."
				src.TurnedOn=0

				src.DelayIt(100,M,"Nin")
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.Uses+=1

				M.ChakraDrain(25000)
				M.Handseals(35,"Suiton")
				if(M.HandsSlipped) return
				M<<"You carefully concentrate Water Release Chakra to your eyes, allowing you to see light without it being bent!"
				M.Water_Sight=1
				src.TurnedOn=1
				while(M.Water_Sight)
					M.Chakra-=rand(10,35)
					sleep(25)
		Bubble
			icon_state="Bubble"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(100,M,"Nin")
				src.Uses+=1
				M.Bubble()
		Wave_Impact
			icon_state="Wave Impact"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(300,M,"Nin")
				src.Uses+=1
				M.Wave_Impact()
		Rising_Water_Wall
			icon_state="Rising Water Wall"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(120,M,"Nin")
				src.Uses+=1
				M.Rising_Water_Wall()
		Water_Fang_Bullet
			icon_state="Water Fang Bullet"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(250,M,"Nin")
				src.Uses+=1
				M.Suigadan()


		Violent_Water_Wave
			icon_state="Violent Water Wave"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(250,M,"Nin")
				src.Uses+=1
				M.MizurappaNoJutsu()
		Water_Bullet
			icon_state="Water Bullet"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(250,M,"Nin")
				src.Uses+=1
				M.Water_Bullet()
		Rinsing_Water_Wall
			icon_state="Rinsing Water Wall"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(250,M,"Nin")
				src.Uses+=1
				M.Rinsing_Water_Wall()
		Starch_Syrup_Capture_Field
			icon_state="Starch Syrup Capture Field"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(1200,M,"Nin")
				src.Uses+=1
				M.Syrup_Capture()
		Starch_Syrup_Capture_Ball
			icon_state="Starch Syrup Capture Ball"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(1200,M,"Nin")
				src.Uses+=1
				M.Syrup_Capture_Ball()




		Water_Dragon_Blast
			icon_state="Water Dragon Blast"
			BunshinAble=0
			Deactivate(mob/M)
				for(var/obj/Jutsu/Elemental/Suiton/Suiryedan/K in world)
					if(K.Owner==M)
						M.SuiryuudanZ()
						src.DelayIt(350,M,"Nin")
				src.TurnedOn=0
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.Uses+=1
				src.TurnedOn=1
				M.SuiryuudanZ()
		Great_Waterfall
			icon_state="Grand Waterfall"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M,"Nin")
				src.Uses+=1
				M.Great_Waterfall()

		Water_Shark_Blast
			icon_state="Water Shark Blast"
			Target_Required=1
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(650,M,"Nin")
				src.Uses+=1
				M.SuikoudanZ()
		One_Thousand_Feeding_Sharks
			icon_state="One Thousand Feeding Sharks"
			Activate(mob/M)
				if(!M.Diving)
					M<<"You need to be under water to perform this technique!";return
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(650,M,"Nin")
				src.Uses+=1
				M.One_Thousand_Feeding_Sharks()


