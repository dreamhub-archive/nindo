obj/Slots
	Skillcards
		Heat_Maintenance
			icon_state="Heat Maintenance"
			Deactivate(mob/M)
				M.Heat_Maintenance=0
				src.TurnedOn=0
				src.DelayIt(300,M)
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses+=1
				M.Heat_Maintenance()
		Firepuff
			icon_state="Firepuff"
			Activate(mob/M)
				M.Firepuff()
				src.Uses+=1
				src.DelayIt(10,M)
		Inferno_Body
			icon_state="Inferno Body"
			Deactivate(mob/M)
				M.InfernoBody=0
				src.TurnedOn=0
				src.DelayIt(300,M)
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses+=1
				M.Inferno_Body()
		Flame_Avatar
			icon_state="Flame Avatar"
			Deactivate(mob/M)
				M.Flame_Avatar=0
				src.TurnedOn=0
				src.DelayIt(300,M)
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses+=1
				M.Flame_Avatar()


		Heat_Kick
			icon_state="Heat Kick"
			Activate(mob/M)
				M.Heat_Kick()
				src.Uses+=1
				src.DelayIt(100,M)
		Flame_Kick
			icon_state="Flame Kick"
			Activate(mob/M)
				M.Flame_Kick()
				src.Uses+=1
				src.DelayIt(300,M)
		Fireball_Kick
			icon_state="Fireball Kick"
			Activate(mob/M)
				M.Fireball_Kick()
				src.Uses+=1
				src.DelayIt(150,M)
		Flameline_Flick
			icon_state="Flameline Flick"
			Activate(mob/M)
				M.Flameline_Flick()
				src.Uses+=1
				src.DelayIt(250,M)
		Ifrit_Foot
			icon_state="Ifrit Foot"
			Activate(mob/M)
				M.Ifrit_Foot()
				src.Uses+=1
				src.DelayIt(400,M)
		Ring_Of_Fire
			icon_state="Ring Of Fire"
			Activate(mob/M)
				M.Ring_Of_Fire()
				src.Uses+=1
				src.DelayIt(100,M)

		Fire_Clone
			icon_state="Fire Clone"
			BunshinAble=0
			Deactivate(mob/M)
				if(M.KBunshinOn)
					M.firing=0;M.KBunshinOn=0;M.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE
					M.client.eye=M;M.controlled=null
			Activate(mob/M)
				if(src.Uses<5000) src.DelayIt(350,M)
				src.Uses+=1
				src.TurnedOn=1
				M.Shadow_Clone_Jutsu("Fire")
		Fire_Flicker_Jutsu
			icon_state="Fire Flicker Jutsu"
			Activate(mob/M)
				if(!M.ChakraToFeet)
					M<<"You must first put Chakra to your Feet.";return
				M.Body_Flicker_Jutsu("Fire")
				if(!M.Speeding)
					src.DelayIt(50,M)
				else
					src.DelayIt(25,M)
				src.Uses+=1

		Smokescreen
			icon_state="Smokescreen"
			Activate(mob/M)
				src.DelayIt(200,M)
				M.Smokescreen()
				src.Uses+=1
		Burning_Ash
			icon_state="Burning Ash"
			Deactivate(mob/M)
				for(var/obj/Jutsu/Elemental/Katon/Smokescreen/D in world)
					if(D.Owner==M&&D.BurningAsh)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.Owner=src
						K.loc=D.loc;K.JutsuLevel=K.Capacity
						K.Capacity=M.Capacity*3;K.Owner=M;K.icon_state="5"
				src.TurnedOn=0
				src.DelayIt(400,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Burning_Ash()

		Fire_Trick
			icon_state="Fire Trick"
			Activate(mob/M)
				src.DelayIt(100,M)
				M.Fire_Trick()
				src.Uses+=1
		Will_O_Wisp
			icon_state="Will O Wisp"
			Activate(mob/M)
				src.DelayIt(300,M)
				src.Uses+=1
				M.Will_O_Wisp()

		Flame_Wall
			icon_state="Flame Wall"
			Activate(mob/M)
				src.DelayIt(300,M)
				M.Flame_Wall()
				src.Uses+=1
		Fire_Blast
			icon_state="Fire Blast"
			Activate(mob/M)
				M.FireBlast()
				src.DelayIt(100,M)
				src.Uses=1

		Fire_Hand
			icon_state="Fire Hand"
			Deactivate(mob/M)
				M.Fire_Hand=0
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses++
				M.Fire_Hand()

		Phoenix_Fire
			icon_state="Phoenix Fire"
			Activate(mob/M)
				src.DelayIt(100,M)
				M.Phoenix_Fire()
				src.Uses++
		Phoenix_Wrath
			icon_state="Phoenix Wrath"
			Activate(mob/M)
				src.DelayIt(600,M)
				M.Phoenix_Wrath()
				src.Uses++
		Phoenix_Subsitution
			icon_state="Phoenix Subsitution"
			Activate(mob/M)
				M.Subsitution_Jutsu("Phoenix")
				src.DelayIt(100,M)
				src.Uses+=1
		Phoenix_Magatama
			icon_state="Phoenix Magatama"
			Activate(mob/M)
				src.DelayIt(250,M)
				M.Phoenix_Magatama()
				src.Uses++



		Fireball_Jutsu
			icon_state="Fireball"
			Activate(mob/M)
				src.DelayIt(100,M)
				M.Fireball_Jutsu()
				src.Uses+=1
		Great_Blazeball
			icon_state="Great Blazeball"
			Activate(mob/M)
				src.DelayIt(300,M)
				M.Great_Blazeball()
				src.Uses+=1
		Great_Fire_Majestic_Annihilation
			icon_state="Great Fire Majestic Annihilation"
			Activate(mob/M)
				src.DelayIt(600,M)
				M.Great_Fire_Majestic_Annihilation()
				src.Uses+=1



		Dragon_Fire
			icon_state="Dragon Fire"
			Activate(mob/M)
				src.DelayIt(300,M)
				M.Dragon_Fire()
				src.Uses+=1
		Fire_Dragon_Bullet
			icon_state="Fire Dragon Bullet"
			Activate(mob/M)
				src.DelayIt(300,M)
				M.Fire_Dragon_Bullet()
				src.Uses+=1
		Fire_Dragon_Flame_Projectile
			icon_state="Fire Dragon"
			Activate(mob/M)
				src.DelayIt(600,M)
				M.Fire_Dragon_Flame_Projectile()
				src.Uses+=1
		Fire_Rocket
			icon_state="Fire Rocket"
			Activate(mob/M)
				src.DelayIt(700,M)
				src.Uses+=1
				M.Fire_Rocket()
		Grand_Dragon_Fire
			icon_state="Grand Dragon Fire"
			Activate(mob/M)
				M.Grand_Dragon_Fire()
				src.DelayIt(300,M)
				src.Uses+=1


		Atomic_Cannon
			icon_state="Atomic Cannon"
			Activate(mob/M)
				M.Atomic_Cannon()
				src.DelayIt(600,M)
				src.Uses+=1