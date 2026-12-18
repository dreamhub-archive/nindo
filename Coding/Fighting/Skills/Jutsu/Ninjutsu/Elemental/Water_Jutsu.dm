mob/var/tmp/KirigakureOn=0
obj/Jutsu/Elemental/Suiton/kriga
	icon = 'mist.dmi'
	icon_state="less"
	layer=999999999999
	luminosity=0
	opacity=1
	mouse_opacity = 2
mob/proc/Kirigakure()
	if(src.firing) // If the mob's firing var is one...
		return
	if(src.inso)
		src<<"Not while in Soutourou!";return

	src.ChakraDrain(5000)
	src.Handseals(1)
	if(src.HandsSlipped) return
	src.KirigakureOn=1
	for(var/turf/T in oview(30))
		var/obj/Jutsu/Elemental/Suiton/kriga/S=new();S.Owner=src;S.loc=T;S.luminosity=0;S.opacity=1
	view()<<"[src] creates a shroud of mist!"
	while(src.KirigakureOn&&src.icon_state=="handseal")
		src.icon_state="handseal"
		src.ChakraDrain(2000)
		if(src.Chakra<src.Max_Chakra*0.01)
			src.KirigakureOn=0
		sleep(10)
	src<<"You release the mist."
	for(var/obj/Jutsu/Elemental/Suiton/kriga/S2 in world)
		if(S2.Owner==src)
			del(S2)
///////////////////////////////////////////////////////
//Kiriame No Jutsu..Redone
//////////////////////////
mob/var/tmp/KiriameOn=0
obj/Jutsu/Elemental/Suiton/Kiriame
	icon = 'Weather.dmi'
	icon_state = "Rain"
	layer = FLY_LAYER+3
	mouse_opacity = 0
mob/proc/Kiriame()
	if(src.firing) // If the mob's firing var is one...
		return
	if(src.inso)
		src<<"Not while in Soutourou!";return

	src.ChakraDrain(5000)
	src.Handseals(1)
	if(src.HandsSlipped) return
	for(var/turf/T in oview(20))
		var/obj/Jutsu/Elemental/Suiton/Kiriame/S=new();S.Owner=src;S.loc=T
	view()<<"[src] creates a draining rain!"
	src.KiriameOn=1
	while(src.KiriameOn&&src.icon_state=="handseal")
		src.icon_state="handseal"
		src.ChakraDrain(7500)
		if(src.Chakra<src.Max_Chakra*0.01)
			src.KiriameOn=0
		sleep(10)
	src<<"You release the Rain."
	for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in world)
		if(S2.Owner==src)
			del(S2)
mob/var/tmp
	StruggleAgainstSyrup=0
mob/proc/SyrupCatcher(SyrupOnYou=0)
	if(src.FrozenBind=="Syrup")
		src<<"Press space rapidly to break out!"
		while(src&&src.FrozenBind=="Syrup"&&src.Struggle<src.StruggleAgainstSyrup)
			if(SyrupOnYou)
				src.overlays-='Icons/Jutsu/Syrup.dmi';src.overlays+='Icons/Jutsu/Syrup.dmi'
			src.FrozenBind="Syrup"
			sleep(10)
	src<<"You broke out of the Syrup!";src.StruggleAgainstSyrup=0;src.FrozenBind=""
	src.overlays-='Icons/Jutsu/Syrup.dmi'
	if(!src.knockedout)
		src.Struggle=0
obj/wateredges
	icon = 'Water.dmi'
	layer = TURF_LAYER+1
	density = 0
	New()
		..()
		spawn(600)
			del(src)
	a
		icon_state = "Shore1"
		pixel_y = 32
	b
		icon_state = "Shore3"
		pixel_x = -32
	c
		icon_state = "Shore4"
		pixel_x = 32
	d
		icon_state = "Shore2"
		pixel_y = -32
	e
		icon_state = "Shore5"
		pixel_x = -32;pixel_y = 32
	f
		icon_state = "Shore6"
		pixel_x = 32;pixel_y = 32
	g
		icon_state = "Shore8"
		pixel_x = 32;pixel_y = -32
	h
		icon_state = "Shore7"
		pixel_x = -32;pixel_y = -32
