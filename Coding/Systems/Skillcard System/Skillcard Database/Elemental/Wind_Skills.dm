obj/Slots
	Skillcards
		Pressure_Hand
			icon_state="Pressure Hand"
			Deactivate(mob/M)
				M.Pressure_Hand=0
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses++
				M.Pressure_Hand()
		Razor_Hand
			icon_state="Razor Hand"
			Deactivate(mob/M)
				M.Razor_Hand=0
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses++
				M.Razor_Hand()
		Thrusting_Air
			icon_state="Thrusting Air"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(350,M)
				src.Uses+=1
				M.FuutonKazeDanganzz()



		Pressure_Feet
			icon_state="Pressure Feet"
			Deactivate(mob/M)
				M.Pressure_Feet=0
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses++
				M.Pressure_Feet()
		Razor_Feet
			icon_state="Razor Feet"
			Deactivate(mob/M)
				M.Razor_Feet=0
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses++
				M.Razor_Feet()
		Like_The_Wind
			icon_state="Like The Wind"
			Activate(mob/M)
				src.DelayIt(50,M)
				M.Like_The_Wind()
				src.Uses++


		Wind_Trick
			icon_state="Wind Trick"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(400,M)
				src.Uses+=1
				M.WindTrick()
		Wind_Stop
			icon_state="Wind Stop"
			Activate(mob/M)

				src.DelayIt(10,M)
				src.Uses++
				M.Wind_Stop()


		Whispering_Air
			icon_state="Whispering Air"
			Activate(mob/M)

				src.Uses++
				M.Whispering_Air()
		Great_Breakthrough
			icon_state="Great Breakthrough"
			Deactivate(mob/M)
				if(M.UsingDaitoppa)
					M.Daitoppa()
				src.TurnedOn=0
				src.DelayIt(300,M)
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)
				src.TurnedOn=1
				M.Daitoppa()
				src.Uses+=1
		Power_Shout
			icon_state="Power Shout"
			Activate(mob/M)

				src.DelayIt(300,M)
				M.Power_Shout()
				src.Uses+=1
		Drilling_Air_Projectile
			icon_state="Drilling Air Projectile"
			Activate(mob/M)

				src.DelayIt(500,M)
				src.Uses+=1
				M.RenkuudanJutsu()
		Pressure_Damage
			icon_state="Pressure Damage"
			Activate(mob/M)

				src.DelayIt(1200,M)
				src.Uses+=1
				M.Atsugai()
		Wind_Needles
			icon_state="Wind Needles"
			Activate(mob/M)
				src.DelayIt(150,M)
				src.Uses++
				M.Wind_Needles()
		Vacuum_Sphere
			icon_state="Vacuum Sphere"
			Activate(mob/M)

				src.DelayIt(450,M)
				src.Uses+=1
				M.FuutonVacuumSphere(src.Uses)
		Vacuum_Wave
			icon_state="Vacuum Wave"
			Activate(mob/M)

				src.DelayIt(450,M)
				src.Uses+=1
				M.Vacuum_Wave(src.Uses)
		Vacuum_Giant_Sphere
			icon_state="Vacuum Giant Sphere"
			Activate(mob/M)

				src.DelayIt(600,M)
				src.Uses+=1
				M.FuutonVacuumSphere(src.Uses)



		Wind_Clone
			icon_state="Wind Clone"
			BunshinAble=0
			Deactivate(mob/M)
				if(M.KBunshinOn)
					M.firing=0;M.KBunshinOn=0;M.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE
					M.client.eye=M;M.controlled=null
			Activate(mob/M)
				if(src.Uses<5000) src.DelayIt(350,M)
				src.Uses+=1
				src.TurnedOn=1
				M.Shadow_Clone_Jutsu("Wind")



		Gale_Wind_Palm
			icon_state="Gale Wind Palm"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(250,M)
				src.Uses+=1
				M.FuutonReppushou()
		Spinning_Wind
			icon_state="Spinning Wind"
			Target_Required=1
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(100,M)
				src.Uses+=1
				M.SpinningWind(Uses)




		Sword_Of_The_Wind
			icon_state="Sword Of The Wind"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M)
				src.Uses+=1
				M.KazeNoYaibaJutsu()

		Great_Windcutter
			icon_state="Great Windcutter"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(500,M)
				src.Uses+=1
				M.FuutonKazeKiri()

		Giant_Windcutter
			icon_state="Giant Windcutter"
			Activate(mob/M)


				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(500,M)
				src.Uses+=1
				M.KazeGai()



	//Last Airbender
	/*
		Gust
			name="Gust"
			icon_state="MugenSaijinDaitoppa"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				if(M.TypeLearning=="Fuuton")
					M.exp+=rand(250,1500)
				src.DelayIt(300,M,"Nin")
				src.Uses+=1
				M.Gust()
		Whirlwind
			name="Whirlwind"
			icon_state="TornadoTrap"
			Activate(mob/M)
				if(src.Uses<100&&!M.Speedy)
					if(prob(95-src.Uses))
						M<<output("The jutsu failed.","Attack");return
				else if(M.Speedy&&src.Uses<50)
					if(prob(50-src.Uses))
						M<<output("The jutsu failed.","Attack");return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				if(M.TypeLearning=="Fuuton")
					M.exp+=rand(250,1500)
				src.DelayIt(300,M,"Nin")
				src.Uses+=1
				M.Whirlwind()
		AirDash
			name="Air Dash"
			icon_state="Air Dash"
			Activate(mob/M)
				if(src.Uses<100&&!M.Speedy)
					if(prob(95-src.Uses))
						M<<output("The jutsu failed.","Attack");return
				else if(M.Speedy&&src.Uses<50)
					if(prob(50-src.Uses))
						M<<output("The jutsu failed.","Attack");return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				if(M.TypeLearning=="Fuuton")
					M.exp+=rand(250,1500)
				src.DelayIt(60,M,"Nin")
				src.Uses+=1
				M.AirDash()
		AirBall
			name="Air Ball"
			icon_state="KazeDangan"
			Activate(mob/M)
				if(src.Uses<100&&!M.Speedy)
					if(prob(95-src.Uses))
						M<<output("The jutsu failed.","Attack");return
				else if(M.Speedy&&src.Uses<50)
					if(prob(50-src.Uses))
						M<<output("The jutsu failed.","Attack");return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				if(M.TypeLearning=="Fuuton")
					M.exp+=rand(250,1500)
				src.DelayIt(250,M,"Nin")
				src.Uses+=1
				M.FuutonAirBall()*/