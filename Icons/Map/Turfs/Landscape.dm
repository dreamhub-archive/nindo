mob/var/tmp
	Swimming=0
	Resting=0
	CanRest=1
turf
	var
		Spiked=0
	Entered(mob/M)
		if(src.Spiked>0)
			M.DamageProc(25,"Health",M);M.Bloody()
			src.Spiked--
			if(src.Spiked<=0)
				src.Spiked=0;src.overlays-='Icons/Jutsu/DotonTechniques.dmi'
obj
	Landscape
		Smoke_Effects
			icon='Map/Turfs/SmokeEffects.dmi'
			pixel_x=-16
			layer=7
			Geyser
				icon_state="Spray"
				New()
					..()
					spawn()
						while(src)
							sleep(rand(100,1200))
							src.icon_state=""
							sleep(rand(100,600))
							src.icon_state="Spray"
			Steam
				icon_state="Stream"
obj/Nightlight
	icon='Icons/HUD/Nightlight.dmi'
	layer=MOB_LAYER+11
	invisibility=101
	var
		Color
	New()
		..()
		spawn()
			if(Color=="Yellow")
				var/A=src.icon;A+=rgb(255,255,0);src.icon=A
			if(Color=="Blue")
				var/A=src.icon;A+=rgb(0,0,255);src.icon=A
			if(Color=="Red")
				var/A=src.icon;A+=rgb(255,0,0);src.icon=A
			if(Color=="Green")
				var/A=src.icon;A+=rgb(0,255,0);src.icon=A
			while(src)
				if(TimeOfDay=="Night"||TimeOfDay=="Evening")
					src.invisibility=0
				else
					src.invisibility=101
				sleep(rand(600,1200))