obj/Jutsu/Elemental/Suiton
	icon='Icons/Jutsu/SuitonTechniques.dmi'
	Element="Suiton"
	var
		Electrocuted=0
	WaterfallOverlay
		icon='Icons/Map/Turfs/Water.dmi'
		icon_state="4"
		layer=MOB_LAYER+2
		dir=NORTH
		var
			prestep=0
			laststep=0
		New()
			..()
			overlays+=/obj/Jutsu/Elemental/Suiton/WaterfallOverlay/A;overlays+=/obj/Jutsu/Elemental/Suiton/WaterfallOverlay/B
			spawn()
				while(src)
					sleep(1)
					src.SoundEngine('SFX/WaterSFX.wav',100)
			spawn(30)
				del(src)
		A
			icon_state="2";pixel_x = 32
		B
			icon_state="3";pixel_x = -32
	Owater
		icon = 'Icons/Map/Turfs/Water.dmi'
		icon_state="water2"
		layer = TURF_LAYER
		density=0
		Click()
			if(usr.WaveImpact)
				var/obj/Jutsu/Elemental/Suiton/WaveImpact/A=new();A.loc=src.loc;A.Owner=usr
				usr.WaveImpact=0
			if(usr.RisingWall)
				var/obj/Jutsu/Elemental/Suiton/SuitonSuijinheki/A=new();A.loc=src.loc;A.Owner=usr
				usr.RisingWall=0
		New()
			..()
			src.overlays+=/obj/wateredges/a;src.overlays+=/obj/wateredges/b;src.overlays+=/obj/wateredges/c;src.overlays+=/obj/wateredges/d;src.overlays+=/obj/wateredges/e;src.overlays+=/obj/wateredges/f;src.overlays+=/obj/wateredges/g;src.overlays+=/obj/wateredges/h
			spawn(600)
				del(src)
	WaveImpact
		icon_state="Wave Impact"
		density=1
		layer=5
		New()
			..()
			spawn(2)
				for(var/mob/M in src.loc)
					var/damage=rand(250,850)/M.Endurance
					M.DamageProc(damage,"Stamina",src.Owner)
				for(var/mob/M in oview(1,src))
					spawn() M.HitBack(6,rand(1,8))
			spawn(5)
				del(src)
		Del()
			src.CreateBubbles("Light")
			..()
	SuitonSuijinheki
		density=1
		layer=MOB_LAYER+1
		New()
			..()
			spawn(600)
				del(src)
		Del()
			src.CreateBubbles("Light")
			..()
		Part1 icon_state="1"
		Part2 icon_state="2"
		Part3 icon_state="3"
	StickySyrup
		icon='Icons/Jutsu/Syrup.dmi'
		icon_state=""
		density=0
		layer=TURF_LAYER
		var/CatchTime=1
		var/Counted=0
		New()
			..()
			spawn()
				var/mob/O=src.Owner
				while(src)
					for(var/mob/M in src.loc)
						if(M.knockedout)
							return
						if(M.Mogu)
							M.Stun+=10
							if(M.Stun>10)
								M.Stun=10
							M.DamageProc(50,"Health",O)
						if(!M.Mogu&&!M.knockedout&&!M.ChakraToFeet)
							M.Sprinting=0;M.FrozenBind="Syrup";M.StruggleAgainstSyrup=100;M<<"You've been captured by Syrup! Press Space rapidly to struggle out of it!"
							M.SyrupCatcher()
					sleep(10)
					if(!src.Counted)
						var/Count=0
						for(var/mob/M in oview(3,src))
							if(M.FrozenBind=="Syrup")
								Count++
						if(Count>=2)
							O.AwardMedal("Waffles")
						Counted=1
			spawn(300)
				del(src)
		Del()
			for(var/mob/M in src.loc)
				if(M.FrozenBind=="Syrup")
					M.FrozenBind=""
			..()
	SyrupBall
		icon='Icons/Jutsu/Syrup.dmi'
		icon_state="Syrup Ball"
		density=1
		New()
			..()
			spawn(50)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(!M.Mogu&&!M.knockedout&&!M.ChakraToFeet&&!M.knockedout)
					M.Sprinting=0;M.FrozenBind="Syrup";M.StruggleAgainstSyrup=100
					spawn() M.SyrupCatcher(1)
					M<<"You've been captured by Syrup! Press Space rapidly to struggle out of it!"
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				var/obj/Jutsu/Elemental/Suiton/Owater/Z=new();Z.loc=src.loc;Z.JutsuLevel=src.JutsuLevel
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			src.CreateBubbles("Light")
			src.CreateBubbles("Light")
			..()
	SyrupWave
		icon='Icons/Jutsu/Syrup.dmi'
		icon_state="Wave"
		density=0
		layer=TURF_LAYER
		var/Edge=0
		var/FirstTile=0
		New()
			..()
			spawn(6)
				del(src)
		Del()
			var/obj/Jutsu/Elemental/Suiton/StickySyrup/L=new()
			L.loc=src.loc;L.Owner=src.Owner
			if(src.dir==NORTH) L.icon_state="[src.Edge-6]"
			if(src.dir==SOUTH) L.icon_state="[src.Edge+6]"
			if(src.dir==WEST) L.icon_state="[src.Edge-2]"
			if(src.dir==EAST) L.icon_state="[src.Edge+2]"
			..()
		Move()
			var/obj/Jutsu/Elemental/Suiton/StickySyrup/L=new()
			L.loc=src.loc;L.Owner=src.Owner
			if(src.dir==NORTH)
				if(!src.FirstTile)
					src.FirstTile=1;L.icon_state="[src.Edge]"
				else
					L.icon_state="[src.Edge-3]"
			if(src.dir==SOUTH)
				if(!src.FirstTile)
					src.FirstTile=1;L.icon_state="[src.Edge]"
				else
					L.icon_state="[src.Edge+3]"
			if(src.dir==WEST)
				if(!src.FirstTile)
					src.FirstTile=1;L.icon_state="[src.Edge]"
				else
					L.icon_state="[src.Edge-1]"
			if(src.dir==EAST)
				if(!src.FirstTile)
					src.FirstTile=1;L.icon_state="[src.Edge]"
				else
					L.icon_state="[src.Edge+1]"
			..()
	Mizurappa
		icon_state = "MizuRappaHead"
		density=1
		layer=MOB_LAYER+1
		var
			steps=0
			Wall=0
			Capacity=10
			prestep=0
			turf/laststep
		New()
			..()
			spawn(50)
				del(src)
		Move()
			if(src.Wall)
				steps++
				if(steps>0)
					src.icon_state="MizuRappaWall"
					walk(src,0)
			var/turf/old_loc=src.loc
			..()
			var/obj/Jutsu/Elemental/Suiton/MizurappaTrail/L=new();L.loc=old_loc;L.dir=src.dir;L.Owner=src.Owner
			if(!src.Wall)
				var/obj/Jutsu/Elemental/Suiton/Owater/A=new();A.loc=old_loc;A.JutsuLevel=src.JutsuLevel
		Bump(A)
			..()
			if(!src.Wall)
				if(ismob(A))

					var/mob/M=A;var/mob/O=src.Owner;var/damage=O.Capacity*rand(200,300)
					damage=round(damage)
					if(M.Flame_Avatar)
						M.Flame_Avatar=0
					if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
					if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
					if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
					if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
					if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8
					damage=damage/M.Endurance
					if(M.Water_Refreshmant)
						damage=damage/10
					M.DamageProc(damage,"Stamina",O)
					if(M.RaiArmor)
						M.Stun+=10;M.DamageProc(500,"Health",O)
					M.HitBack(3,src.dir)
					del(src)
				if(istype(A,/turf/))
					var/turf/T = A
					if(T.density)
						del(src)
				if(istype(A,/obj/))
					del(src)
		Del()
			for(var/obj/Jutsu/Elemental/Suiton/MizurappaTrail/A in world)
				if(A.Owner==src.Owner)
					del(A)
			src.CreateBubbles("Light")
			..()
	MizurappaTrail
		icon_state = "MizuRappaTrail"
		density=0
		layer=MOB_LAYER+1
		New()
			..()
			spawn(50) del(src)
		Del()
			src.CreateBubbles("Light")
			..()
	Suiryedan
		icon_state = "SuiryuudanHead"
		density = 1
		layer = MOB_LAYER+1
		var
			Capacity=10
			prestep=0
			laststep=0
		New()
			..()
			spawn(100)
				del(src)
		Move()
			src.prestep = src.loc
			..()
			var/obj/Jutsu/Elemental/Suiton/SuiryedanTrail/L=new();L.loc = src.prestep;L.dir = src.dir;L.Owner = src.Owner
			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				var/obj/Jutsu/Elemental/Suiton/Owater/Z=new()
				if(M.Kaiten||M.sphere)
					del(src)
				if(M.Flame_Avatar)
					M.Flame_Avatar=0
				if(M.PaperStyleDance)
					M.PaperStyleDance=0
				var/damage=round(src.Capacity*rand(250,505))
				var/mob/O=src.Owner
				damage=round(damage)
				if(M.Flame_Avatar)
					M.Flame_Avatar=0
				if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
				if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
				if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
				if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
				if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8
				Z.loc=src.loc;Z.JutsuLevel=src.JutsuLevel
				damage=damage/(M.Endurance)
				if(damage>2000)
					damage=2000
				if(M.Water_Refreshmant)
					damage=damage/10
				M.DamageProc(damage,"Stamina",O)
				view(M)<<output("[M] was hit by the Water Dragon!([damage])", "Attack")

				if(M.RaiArmor)
					M.Stun+=10
					M.DamageProc(500,"Health",src)
				for(var/obj/Jutsu/Elemental/Suiton/SuiryedanTrail/S in world)
					if(S.Owner == src.Owner)
						del(S)
				del(src)
			if(istype(A,/obj/Jutsu/Elemental/Suiton/SuiryedanTrail/))
				var/obj/Jutsu/Elemental/Suiton/SuiryedanTrail/B = A
				src.loc=B.loc
			if(istype(A,/turf/))
				del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			var/mob/O=src.Owner
			for(var/turf/T in getcircle(src,1))
				var/obj/Jutsu/Elemental/Suiton/Owater/Z = new /obj/Jutsu/Elemental/Suiton/Owater
				Z.loc=T
				Z.Owner=src.Owner;Z.JutsuLevel=src.JutsuLevel
			O.TatsumakiOn=0;O.firing=0
			O.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;O.client.eye=O;O.controlled=null
			for(var/obj/Jutsu/Elemental/Suiton/SuiryedanTrail/A in world)
				if(A.Owner==src.Owner)
					del(A)
			if(O.Shibari)
				for(var/obj/Nara/Shibari/K in world)
					if(K.Owner==O)
						O.controlled=K
						O.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE
						O.client.eye=K
			src.CreateBubbles("Light")
			..()
	SuiryedanTrail
		icon_state = "SuiryuudanBody"
		Element="Suiton"
		density=1
		layer = MOB_LAYER+1
		New()
			..()
			spawn(100)
				del(src)
		Del()
			src.CreateBubbles("Light")
			..()
	SharkA
		icon='Icons/Jutsu/Suikoudan.dmi';icon_state="-1,0";pixel_x = -32
	SharkB
		icon='Icons/Jutsu/Suikoudan.dmi';icon_state="1,0";pixel_x = 32
	SharkC
		icon='Icons/Jutsu/Suikoudan.dmi';icon_state="-1,-1";pixel_x = -32;pixel_y = -32
	SharkD
		icon='Icons/Jutsu/Suikoudan.dmi';icon_state="0,-1";pixel_y = -32
	SharkE
		icon='Icons/Jutsu/Suikoudan.dmi';icon_state="1,-1";pixel_x = 32;pixel_y = -32
	SharkF
		icon='Icons/Jutsu/Suikoudan.dmi';icon_state="-1,1";pixel_x = -32;pixel_y = 32
	SharkG
		icon='Icons/Jutsu/Suikoudan.dmi';icon_state="0,1";pixel_y = 32
	SharkH
		icon='Icons/Jutsu/Suikoudan.dmi';icon_state="1,1";pixel_x = 32;pixel_y = 32
	SuitonSuikoudan
		icon = 'Icons/Jutsu/Suikoudan.dmi'
		icon_state="0,0"
		density = 1
		layer = MOB_LAYER+1
		var
			Diving=0
			Capacity=10
			prestep=0
			laststep=0
		New()
			..()
			spawn()
				overlays+=/obj/Jutsu/Elemental/Suiton/SharkA;overlays+=/obj/Jutsu/Elemental/Suiton/SharkB;overlays+=/obj/Jutsu/Elemental/Suiton/SharkC;overlays+=/obj/Jutsu/Elemental/Suiton/SharkD;overlays+=/obj/Jutsu/Elemental/Suiton/SharkE;overlays+=/obj/Jutsu/Elemental/Suiton/SharkF;overlays+=/obj/Jutsu/Elemental/Suiton/SharkG;overlays+=/obj/Jutsu/Elemental/Suiton/SharkH;
				..()
			spawn(60)
				del(src)
		Move()
			src.prestep = src.loc
			var/InWater=0
			for(var/obj/Jutsu/Elemental/Suiton/Owater/A in src.loc)
				InWater=1
			if(src.Diving)
				for(var/turf/Landscape/Water/A in src.loc)
					InWater=1
			else
				for(var/turf/Landscape/Water/A in oview(3,src))
					InWater=1
			var/mob/O=src.Owner
			var/Probability=100
			if(O.WaterSpawn&&!src.Diving)
				Probability=50

			if(!InWater)
				if(prob(Probability))
					del(src)
			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(src.Diving)
					if(!M.Diving)
						src.loc=M.loc;return
				var/obj/Jutsu/Elemental/Suiton/Owater/Z=new()
				Z.loc=M.loc;Z.JutsuLevel=src.JutsuLevel
				if(M.Kaiten||M.sphere)
					del(src)
					return
				var/mob/O = src.Owner
				if(M.PaperStyleDance)
					M.PaperStyleDance=0
				var/damage=src.Capacity*rand(150,340)
				if(M.Flame_Avatar)
					M.Flame_Avatar=0
				if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
				if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
				if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
				if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
				if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8

				if(src.icon_state=="FeedingShark")
					damage=damage/100

				Z.loc=src.loc;Z.JutsuLevel=src.JutsuLevel
				damage=damage/(M.Endurance/1.5)
				if(M.Water_Refreshmant)
					damage=damage/10
				if(damage>3000)
					damage=3000
				M.DamageProc(damage,"Stamina",O)
				if(M.RaiArmor)
					M.Stun+=10
					M.DamageProc(500,"Health",O)
				view(M)<<output("[M] was hit by the Water Shark!([damage])", "Attack")
				if(src.icon_state=="FeedingShark")
					spawn() M.Bloody();M.Bloody()
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				var/obj/Jutsu/Elemental/Suiton/Owater/Z=new();Z.loc=src.loc;Z.JutsuLevel=src.JutsuLevel
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				var/obj/T=A
				if(src.icon_state=="FeedingShark"&&T.icon_state=="FeedingShark")
					..()
				else
					del(src)
		Del()
			src.CreateBubbles("Light")
			src.CreateBubbles("Light")
			..()
	Teppoudama
		icon_state = "water bullet"
		density=1
		layer=MOB_LAYER+1
		var
			Capacity=10
			prestep=0
			laststep=0
		New()
			..()
			spawn(80) del(src)
		Move()
			src.CreateBubbles("Medium")
			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				var/damage=O.Capacity*rand(200,300)
				damage=round(damage)
				if(M.Flame_Avatar)
					M.Flame_Avatar=0
				if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
				if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
				if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
				if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
				if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8
				damage=damage/M.Endurance
				if(M.Water_Refreshmant)
					damage=damage/10
				if(M.PaperStyleDance)
					M.PaperStyleDance=0
				M.DamageProc(damage,"Stamina",O)
				if(M.RaiArmor)
					M.Stun+=10;M.DamageProc(500,"Health",O)
				M.HitBack(3,src.dir)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			for(var/turf/T in getcircle(src,1))
				var/obj/Jutsu/Elemental/Suiton/Owater/A=new();A.loc=T;A.JutsuLevel=src.JutsuLevel
			for(var/mob/M in oview(src,2))
				M.DamageProc(src.Capacity*1.5,"Stamina",src.Owner);M.HitBack(3,get_dir(src,M))
			src.CreateBubbles("Strong")
			..()
	Suigadan
		Element="Suiton"
		icon_state = "Suigadan"
		density = 0
		layer = MOB_LAYER+1
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					src.SoundEngine('SFX/WaterSFX.wav',100)
					sleep(2)
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner;var/damage=M.Max_Vitality*0.35

						if(M.Flame_Avatar)
							M.Flame_Avatar=0
						if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
						if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
						if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
						if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
						if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8
						view(M)<<output("<font color=light blue>[M] has been hit by the spikes of water for [damage] damage!</font>","Attack")

						if(M.Water_Refreshmant)
							damage=damage/10
						if(M.PaperStyleDance)
							M.PaperStyleDance=0
						M.DamageProc(damage,"Health",O)
						spawn()M.Bloody();M.Bloody();M.Bloody();M.Bloody();viewers()<<sound('SFX/Slice.wav',0,0,1)
						M.Stun+=10
						if(M.RaiArmor)
							M.Stun+=10;M.DamageProc(500,"Health",O)
			spawn(5)
				del(src)
	DaiWater
		var
			Capacity=10
			prestep=0
			laststep=0
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					src.SoundEngine('SFX/WaterSFX.wav',100)
					sleep(1)
					for(var/mob/M in src.loc)
						if(M.UsingDomu||M.Mogu)
							return
						var/mob/O=src.Owner;var/damage=src.Capacity
						damage=round(damage*rand(85,150))
						if(M.Flame_Avatar)
							M.Flame_Avatar=0
						if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
						if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
						if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
						if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
						if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8
						damage=damage/M.Endurance
						if(M.Water_Refreshmant)
							damage=damage/1010
						if(M.PaperStyleDance)
							M.PaperStyleDance=0
						view(M)<<output("<font color=#8088FF>[M] has been hit by the Daibakufu for [damage] damage!</font>","Attack");M.DamageProc(damage,"Stamina",O)
						if(M.RaiArmor)
							M.Stun+=10;M.DamageProc(500,"Health",O)
						step(M,src.dir)
					sleep(10)
			spawn(100)
				del(src)
		Bump(A)
			..()
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
		AA
			Element="Suiton"
			icon_state = "l2"
			density = 0
			layer = FLY_LAYER+1
			Move()
				src.laststep=src.loc
				..()
				var/obj/Jutsu/Elemental/Suiton/Owater/P=new();P.loc=src.laststep;P.Owner=src.Owner;P.JutsuLevel=src.JutsuLevel;var/obj/Jutsu/Elemental/Suiton/DaiWater/Dai1T/L=new();L.loc = src.laststep;L.dir = src.dir;L.Owner=src.Owner;L.Capacity=src.Capacity;L.JutsuLevel=src.JutsuLevel
		Dai1T
			Element="Suiton"
			icon_state = "l1"
			layer = MOB_LAYER+1
			density = 0
			New()
				..()
				spawn()
					while(src)
						sleep(1)
						src.SoundEngine('SFX/WaterSFX.wav',100)
						sleep(1)
						for(var/mob/M in src.loc)
							if(M.UsingDomu||M.Mogu)
								return
							var/mob/O=src.Owner;var/damage=src.Capacity;damage=round(damage*rand(85,150))
							damage=damage/M.Endurance

							if(M.Flame_Avatar)
								M.Flame_Avatar=0
							if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
							if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
							if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
							if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
							if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8

							view(M)<<output("<font color=light blue>[M] has been hit by the Wave of water for [damage] damage!</font>","Attack")

							if(M.Water_Refreshmant)
								damage=damage/1010
							if(M.PaperStyleDance)
								M.PaperStyleDance=0
							M.DamageProc(damage,"Stamina",O)
							if(M.RaiArmor)
								M.Stun+=10;M.DamageProc(500,"Health",O)
							step(M,src.dir)
						sleep(10)
				spawn(100)
					del(src)
		BB
			Element="Suiton"
			icon_state = "m2"
			density = 0
			layer = FLY_LAYER+1
			Move()
				src.laststep=src.loc
				..()
				var/obj/Jutsu/Elemental/Suiton/Owater/P=new();P.loc=src.laststep;P.Owner=src.Owner;P.JutsuLevel=src.JutsuLevel;var/obj/Jutsu/Elemental/Suiton/DaiWater/Dai2T/L=new();L.loc = src.laststep;L.dir = src.dir;L.Owner=src.Owner;L.Capacity=src.Capacity;L.JutsuLevel=src.JutsuLevel
		Dai2T
			Element="Suiton"
			icon_state = "m1"
			density = 0
			layer = MOB_LAYER+1
			New()
				..()
				spawn()
					while(src)
						sleep(1)
						src.SoundEngine('SFX/WaterSFX.wav',100)
						sleep(1)
						for(var/mob/M in src.loc)
							if(M.UsingDomu||M.Mogu)
								return
							var/mob/O=src.Owner;var/damage=src.Capacity;damage=round(damage*rand(85,150))
							damage=damage/M.Endurance

							if(M.Flame_Avatar)
								M.Flame_Avatar=0
							if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
							if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
							if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
							if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
							if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8

							view(M)<<output("<font color=#8088FF>[M] has been hit by the Wave of Water for [damage] damage!</font>","Attack")

							if(M.Water_Refreshmant)
								damage=damage/10
							if(M.PaperStyleDance)
								M.PaperStyleDance=0
							M.DamageProc(damage,"Stamina",O)
							if(M.RaiArmor)
								M.Stun+=10;M.DamageProc(500,"Health",O)
							step(M,src.dir)
						sleep(10)
				spawn(100)
					del(src)
		CC
			Element="Suiton"
			icon_state = "r2"
			density = 0
			layer = FLY_LAYER+1
			Move()
				src.laststep=src.loc
				..()
				var/obj/Jutsu/Elemental/Suiton/Owater/P=new();P.loc=src.laststep;P.Owner=src.Owner;P.JutsuLevel=src.JutsuLevel;var/obj/Jutsu/Elemental/Suiton/DaiWater/Dai3T/L=new();L.loc = src.laststep;L.dir = src.dir;L.Owner=src.Owner;L.Capacity=src.Capacity;L.JutsuLevel=src.JutsuLevel
		Dai3T
			Element="Suiton"
			icon_state = "r1"
			density = 0
			layer = MOB_LAYER+1
			New()
				..()
				spawn()
					while(src)
						sleep(1)
						src.SoundEngine('SFX/WaterSFX.wav',100)
						sleep(1)
						for(var/mob/M in src.loc)
							if(M.UsingDomu||M.Mogu)
								return
							var/mob/O=src.Owner;var/damage=src.Capacity;damage=round(damage*rand(85,150))

							if(M.Flame_Avatar)
								M.Flame_Avatar=0
							if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
							if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
							if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
							if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
							if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8

							damage=damage/M.Endurance
							view(M)<<output("<font color=light blue>[M] has been hit by the Wave of Water for [damage] damage!</font>","Attack")
							if(M.Water_Refreshmant)
								damage=damage/10
							if(M.PaperStyleDance)
								M.PaperStyleDance=0
							M.DamageProc(damage,"Stamina",O)
							if(M.RaiArmor)
								M.Stun+=10;M.DamageProc(500,"Health",O)
							step(M,src.dir)
						sleep(10)
				spawn(100)
					del(src)
	WaterWave
		icon_state = "SuitonWave"
		density=1
		glide_size = 32
		layer = MOB_LAYER+1
		var
			Capacity=10
			prestep=0
			laststep=0
		New()
			..()
			spawn(200)
				del(src)
		Move()
			src.laststep=src.loc
			..()
			var/obj/Jutsu/Elemental/Suiton/Owater/L=new();L.JutsuLevel=src.JutsuLevel
			if(src.loc!=src.laststep)
				L.loc = src.laststep

			src.CreateBubbles("Light")
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				var/mob/O=src.Owner
				if(M==O)
					return
				var/damage=src.Capacity
				damage=round(damage*rand(450,850))
				damage=damage/(M.Endurance/2)


				if(M.Flame_Avatar)
					M.Flame_Avatar=0
				if(O.Water_Pressure_Level_One) damage=damage+damage*0.05
				if(O.Water_Pressure_Level_Two) damage=damage+damage*0.1
				if(O.Water_Pressure_Level_Three) damage=damage+damage*0.2
				if(O.Water_Pressure_Level_Four) damage=damage+damage*0.4
				if(O.Water_Pressure_Level_Five) damage=damage+damage*0.8

				view(M)<<output("<font color=#8088FF>[M] has been hit by the Wave of Water for [damage] damage!</font>","Attack")
				if(M.Water_Refreshmant)
					damage=damage/10
				if(M.PaperStyleDance)
					M.PaperStyleDance=0
				M.DamageProc(damage,"Stamina",O)
				if(M.RaiArmor)
					M.Stun+=10;M.DamageProc(500,"Health",O)
				src.loc=M.loc
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				var/obj/M = A
				if(M.density)
					del(src)
		Del()
			src.CreateBubbles("Medium")
			..()
mob/proc
	WaterCheck()
		var/turf/W = src.loc	//Makes the turf you're standing on a variable, to more easilly check everything. Easier on the code.
		if(istype(W,/turf/Landscape/Water)) return 1
		for(var/obj/Jutsu/Elemental/Suiton/Owater/O in W)
			return 2
		return 0


mob/var/tmp
	Water_Sight=0
	WaveImpact=0
	RisingWall=0
mob/proc
	Poseidon_Anger()
		src.ChakraDrain(25000)
		src.Handseals(35,"Suiton")
		if(src.HandsSlipped) return
		src<<"You release your Chakra to cause the waters to react, causing a tremor in nearby water!"
		for(var/mob/M in oview((4+src.Anger_Tremor),src))
			for(var/turf/T in M.loc)
				if(T.icon=='Icons/Map/Turfs/Water.dmi')
					M<<"The water around you pushes you with force!"
					M.HitBack(3,rand(1,8))
					if(M.Diving)
						M<<"You were pushed out of the water!"
						M.SoundEngine('Surface.wav',100);M.icon_state="swimming";M.layer=4;M.Diving=0

						M.Stamina-=(rand(50,100)*(src.Force_Of_Poseidon+1))
	Bubble()
		src.ChakraDrain(5000)
		src.Handseals(25,"Suiton")
		if(src.HandsSlipped) return
		if(src.WaterCheck())
			if(!src.ButterflyDance)
				for(var/mob/M in range(15,src))
					if(M&&src==M.target)
						M.target=null
						if(M&&M.client)
							for(var/image/x in M.client.images)
								if(x.icon=='target1.dmi'&&x.icon_state!="Number2")
									del(x)
			src.CreateBubbles("Da Heavy")

		else
			src<<"You have to be standing on Water!";return
	Wave_Impact()
		src.ChakraDrain(8000)
		src.Handseals(15,"Suiton")
		if(src.HandsSlipped) return
		src.WaveImpact=1
		src<<"Click a spot and a torrent of Water will arise from there, as long as it's Water!"

	Suigadan()
		var/mob/M = src.target
		src.ChakraDrain(15000)
		src.Handseals(15,"Suiton")
		if(src.HandsSlipped) return
		if(src.WaterCheck())
			var/obj/Jutsu/Elemental/Suiton/Suigadan/A=new();A.loc=M.loc;A.Owner=src;A.JutsuLevel=src.Capacity
		else
			src<<"[M] need's to be on water!"
	Rising_Water_Wall()
		src.ChakraDrain(8000)
		src.Handseals(15,"Suiton")
		if(src.HandsSlipped) return
		src.RisingWall=1
		src<<"Click a spot and a Wall of Water will arise from there, as long as it's Water!"