turf
	AAADensity
		density=1
	AAAUnDensity
		density=0
	AAATeleporters
	//	invisibility=101
		AAAMap_Teleporters
			var
				AAAWhatDir=""
				Wz=0
			Entered(atom/movable/O)
				if(ismob(O))
					var/mob/M = O
					if(AAAWhatDir=="North")
					//	if(M.dir=="North")
						M.loc=locate(M.x,1,Wz)
					if(AAAWhatDir=="South")
					//	if(M.dir=="South")
						M.loc=locate(M.x,100,Wz)
					if(AAAWhatDir=="East")
					//	if(M.dir=="East")
						M.loc=locate(1,M.y,Wz)
					if(AAAWhatDir=="West")
					//	if(M.dir=="West")
						M.loc=locate(100,M.y,Wz)
		Sound_Village
			var
				ChangeMusic=""
				Wx
				Wy
				Wz
			Entered(atom/movable/O)
				if(ismob(O))
					var/mob/M = O
					if(Wx && Wy && Wz)
						M.loc=locate(Wx, Wy, Wz)
		Leaf_Village
			var
				ChangeMusic=""
				Wx
				Wy
				Wz
			Entered(atom/movable/O)
				if(ismob(O))
					var/mob/M = O
					if(Wx && Wy && Wz)
						M.loc=locate(Wx, Wy, Wz)
		Rock_Village
			var
				ChangeMusic=""
				Wx
				Wy
				Wz
			Entered(atom/movable/O)
				if(ismob(O))
					var/mob/M = O
					if(Wx && Wy && Wz)
						M.loc=locate(Wx, Wy, Wz)
		Rain_Village
			var
				ChangeMusic=""
				Wx
				Wy
				Wz
			Entered(atom/movable/O)
				if(ismob(O))
					var/mob/M = O
					if(Wx && Wy && Wz)
						M.loc=locate(Wx, Wy, Wz)
		Tea_Village
			var
				ChangeMusic=""
				Wx
				Wy
				Wz
			Entered(atom/movable/O)
				if(ismob(O))
					var/mob/M = O
					if(Wx && Wy && Wz)
						M.loc=locate(Wx, Wy, Wz)
		Snow_Village
			var
				ChangeMusic=""
				Wx
				Wy
				Wz
			Entered(atom/movable/O)
				if(ismob(O))
					var/mob/M = O
					if(Wx && Wy && Wz)
						M.loc=locate(Wx, Wy, Wz)
	Landscape
		icon='Map/Turfs/Landscape.dmi'
		Scenary

			Logs
				density=1
				icon_state="Log"
			Webs
				icon_state="Webs"
			Ect
		Cliff
			var/bnorth=0
			var/bsouth=0
			var/beast=0
			var/bwest=0
			var/gnorth=0
			var/gsouth=0
			var/geast=0
			var/gwest=0
			Enter(mob/M)//This one means if you try to enter and one of the cases is true
				if(ismob(M))
					if(src.gnorth==1&&M.dir==NORTH||src.gnorth==1&&M.dir==NORTHWEST||src.gnorth==1&&M.dir==NORTHEAST)
						return
					else if(src.gsouth==1&&M.dir==SOUTH||src.gnorth==1&&M.dir==SOUTHWEST||src.gnorth==1&&M.dir==SOUTHEAST)
						return
					else if(src.beast==1&&M.dir==EAST||src.beast==1&&M.dir==NORTHEAST||src.beast==1&&M.dir==SOUTHEAST)
						return
					else if(src.gwest==1&&M.dir==WEST||src.gwest==1&&M.dir==NORTHWEST||src.gwest==1&&M.dir==SOUTHWEST)
						return

					else
						return..()
				else
					return..()
			Exit(mob/M)//This one means if you try to exit and one of the cases is true
				if(ismob(M))
					if(src.gnorth==1&&M.dir==NORTH||src.gnorth==1&&M.dir==NORTHWEST||src.gnorth==1&&M.dir==NORTHEAST)
						return
					else if(src.gsouth==1&&M.dir==SOUTH||src.gnorth==1&&M.dir==SOUTHWEST||src.gnorth==1&&M.dir==SOUTHEAST)
						return
					else if(src.beast==1&&M.dir==EAST||src.beast==1&&M.dir==NORTHEAST||src.beast==1&&M.dir==SOUTHEAST)
						return
					else if(src.gwest==1&&M.dir==WEST||src.gwest==1&&M.dir==NORTHWEST||src.gwest==1&&M.dir==SOUTHWEST)
						return

					else
						return..()
				else
					return..()
			Dungeon_Cliff
				Cliff
					density=1
					icon='Icons/Map/Turfs/DungeonCliff.dmi'
					icon_state="0"
			Dirt_Cliff
				Cliff
					density=1
					icon_state="Cliff1"
			Stone_Cliff
				Cliff
					density=1
					icon_state="SCliff1"
		Grass
			Entered(mob/M)
				if(ismob(M))
					if(M.client)
						if(!M.ChakraToFeet&&!M.Wind_Step)
							var/A=pick('GrassStep1.wav')
							src.SoundEngine(A,100)
							if(src.icon=='LandscapeSnow.dmi'||src.icon=='LandscapeSnow2.dmi')
								src.overlays+='Footsteps.dmi';src.dir=M.dir
								spawn(50)
									src.overlays-='Footsteps.dmi'
			icon_state="Middle"
		Snow
			Entered(mob/M)
				if(ismob(M))
					if(M.client)
						if(!M.ChakraToFeet&&!M.Wind_Step)
							var/A=pick('SandStep1.wav')
							src.SoundEngine(A,100)
							src.overlays+='Footsteps.dmi';src.dir=M.dir
							spawn(50)
								src.overlays-='Footsteps.dmi'
			icon_state="SnowMiddle"
		Volcano_Terrain
			icon='Lava.dmi'
			Dry_Tile
				icon_state="Dry"
			Lava
				icon_state="Middle"
				Entered(mob/M)
					if(ismob(M))
						M.deathcount=1000
						M.DamageProc(10000000,"Health",M)
						M.Death(M,2)
						sleep(1)
						M.DeathStruggle(M,2)
		Ice
			Entered(mob/M)
				if(ismob(M))
					if(M.client)
						if(!M.ChakraToFeet&&!M.Wind_Step)
							var/A=pick('IceStep1.wav')
							src.SoundEngine(A,100)
			icon_state="Ice"
			Danger_Ice
				Entered(mob/M)
					if(ismob(M))
						if(M.client)
							if(!M.ChakraToFeet)
								if(src.icon_state=="Ice")
									src.icon_state="Ice2"
								else if(src.icon_state=="Ice2")
									src.icon_state="IceHole"
									spawn(100)
									src.icon_state="Ice"
								if(src.icon_state=="IceHole")
									usr<<"You fell into the hole! Immediately falling into a pit of spikes! Your Village had to retrieve you!"
									usr.GotoVillageHospital()
								var/A=pick('IceStep1.wav')
								src.SoundEngine(A,100)

		Dirt
			icon='Map/Turfs/Dirt.dmi'
			icon_state="Middle"
			Entered(mob/M)
				if(ismob(M))
					if(M.client)
						if(!M.ChakraToFeet&&!M.Wind_Step)
							var/A=pick('DirtStep1.wav')
							src.SoundEngine(A,100)
							if(src.icon=='LandscapeSnow.dmi'||src.icon=='LandscapeSnow2.dmi')
								src.overlays+='Footsteps.dmi';src.dir=M.dir
								spawn(50)
									src.overlays-='Footsteps.dmi'
		Stones
			icon='Map/Turfs/Landscape.dmi'
			icon_state="Stones"
			Entered(mob/M)
				if(ismob(M))
					if(M.client)
						if(!M.ChakraToFeet&&!M.Wind_Step)
							var/A=pick('StoneStep1.wav','StoneStep2.wav')
							src.SoundEngine(A,100)
		Water
			icon='Map/Turfs/Water.dmi'
			var
				DeepWater=0
			Click()
				if(usr.WaveImpact)
					var/obj/Jutsu/Elemental/Suiton/WaveImpact/A=new();A.loc=src.loc;A.Owner=usr
					usr.WaveImpact=0
				if(usr.RisingWall)
					var/obj/Jutsu/Elemental/Suiton/SuitonSuijinheki/A=new();A.loc=src.loc;A.Owner=usr
					usr.RisingWall=0
			Enter(mob/M)
				if(ismob(M))
					if(!src.DeepWater)
						if(M.Diving)
							M.Diving=0
							M.layer=4
					return 1
				else return 1
			Entered(mob/M)
				if(ismob(M))
					M.underlays=null
					if(src.DeepWater)
						if(!M.Dive)	M.PPasives_Add("Basic/Swimming_Passives/Dive")
						if(!M.Swimmer)	M.PPasives_Add("Basic/Swimming_Passives/Swimmer")
						if(!M.Expert_Swimmer)	M.PPasives_Add("Basic/Swimming_Passives/Expert_Swimmer")
						if(!M.ChakraToFeet)
							if(!M.Diving)
								M.icon_state="swimming"
							M.Sand_On_Body=0
							var/A=pick('Swim1.wav','Swim2.wav')
							src.SoundEngine(A,100)
							if(!M.Diving)
								if(!M.Expert_Swimmer&&!M.Aquatic)
									M.Stamina-=rand(10,50)
							if(src.icon_state=="Deep Water"&&!M.Aquatic)
								M.Stamina-=rand(100,250)
							if(M.Aquatic==2)
								M.layer=src.layer-1;M.icon_state="";M.Diving=1
							if(M.Stamina<=0&&!M.Aquatic)
								M.layer=src.layer-1
								M.icon_state=""
								M.Diving=1
								if(M.client)
									M.client.screen+=new/obj/HUD/Air
								if(!M.Diving)
									M<<"You fall into the Water."

						else
							var/A=pick('WaterStep1.wav')
							M.Sand_On_Body=0
							src.SoundEngine(A,100)
					else
						if(!M.Wind_Step)
							var/A=pick('WaterStep1.wav')
							src.SoundEngine(A,100)
							M.Sand_On_Body=0
				else return 1
			Exited(mob/M)
				if(ismob(M))
					if(M.icon_state=="swimming")
						M.icon_state=""
					var/Check=0
					if(!Check)
						M.underlays=null
						var/obj/A=new();A.icon='ShadowX3.dmi';A.pixel_y-=1
						M.underlays+=A
				else return 1
		Waterfall
			icon='Map/Turfs/Water.dmi'
			icon_state="Waterfall"

		Sand
			icon_state="Sand"
			Entered(mob/M)
				if(ismob(M))
					if(M.client)
						if(!M.ChakraToFeet&&!M.Wind_Step)
							if(M.Sand_On_Body<100||M.Sand_Limit)
								M.Sand_On_Body++
								if(M.Sand_Pickup)
									M.Sand_On_Body++
							var/A=pick('SandStep1.wav')
							src.SoundEngine(A,100)
							src.overlays+='Footsteps.dmi';src.dir=M.dir
							spawn(50)
								src.overlays-='Footsteps.dmi'
			Seashell
				icon_state="Seashell"
		Desert
			icon_state="Sandd"
			Entered(mob/M)
				if(ismob(M))
					if(M.client)
						if(!M.ChakraToFeet&&!M.Wind_Step)
							if(M.Sand_On_Body<100||M.Sand_Limit)
								M.Sand_On_Body++
								if(M.Sand_Pickup)
									M.Sand_On_Body++
							var/A=pick('SandStep1.wav')
							src.SoundEngine(A,100)
							src.overlays+='Footsteps.dmi';src.dir=M.dir
							spawn(50)
								src.overlays-='Footsteps.dmi'
			Dunes
				icon='Map/Turfs/SandSpecial.dmi'