//Dragons
	SuiryuudanZ()
		src.Handseals(40,"Suiton")
		if(src.HandsSlipped) return
		if(src.WaterCheck()||src.WaterSpawn)
			src.ChakraDrain(10000)
			src.icon_state="handseal"
			src.Frozen=1;src.firing=1;spawn(30)
				src.Frozen=0;src.firing=0;src.icon_state=""
			var/obj/Jutsu/Elemental/Suiton/Suiryedan/K=new();K.loc=src.loc;K.Capacity=src.Capacity;K.JutsuLevel=src.Capacity;K.name="[src]";K.Owner=src;K.Move_Delay=1
			src.controlled=K;src.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE;src.client.eye=K
			if(src.target)
				var/mob/M=src.target;walk_towards(K,M)
		else
			usr<<"You need to be on water!";return
	Great_Waterfall()
		src.ChakraDrain(30000)
		src.Handseals(35,"Suiton")
		if(src.HandsSlipped) return
		if(src.WaterCheck())
			sleep(1)
			src.icon_state="handseal"
			src.Stun=999
			src.firing=1
			spawn(21)
				src.Stun=0;src.firing=0;src.icon_state=""
			var/obj/Jutsu/Elemental/Suiton/WaterfallOverlay/AX=new();AX.loc=src.loc;sleep(30)
			src.CreateBubbles("Strong")
			del(AX)
			var/obj/Jutsu/Elemental/Suiton/DaiWater/AA/A=new();var/obj/Jutsu/Elemental/Suiton/DaiWater/BB/B=new();var/obj/Jutsu/Elemental/Suiton/DaiWater/CC/C=new()
			if(src.dir==SOUTH)
				A.Owner=src;A.loc=locate(src.x-1,src.y-1,src.z);A.Capacity=src.Capacity*1.3;A.dir=src.dir;A.Move_Delay=0.5;walk(A,src.dir);A.JutsuLevel=src.Capacity;B.Owner=src;B.loc=locate(src.x,src.y-1,src.z);B.Capacity=src.Capacity;B.dir=src.dir;B.Move_Delay=1.2;walk(B,src.dir);B.JutsuLevel=src.Capacity;C.Owner=src;C.loc=locate(src.x+1,src.y-1,src.z);C.Capacity=src.Capacity;C.dir=src.dir;C.Move_Delay=1.2;walk(C,src.dir);C.JutsuLevel=src.Capacity
			if(src.dir==NORTH)
				A.Owner=src;A.loc=locate(src.x-1,src.y+1,usr.z);A.Capacity=src.Capacity*1.3;A.dir=src.dir;A.Move_Delay=0.5;walk(A,src.dir);A.JutsuLevel=src.Capacity;B.Owner=src;B.loc = locate(src.x,src.y+1,src.z);B.Capacity=src.Capacity;B.dir=src.dir;B.Move_Delay=1.2;walk(B,src.dir);B.JutsuLevel=src.Capacity;C.Owner=src;C.loc=locate(src.x+1,src.y+1,src.z);C.Capacity=src.Capacity;C.dir=src.dir;C.Move_Delay=1.2;walk(C,src.dir);C.JutsuLevel=src.Capacity
			if(src.dir==EAST)
				A.Owner=src;A.loc=locate(src.x+1,src.y+1,src.z);A.Capacity=src.Capacity*1.3;A.dir=src.dir;A.Move_Delay=0.5;walk(A,src.dir);A.JutsuLevel=src.Capacity;B.Owner=src;B.loc=locate(src.x+1,src.y,src.z);B.Capacity=src.Capacity;B.dir=src.dir;B.Move_Delay=1.2;walk(B,src.dir);B.JutsuLevel=src.Capacity;C.Owner=src;C.loc=locate(src.x+1,src.y-1,src.z);C.Capacity=src.Capacity;C.dir=src.dir;C.Move_Delay=1.2;walk(C,src.dir);C.JutsuLevel=src.Capacity
			if(src.dir==WEST)
				A.Owner=src;A.loc=locate(src.x-1,src.y+1,src.z);A.Capacity=src.Capacity*1.3;A.dir=src.dir;A.Move_Delay=0.5;walk(A,src.dir);A.JutsuLevel=src.Capacity;B.Owner=src;B.loc=locate(src.x-1,src.y,src.z);B.Capacity=src.Capacity;B.dir=src.dir;B.Move_Delay=1.2;walk(B,src.dir);B.JutsuLevel=src.Capacity;C.Owner=src;C.loc=locate(src.x-1,src.y-1,src.z);C.Capacity=src.Capacity;C.dir=src.dir;C.Move_Delay=1.2;walk(C,src.dir);C.JutsuLevel=src.Capacity

		else if(src.WaterSpawn)
			sleep(1)
			src.icon_state="handseal";src.Stun=999;src.firing=1
			spawn(25)
				src.Stun=0;
				src.firing=0;
				src.icon_state=""
			var/obj/Jutsu/Elemental/Suiton/WaterfallOverlay/AX=new();AX.loc=src.loc;sleep(30);src.CreateBubbles("Strong");del(AX)
			var/obj/Jutsu/Elemental/Suiton/DaiWater/AA/A=new();var/obj/Jutsu/Elemental/Suiton/DaiWater/BB/B=new();var/obj/Jutsu/Elemental/Suiton/DaiWater/CC/C=new()
			if(src.dir==SOUTH)
				A.Owner=src;A.loc=locate(src.x-1,src.y-1,src.z);A.Capacity=src.Capacity*1.3;A.dir=src.dir;A.Move_Delay=0.5;walk(A,src.dir);A.JutsuLevel=src.Capacity;B.Owner=src;B.loc=locate(src.x,src.y-1,src.z);B.Capacity=src.Capacity;B.dir=src.dir;B.Move_Delay=1.2;walk(B,src.dir);B.JutsuLevel=src.Capacity;C.Owner=src;C.loc=locate(src.x+1,src.y-1,src.z);C.Capacity=src.Capacity;C.dir=src.dir;C.Move_Delay=1.2;walk(C,src.dir);C.JutsuLevel=src.Capacity
			if(src.dir==NORTH)
				A.Owner=src;A.loc=locate(src.x-1,src.y+1,usr.z);A.Capacity=src.Capacity*1.3;A.dir=src.dir;A.Move_Delay=0.5;walk(A,src.dir);A.JutsuLevel=src.Capacity;B.Owner=src;B.loc = locate(src.x,src.y+1,src.z);B.Capacity=src.Capacity;B.dir=src.dir;B.Move_Delay=1.2;walk(B,src.dir);B.JutsuLevel=src.Capacity;C.Owner=src;C.loc=locate(src.x+1,src.y+1,src.z);C.Capacity=src.Capacity;C.dir=src.dir;C.Move_Delay=1.2;walk(C,src.dir);C.JutsuLevel=src.Capacity
			if(src.dir==EAST)
				A.Owner=src;A.loc=locate(src.x+1,src.y+1,src.z);A.Capacity=src.Capacity*1.3;A.dir=src.dir;A.Move_Delay=0.5;walk(A,src.dir);A.JutsuLevel=src.Capacity;B.Owner=src;B.loc=locate(src.x+1,src.y,src.z);B.Capacity=src.Capacity;B.dir=src.dir;B.Move_Delay=1.2;walk(B,src.dir);B.JutsuLevel=src.Capacity;C.Owner=src;C.loc=locate(src.x+1,src.y-1,src.z);C.Capacity=src.Capacity;C.dir=src.dir;C.Move_Delay=1.2;walk(C,src.dir);C.JutsuLevel=src.Capacity
			if(src.dir==WEST)
				A.Owner=src;A.loc=locate(src.x-1,src.y+1,src.z);A.Capacity=src.Capacity*1.3;A.dir=src.dir;A.Move_Delay=0.5;walk(A,src.dir);A.JutsuLevel=src.Capacity;B.Owner=src;B.loc=locate(src.x-1,src.y,src.z);B.Capacity=src.Capacity;B.dir=src.dir;B.Move_Delay=1.2;walk(B,src.dir);B.JutsuLevel=src.Capacity;C.Owner=src;C.loc=locate(src.x-1,src.y-1,src.z);C.Capacity=src.Capacity;C.dir=src.dir;C.Move_Delay=1.2;walk(C,src.dir);C.JutsuLevel=src.Capacity

		else
			src<<"You need a water source!"
//Sharks
	SuikoudanZ()
		var/mob/M = src.target
		src.Handseals(25,"Suiton")
		if(src.HandsSlipped) return
		if(src.WaterCheck()||src.WaterSpawn)
			src.ChakraDrain(15000)
			src.icon_state="handseal"
			src.Frozen=1;src.firing=1;spawn(30)
				src.Frozen=0;src.firing=0;src.icon_state=""
			var/A=1+src.Water_Shark_Supply
			if(A<1)
				A=1
			if(A>5)
				A=5
			while(A>0)
				var/obj/Jutsu/Elemental/Suiton/SuitonSuikoudan/K=new();K.loc=src.loc;K.Capacity=src.Capacity*0.8;K.JutsuLevel=src.Capacity*2;K.name="[src]";K.Owner=src;K.Move_Delay=1;walk_towards(K,M);A--;sleep(1)
		else
			usr<<"You need to be on water!";return
/*	Great_Shark_Bullet()
		src.ChakraDrain(40000)
		src.Handseals(30,"Suiton")
		if(src.HandsSlipped) return
		if(src.WaterSpawn||src.WaterCheck())
			src.icon_state="blast";src.Frozen=1;src.firing=1
			var/obj/Jutsu/Elemental/Suiton/WaterfallOverlay/AX=new();AX.loc=src.loc;sleep(30);src.CreateBubbles("Strong");del(AX)
			var/obj/Jutsu/Elemental/Suiton/SuitonSuikoudanGiant/A=new();A.loc=src.loc;A.Capacity=src.Capacity*2.5;A.JutsuLevel=src.Capacity*2;A.name="[src]";A.Owner=src;A.Move_Delay=0;A.dir=src.dir
			src<<"As long as your hands are pressed like that, the Shark will keep moving forward! Release it to end the technique!"
			while(src.icon_state=="blast"&&A)
				src.Chakra--
				step(A,A.dir)
				sleep(5)
			src.icon_state="";src.Frozen=0;src.firing=0
			del(A)
		else
			src<<"You need a water source!"*/
	One_Thousand_Feeding_Sharks()
		src.Handseals(30,"Suiton")
		if(src.HandsSlipped) return
		if(!src.WaterCheck()&&!src.WaterSpawn)
			src<<"You need a water source!"
		var/xS=8
		src<<"Press Z to end this technique at any time!";src.icon_state="handseal"
		while(src.icon_state=="handseal")
			src.ChakraDrain(1000)
			var/obj/Jutsu/Elemental/Suiton/SuitonSuikoudan/K=new();K.name="[src]";K.pixel_y=rand(-8,8);K.pixel_x=rand(-8,8)
			K.loc=src.loc;K.Capacity=src.Capacity;K.Owner=src;K.JutsuLevel=src.Capacity
			K.dir=xS;walk(K,K.dir);K.layer=src.layer;K.Diving=1
			xS--
			if(xS<0)
				xS=8
			sleep(5)
		if(!src.knockedout&&!src.Dead)
			src.icon_state=""
	Shark_Eating_Attack()
		var/mob/M = src.target
		src.ChakraDrain(30000)
		src.Handseals(30,"Suiton")
		if(src.HandsSlipped) return
		src<<"You effect the Water around [M] to gather Sharks of water to attack!"
		for(var/turf/Landscape/Water/T in oview(3,M))
			var/obj/Jutsu/Elemental/Suiton/SuitonSuikoudan/K=new();K.name="[src]";K.icon_state="FeedingShark"
			K.loc=T;K.Capacity=src.Capacity;K.Owner=src;K.JutsuLevel=src.Capacity
			walk_towards(K,M)



	CreateWater()
		src.ChakraDrain(25000)
		src.Handseals(35,"Suiton")
		if(src.HandsSlipped) return
		src.icon_state="Jutsu";src.overlays-='Icons/water.dmi';src.overlays+='Icons/water.dmi';src.Frozen=1;src.firing=1
		spawn(20)
			src.Frozen=0;src.firing=0;src.overlays-='Icons/water.dmi';if(src.icon_state=="Jutsu")
				src.icon_state=""
		for(var/turf/T in oview(4,src))
			var/obj/Jutsu/Elemental/Suiton/Owater/L=new();L.JutsuLevel=src.Capacity
			L.loc=T
	MizurappaNoJutsu()
		src.ChakraDrain(8000)
		src.Handseals(15,"Suiton")
		if(src.HandsSlipped) return
		src.icon_state="Katon";src.Frozen=1;src.firing=2;src<<"Press Z to prematurely stop the technique."
		spawn(30)
			if(src.icon_state=="Katon")
				src.icon_state=""
		src.underlays-='Icons/Jutsu/SuitonTechniques.dmi';src.overlays-='Icons/Jutsu/SuitonTechniques.dmi'
		if(src.dir==NORTH)
			src.underlays-='Icons/Jutsu/SuitonTechniques.dmi';src.underlays+='Icons/Jutsu/SuitonTechniques.dmi'
		else
			src.overlays-='Icons/Jutsu/SuitonTechniques.dmi';src.overlays+='Icons/Jutsu/SuitonTechniques.dmi'
		var/obj/Jutsu/Elemental/Suiton/Mizurappa/K=new()
		K.JutsuLevel=src.Capacity;K.loc=get_step(src,src.dir);K.Capacity=src.Capacity;K.dir=src.dir;K.name="[src]";K.Move_Delay=0;K.Owner=src;walk(K,src.dir)
		while(src.icon_state=="Katon"&&K)
			sleep(1)
		src.Frozen=0;src.firing=0
		src.overlays-='Icons/Jutsu/SuitonTechniques.dmi';src.underlays-='Icons/Jutsu/SuitonTechniques.dmi'
		if(K)
			del(K)
	Exploding_Water_Colliding_Wave()
		src.ChakraDrain(50000)
		src.Handseals(60,"Suiton")
		if(src.HandsSlipped) return
		src.icon_state="katon";src.Frozen=1;src.firing=1
		spawn(20)
			src.Frozen=0;src.firing=0
		var/Distance=3
	//	Distance+=src.BakuExpert
		if(Distance>6)
			Distance=6
	//	if(src.key=="CobraT1337")
	//		Distance=20
		for(var/turf/T in range(Distance,src))
			if(src.dir==NORTH||src.dir==SOUTH)
				if(T.y==src.y)
					var/obj/Jutsu/Elemental/Suiton/WaterWave/A=new();A.name="[src]";A.Owner=src;A.Capacity=src.Capacity;A.JutsuLevel=src.Capacity;A.loc=T;A.dir=src.dir;walk(A,src.dir)
			if(src.dir==WEST||src.dir==EAST)
				if(T.x==src.x)
					var/obj/Jutsu/Elemental/Suiton/WaterWave/A=new();A.name="[src]";A.Owner=src;A.Capacity=src.Capacity;A.JutsuLevel=src.Capacity;A.loc=T;A.dir=src.dir;walk(A,src.dir)




	Rinsing_Water_Wall()
		src.ChakraDrain(8000)
		src.Handseals(15,"Suiton")
		if(src.HandsSlipped) return
		src.icon_state="Katon";src.Frozen=1;src.firing=1
		if(src.dir==NORTH)
			src.underlays-='Icons/Jutsu/SuitonTechniques.dmi';src.underlays+='Icons/Jutsu/SuitonTechniques.dmi'
		else
			src.overlays-='Icons/Jutsu/SuitonTechniques.dmi';src.overlays+='Icons/Jutsu/SuitonTechniques.dmi'
		var/obj/Jutsu/Elemental/Suiton/Mizurappa/K=new()
		K.JutsuLevel=src.Capacity;K.loc=get_step(src,src.dir);K.Capacity=src.Capacity;K.dir=src.dir;K.name="[src]";K.Move_Delay=0;K.Owner=src;walk(K,src.dir)
		K.Wall=1
		while(K)
			sleep(5)
		src.icon_state="";src.Frozen=0;src.firing=0
		src.overlays-='Icons/Jutsu/SuitonTechniques.dmi'
		src.underlays-='Icons/Jutsu/SuitonTechniques.dmi'
	Syrup_Capture_Ball()
		src.ChakraDrain(8000)
		src.Handseals(15,"Suiton")
		if(src.HandsSlipped) return
		src.icon_state="Katon";src.Frozen=1;src.firing=1
		spawn(20)
			src.Frozen=0;src.firing=0;src.icon_state=""
		var/obj/Jutsu/Elemental/Suiton/SyrupBall/K=new()
		K.JutsuLevel=src.Capacity;K.loc=src.loc;K.dir=src.dir;K.name="[src]";K.Move_Delay=0;K.Owner=src;walk(K,src.dir)
	Water_Bullet()
		src.ChakraDrain(8000)
		src.Handseals(15,"Suiton")
		if(src.HandsSlipped) return
		src.icon_state="Katon";src.Frozen=1;src.firing=1
		spawn(20)
			src.Frozen=0;src.firing=0;src.icon_state=""
		var/obj/Jutsu/Elemental/Suiton/Teppoudama/K=new()
		if(src.dir==EAST)
			K.pixel_x=16
		if(src.dir==WEST)
			K.pixel_x=-16
		K.loc=src.loc;K.Capacity=src.Capacity;K.dir=src.dir;K.name="[src]";K.Owner=src;walk(K,src.dir)

	Syrup_Capture()
		src.ChakraDrain(8000)
		src.Handseals(15,"Suiton")
		if(src.HandsSlipped) return
		src.icon_state="Katon";src.Frozen=1;src.firing=1
		spawn(20)
			src.Frozen=0;src.firing=0;src.icon_state=""
		var/obj/Jutsu/Elemental/Suiton/SyrupWave/A=new();A.Owner=src;A.JutsuLevel=src.Capacity
		var/obj/Jutsu/Elemental/Suiton/SyrupWave/B=new();B.Owner=src;B.JutsuLevel=src.Capacity
		var/obj/Jutsu/Elemental/Suiton/SyrupWave/C=new();C.Owner=src;C.JutsuLevel=src.Capacity
		var/obj/Jutsu/Elemental/Suiton/SyrupWave/D=new();D.Owner=src;D.JutsuLevel=src.Capacity
		var/obj/Jutsu/Elemental/Suiton/SyrupWave/E=new();E.Owner=src;E.JutsuLevel=src.Capacity
		if(src.dir==NORTH)
			A.loc=locate(src.x,src.y+1,src.z);A.dir=NORTH;A.Edge=8
			B.loc=locate(src.x-1,src.y+1,src.z);B.dir=NORTH;B.Edge=8
			C.loc=locate(src.x+1,src.y+1,src.z);C.dir=NORTH;C.Edge=8
			D.loc=locate(src.x-2,src.y+1,src.z);D.dir=NORTH;D.Edge=7
			E.loc=locate(src.x+2,src.y+1,src.z);E.dir=NORTH;E.Edge=9
		if(src.dir==SOUTH)
			A.loc=locate(src.x,src.y-1,src.z);A.dir=SOUTH;A.Edge=2
			B.loc=locate(src.x-1,src.y-1,src.z);B.dir=SOUTH;B.Edge=2
			C.loc=locate(src.x+1,src.y-1,src.z);C.dir=SOUTH;C.Edge=2
			D.loc=locate(src.x-2,src.y-1,src.z);D.dir=SOUTH;D.Edge=1
			E.loc=locate(src.x+2,src.y-1,src.z);E.dir=SOUTH;E.Edge=3
		if(src.dir==WEST)
			A.loc=locate(src.x-1,src.y,src.z);A.dir=WEST;A.Edge=6
			B.loc=locate(src.x-1,src.y-2,src.z);B.dir=WEST;B.Edge=9
			C.loc=locate(src.x-1,src.y-1,src.z);C.dir=WEST;C.Edge=6
			D.loc=locate(src.x-1,src.y+1,src.z);D.dir=WEST;D.Edge=6
			E.loc=locate(src.x-1,src.y+2,src.z);E.dir=WEST;E.Edge=3
		if(src.dir==EAST)
			A.loc=locate(src.x+1,src.y,src.z);A.dir=EAST;A.Edge=4
			B.loc=locate(src.x+1,src.y-2,src.z);B.dir=EAST;B.Edge=7
			C.loc=locate(src.x+1,src.y-1,src.z);C.dir=EAST;C.Edge=4
			D.loc=locate(src.x+1,src.y+1,src.z);D.dir=EAST;D.Edge=4
			E.loc=locate(src.x+1,src.y+2,src.z);E.dir=EAST;E.Edge=1
		walk(A,A.dir);walk(B,B.dir);walk(C,C.dir);walk(D,D.dir);walk(E,E.dir)







