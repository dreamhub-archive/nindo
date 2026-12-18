mob/var
	Sand_On_Body=0
	//The amount of Sand on your body. By walking on Sand turfs, this increases.
mob/var/tmp
	SunaNoTate=0
	SunaMode=0
	sphere=0
	usingS=0
	StruggleOutOfKyuu=100
	sandeye=0
mob/proc/KyuuCatcher()
	if(src.FrozenBind=="Sand")
		src<<"Press space rapidly to break out!"
		while(src&&src.FrozenBind=="Sand"&&src.Struggle<src.StruggleOutOfKyuu)
			src.FrozenBind="Sand"
			sleep(10)
	src<<"You broke out of the Sand!";src.StruggleOutOfKyuu=0;src.Struggle=0;src.FrozenBind=""
obj/proc/Sousou()
	var/obj/Jutsu/Sand/kyuu/ACDC=src
	var/mob/O=ACDC.Owner;flick("sousou",ACDC);var/damage=rand(O.Capacity*1000,O.Capacity*1500)
	for(var/mob/M in ACDC.loc)
		if(M.FrozenBind=="Sand")
			M.DamageProc(damage/M.Endurance,"Health",O)
			M.FrozenBind=""
			spawn()
				M.Bloody();M.Bloody();M.Bloody()
			if(!M.knockedout)
				M.AwardMedal("This Guy Is Tough!")
	del(ACDC)
mob/Click()
	for(var/mob/Bees/Bee/B in world)
		if(B.Owner==usr)
			walk_towards(B,src,1)
			sleep(70)
			walk(B,0)

obj/Jutsu/Sand
	icon='Icons/Jutsu/Suna.dmi'
	Suna2
		icon = 'Icons/Jutsu/Suna2.dmi'
		icon_state = "straight"
		density = 1
		New()
			..()
			spawn(60)
			while(src)
				sleep(30)
				for(var/obj/Jutsu/Elemental/Suiton/Owater/A in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				for(var/turf/Landscape/Water/A in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				del(src)
	Spikes
		New()
			..()
			spawn()
				for(var/mob/M in src.loc)
					var/mob/O=src.Owner
					if(M==O||M.ingat|M.intank|M.Kaiten|M.sphere)
						return
					var/damage=rand(M.Max_Vitality*0.078,M.Max_Vitality*0.278);M.SoundEngine('SFX/Slice.wav',10);M.DamageProc(damage,"Health",O)
					spawn()
						M.Bloody();M.Bloody();M.Bloody()
			spawn(30)
				del(src)
		North icon_state = "north";density=1
		South icon_state = "south";density=1
		West icon_state = "west";density=1
		East icon_state = "east";density=1
	Sphere
		density=1
		icon_state="SunaSphere"
		layer=MOB_LAYER+1
	Sshuriken
		icon_state = "Shuriken"
		density=1
		var/Type=0
		New()
			..()
			spawn(20)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A;var/mob/O=src.Owner
				if(M.Kaiten||M.sphere)
					return
				var/damage=round(rand(M.Max_Vitality*0.01,M.Max_Vitality*0.11))
				if(src.icon_state=="Shuriken2")
					damage=round(rand(M.Max_Vitality*0.11,M.Max_Vitality*0.22))
				M.DamageProc(damage,"Health",O)
				spawn()M.Bloody()
				if(src.icon_state=="Shuriken2")
					spawn()M.Bloody()
					spawn()M.Bloody()
					spawn()M.Bloody()
				view(M)<<sound('SFX/Slice.wav',0);view(M) << "[M] was hit by Suna Shuriken for [damage] damage!!";del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	kyuu
		icon_state="KyuuTrail"
		density=1
		var/hit=0
		var/list/CaptureList=list()
		var/list/TrailList=list()
		New()
			spawn()
			while(src)
				for(var/obj/Jutsu/Elemental/Suiton/Owater/A in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				for(var/turf/Landscape/Water/A in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				sleep(10)
			spawn(220)
				if(src)
					del(src)
		Bump(A)
			..()
			if(isobj(A))
				var/obj/O=A
				if(O.density)
					src.density=0;sleep(10);src.density=1
				else
					..()
			if(ismob(A))
				var/mob/M=A;var/mob/O=src.Owner
				if(!src.hit)
					src.hit=1
					if(M!=O)
						src.CaptureList.Add("[M]")
						viewers(10,M) << "[M] was captured by the sand!!";M.FrozenBind="Sand";M.caughtby="[O]";src.layer=MOB_LAYER+1;src.loc=M.loc;src.icon_state="KyuuCapture";walk(M,0);M.StruggleOutOfKyuu=rand(100,250)
						spawn() M.KyuuCatcher()
						spawn(100) del(src)
						for(var/obj/Jutsu/Sand/kyuutrail/L in src.TrailList)
							if(L != src&&L.Owner==src.Owner)
								del(L)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
			var/obj/Jutsu/Sand/kyuutrail/L=new();L.loc=src.loc;L.dir=src.dir;L.Owner=src.Owner
			src.TrailList.Add(L)
			..()
		Del()
			var/mob/O=src.Owner
			for(var/mob/M in src.CaptureList)
				if(M&&M.caughtby=="[O]"&&M!=O)
					M.caughtby=null
					if(M.FrozenBind=="Sand")
						M.FrozenBind=""
			..()
	kyuutrail
		icon_state="KyuuTrail"
		density=1
		New()
			spawn(15)
				if(src)
					del(src)
	SandTurf
		icon_state = "sand"
		density = 0
		layer = MOB_LAYER+3
		New()
			spawn(220)
				del(src)
			..()
			spawn()
				while(src)
					sleep(1)
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
						if(M==O)
							return
						if(src.icon_state=="shock")
							var/damage=rand(O.Capacity*1500,O.Capacity*2500);damage=damage/M.Endurance;M.DamageProc(damage,"Health",O)
							spawn()
								M.Bloody();M.Bloody();M.Bloody();M.Bloody()
						if(M.Stun<10)
							M.Stun+=rand(7,10)
						M.Sprinting=0
					for(var/obj/Jutsu/Elemental/Suiton/Owater/A in src.loc)
						viewers(src)<<"The sand turns to mush.";del(src)
					for(var/turf/Landscape/Water/A in src.loc)
						viewers(src)<<"The sand turns to mush.";del(src)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						viewers(src)<<"The sand turns to mush.";del(src)
	SandWave
		icon_state="Wave"
		density=0
		glide_size=32
		Move()
			var/obj/Jutsu/Sand/SandTurf/L=new();L.loc=src.loc;L.Owner=src.Owner;..()
	SandArm2
		icon = 'Icons/Jutsu/Suna3.dmi'
		icon_state = ""
		density = 1
		var
			first=0
			hit=0
		New()
			..()
			spawn(70)
				del(src)
		Move()
			var/obj/Jutsu/Sand/SandArmTrail2/L=new();L.loc = src.loc;L.dir = src.dir;L.Owner = src.Owner;..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A;var/mob/O=src.Owner
				if(M.Kaiten||M.sphere)
					return
				var/damage=round(rand(O.Capacity*50,O.Capacity*75));damage=damage/(M.Endurance);M.DamageProc(damage,"Stamina",O);view(M)<<"[M] was hit by the Sand Arm!!";M.HitBack(1,src.dir)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	SandArmTrail2
		icon = 'Icons/Jutsu/Suna3.dmi'
		icon_state = "trail"
		density = 1
		New()
			..()
			spawn(70)
				del(src)
mob/Sand
	icon='Icons/Jutsu/Suna.dmi'
	SunaNoTate
		name="Sand"
		icon_state="Sand1"
		density=1
		layer=MOB_LAYER+1
		var
			Spiked=0
		New()
			..()
			spawn()
			while(src)
				var/mob/O=src.Owner;sleep(10);src.Sprinting=0
				if(src.Sand_On_Body<=0)
					del(src)
				if(src.loc==O.loc)
					src.icon_state="Tate"
				else
					src.icon_state="Sand1"
				for(var/obj/Jutsu/Elemental/Suiton/Owater/A in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				for(var/turf/Landscape/Water/A in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
			spawn(1000)
				viewers(src)<<"The sand falls back into dust.";del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M==O)
					src.loc=O.loc;return
				var/DamagePlus=rand(O.Shield_Of_Damage*rand(1.1,1.8));var/damage=((src.Capacity/M.Endurance)+DamagePlus)+rand(50,150)
				if(!src.firing)
					if(M.Kaiten)
						viewers(src)<<"The sand falls back into dust.";del(src)
					if(src.Spiked)
						M.DamageProc(M.Max_Vitality*0.05,"Health",O);viewers()<<sound('SFX/Slice.wav',0)
						M.Bloody()
					else
						spawn()AttackEfx(M.x,M.y,M.z);view(M)<<output("[M] was hit by the sand!([damage])","Attack")
						M.DamageProc(damage,"Stamina",O);viewers()<<sound('SFX/HitMedium.wav',0)
					src.firing=1
					spawn(25)
						src.firing=0
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					return 0
			if(istype(A,/obj/))
				return 0
	Suna
		name="Sand"
		icon = 'Icons/Jutsu/Suna2.dmi'
		icon_state=""
		Vitality=10000000000000000000000000000
		density=1
		Sprinting=1
		var
			Spiked=0
		var/list/TrailList=list()
		New()
			..()
			spawn()
			while(src)
				sleep(10)
				if(src.Sand_On_Body<=0)
					del(src)
				for(var/obj/Jutsu/Elemental/Suiton/Owater/A in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				for(var/turf/Landscape/Water/A in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
				for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
					viewers(src)<<"The sand turns to mush.";del(src)
		Move(Loc,Dir)
			var/prevdir=src.dir
			if(Dir!=prevdir&&Dir!=turn(prevdir,45)&&Dir!=turn(prevdir,-45)&&Dir!=turn(prevdir,90)&&Dir!=turn(prevdir,-90))
				return 0
			var/obj/Jutsu/Sand/Suna2/A = new()
			src.TrailList.Add(A)
			var/mob/O=src.Owner;var/ChakraLoss=(O.Max_Chakra*0.001);O.Chakra-=ChakraLoss
			if(src.icon=='Icons/Jutsu/Suna3.dmi')
				A.icon='Icons/Jutsu/Suna3.dmi'
			A.loc=src.loc;A.dir=src.dir;A.Owner=src.Owner
			if(!O.Maintained_Manipulation)
				src.Sand_On_Body--
			..()
			if(prevdir==src.dir)
				A.dir=prevdir
				if(src.dir==NORTHEAST||src.dir==NORTHWEST||src.dir==SOUTHWEST||src.dir==SOUTHEAST)
					var/obj/Jutsu/Sand/Suna2/B = new()
					src.TrailList.Add(B)
					B.loc=A.loc;B.dir=A.dir;B.icon_state="fillin"
					if(B.dir==NORTHEAST){B.pixel_x=16;B.pixel_y=16}
					if(B.dir==NORTHWEST){B.pixel_x=-16;B.pixel_y=16}
					if(B.dir==SOUTHEAST){B.pixel_x=16;B.pixel_y=-16}
					if(B.dir==SOUTHWEST){B.pixel_x=-16;B.pixel_y=-16}
			else if(prevdir==(turn(src.dir,180)))
				A.dir=prevdir
			else
				//Cardinal to Cardinal
				if(prevdir==NORTH&&src.dir==EAST)
					A.dir=EAST;A.icon_state="turn"
				if(prevdir==EAST&&src.dir==NORTH)
					A.dir=NORTH;A.icon_state="turn"
				if(prevdir==SOUTH&&src.dir==EAST)
					A.dir=SOUTH;A.icon_state="turn"
				if(prevdir==EAST&&src.dir==SOUTH)
					A.dir=WEST;A.icon_state="turn"
				if(prevdir==WEST&&src.dir==NORTH)
					A.dir=SOUTH;A.icon_state="turn"
				if(prevdir==NORTH&&src.dir==WEST)
					A.dir=WEST;A.icon_state="turn"
				if(prevdir==SOUTH&&src.dir==WEST)
					A.dir=NORTH;A.icon_state="turn"
				if(prevdir==WEST&&src.dir==SOUTH)
					A.dir=EAST;A.icon_state="turn"



				//Diagonal to Cardinal
				if(prevdir==NORTHEAST&&src.dir==NORTH)
					A.dir=SOUTHWEST;A.icon_state="turn"
				if(prevdir==NORTHWEST&&src.dir==NORTH)
					A.dir=SOUTHEAST;A.icon_state="turn"
				if(prevdir==SOUTHEAST&&src.dir==SOUTH)
					A.dir=NORTHWEST;A.icon_state="turn"
				if(prevdir==SOUTHWEST&&src.dir==SOUTH)
					A.dir=NORTHEAST;A.icon_state="turn"
				if(prevdir==NORTHEAST&&src.dir==EAST)
					A.dir=NORTHEAST;A.icon_state="turn 2"
				if(prevdir==NORTHWEST&&src.dir==WEST)
					A.dir=NORTHWEST;A.icon_state="turn 2"
				if(prevdir==SOUTHEAST&&src.dir==EAST)
					A.dir=SOUTHEAST;A.icon_state="turn 2"
				if(prevdir==SOUTHWEST&&src.dir==WEST)
					A.dir=SOUTHWEST;A.icon_state="turn 2"



				//Cardinal to Diagonal
				if(prevdir==NORTH&&src.dir==NORTHEAST)
					A.dir=NORTHEAST;A.icon_state="turn"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=16;B.pixel_y=16
				if(prevdir==NORTH&&src.dir==NORTHWEST)
					A.dir=NORTHWEST;A.icon_state="turn"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=-16;B.pixel_y=16
				if(prevdir==SOUTH&&src.dir==SOUTHEAST)
					A.dir=SOUTHEAST;A.icon_state="turn"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=16;B.pixel_y=-16
				if(prevdir==SOUTH&&src.dir==SOUTHWEST)
					A.dir=SOUTHWEST;A.icon_state="turn"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=-16;B.pixel_y=-16
				if(prevdir==EAST&&src.dir==NORTHEAST)
					A.dir=SOUTHWEST;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=16;B.pixel_y=16
				if(prevdir==WEST&&src.dir==NORTHWEST)
					A.dir=SOUTHEAST;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=-16;B.pixel_y=16
				if(prevdir==EAST&&src.dir==SOUTHEAST)
					A.dir=NORTHWEST;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=16;B.pixel_y=-16
				if(prevdir==WEST&&src.dir==SOUTHWEST)
					A.dir=NORTHEAST;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=-16;B.pixel_y=-16



				//Diagonal to Diagonal
				if(prevdir==NORTHWEST&&src.dir==NORTHEAST)
					A.dir=SOUTH;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=16;B.pixel_y=16
				if(prevdir==NORTHEAST&&src.dir==NORTHWEST)
					A.dir=NORTH;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=-16;B.pixel_y=16
				if(prevdir==SOUTHEAST&&src.dir==SOUTHWEST)
					A.dir=NORTH;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=-16;B.pixel_y=-16
				if(prevdir==SOUTHWEST&&src.dir==SOUTHEAST)
					A.dir=SOUTH;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=16;B.pixel_y=-16
				if(prevdir==NORTHEAST&&src.dir==SOUTHEAST)
					A.dir=WEST;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=16;B.pixel_y=-16
				if(prevdir==NORTHWEST&&src.dir==SOUTHWEST)
					A.dir=WEST;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=-16;B.pixel_y=-16
				if(prevdir==SOUTHEAST&&src.dir==NORTHEAST)
					A.dir=EAST;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=16;B.pixel_y=16
				if(prevdir==SOUTHWEST&&src.dir==NORTHWEST)
					A.dir=EAST;A.icon_state="turn 2"
					var/obj/Jutsu/Sand/Suna2/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=-16;B.pixel_y=16
		Bump(A)
			if(ismob(A))
				var/mob/M=A;var/mob/O=src.Owner;var/DamagePlus=0/*rand(O.SandMastery*rand(1.5,2))*/
				if(src.icon=='Icons/Jutsu/Suna3.dmi')
					DamagePlus+=rand(150,250)/*rand(O.SandMastery*rand(2,3))*/
				var/damage=(((src.Capacity*rand(75,125))/M.Endurance)+DamagePlus)+rand(100,200)
				if(!src.firing)
					if(src.Spiked)
						M.DamageProc(M.Max_Vitality*0.08,"Health",O);viewers()<<sound('SFX/Slice.wav',0)
						M.Bloody()
					else
						spawn()AttackEfx(M.x,M.y,M.z);M.DamageProc(damage,"Stamina",O);viewers()<<sound('SFX/HitMedium.wav',0);view(M)<<output("[M] was hit by the sand!([damage])","Attack");src.firing=1
					spawn(10)
						src.firing=0
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					return 0
			if(istype(A,/obj/Jutsu/Sand/Suna2/))
				var/obj/Jutsu/Sand/Suna2/B = A
				src.loc=B.loc
			if(istype(A,/obj/))
				return 0
		Del()
			for(var/obj/A in src.TrailList)
				del(A)
			..()
mob/var/tmp
	Sand_Protecting=0
	Being_Protected=0
mob/proc

	Sandeye()
		if(!src.sandeye)
			src.overlays-='Icons/Jutsu/Sand eye.dmi';src.overlays+='Icons/Jutsu/Sand eye.dmi';src.sandeye=1
			while(src.sandeye)
				src.Chakra-=5;sleep(10)
		else
			src.sandeye=0;src<<"You Take down the Sand eye";src.overlays-='Icons/Jutsu/Sand eye.dmi'
	Sand_Collecting()
		if(usr.Stun>=1|usr.DoingHandseals|src.Kaiten|usr.sphere|usr.ingat|usr.firing)
			return
		else
			src.icon_state="Controlling"
			src<<"You are collecting Sand from the Earth. Press this jutsu to stop."
			while(src.icon_state=="Controlling")
				src.Sand_On_Body+=rand(10,50)
				sleep(10)

	SunaNoTate()
		usr=src
		if(src.SunaNoTate)
			src.SunaNoTate=0
			for(var/mob/Sand/SunaNoTate/B in src.JutsuList)
				if(B.Owner==src)
					del(B)
			return
		else
			src.SunaNoTate=1
			var/SandLoss=rand(100,200)
			src.Sand_On_Body-=SandLoss
			if(src.Sand_On_Body<0)
				SandLoss+=src.Sand_On_Body;src.Sand_On_Body=0
			var/mob/Sand/SunaNoTate/A=new();A.Sand_On_Body=SandLoss;A.loc=src.loc;A.Capacity=src.Capacity;A.Owner=src
			src.JutsuList.Add(A)
			if(src.Sand_Watch)
				src<<"You've placed [A.Sand_On_Body] into the Shield Of Sand."
			while(A)
				var/ChakraLoss=10;src.Chakra-=ChakraLoss
				sleep(10)
			src.SunaNoTate=0
	Sand_Cleaning()
		if(src.firing)
			return
		if(src.target)
			var/mob/M=src.target
			var/A=rand(10,50)
			if(src.Sand_Cleansement)
				A+=rand(50,100)
			src.icon_state="Controlling"
			spawn(10)
				if(!M)
					return
				if(M.Sand_On_Body<=0)
					M.Sand_On_Body=0;src<<"They have no Sand on their body.";return
				src.icon_state=""
				if(src.Sand_Watch)
					src<<"You take [A] sand from [M]'s body."
				if(M.Sand_Watch)
					src<<"[M] took [A] sand from your body."
				M.Sand_On_Body-=A
				src.Sand_On_Body+=A
	Sand_Protection()
		if(src.firing)
			return
		if(src.target)
			var/mob/M=src.target
			while(src.Sand_Protecting)
				src.icon_state="Controlling"
				M.Being_Protected=1
				sleep(10)
			M.Being_Protected=0
			src.icon_state=""
	Spiked_Shield_Of_Sand()
		var/HaveSunaTateOut=0
		for(var/mob/Sand/SunaNoTate/A in src.JutsuList)
			if(A.Owner==src)
				HaveSunaTateOut=1
				A.Spiked=1
				spawn(50)
					A.Spiked=0
		if(!HaveSunaTateOut)
			src<<"Your shield of Sand isn't out currently."
	Shield_Of_Sand_Shuriken()
		if(usr.Stun>=1|usr.DoingHandseals|src.Kaiten|usr.sphere|usr.ingat|usr.firing)
			return
		else
			src.ChakraDrain(5000)
			for(var/mob/Sand/SunaNoTate/At in src.JutsuList)
				if(At.Owner==src)
					var/A=rand(2,3)
					while(A>0)
						if(!At)
							A=0
						At.Sand_On_Body-=rand(3,8)
						src.icon_state="Controlling"
						var/obj/Jutsu/Sand/Sshuriken/K=new();K.icon_state="Shuriken2";K.name="[src]";K.dir=src.dir;K.Owner=src
						K.loc=At.loc;walk(K,src.dir)
						A--;sleep(1)
					src.icon_state=""
	Shield_Of_Sand_Drizzle()
		if(usr.Stun>=1|usr.DoingHandseals|src.Kaiten|usr.sphere|usr.ingat|usr.firing)
			return
		else
			src.ChakraDrain(5000)
			for(var/mob/Sand/SunaNoTate/At in src.JutsuList)
				if(At.Owner==src)
					var/A=rand(3,8)
					while(A>0)
						if(!At)
							A=0
						At.Sand_On_Body-=rand(3,8)
						src.icon_state="Controlling"
						var/obj/Jutsu/Sand/Sshuriken/K=new();K.name="[src]";K.dir=src.dir;K.Owner=src
						K.loc=At.loc;walk(K,src.dir)
						A--;sleep(1)
					src.icon_state=""


	Sand_Shuriken(Hand)
		if(Hand=="Right")
			if(src.icon_state=="swimming"||src.RightHandDelay||src.AttackDelay)
				return
			if(src.icon_state=="handseal"||src.icon_state=="Katon"||src.icon_state=="Controlling"||src.Mogu||src.Guarding||src.doingG||src.firing&&!src.Mogu)
				return
			if(!src.Mobile_Thrower)
				src.AttackFrozen=1
				spawn(3)
					src.AttackFrozen=0
			src.Target_Cling()
			src.LeftHandDelay=1;src.AttackDelay=1
			spawn(7-src.Swift_Throw)
				src.LeftHandDelay=0;src.AttackDelay=0
			var/ZZ=rand(1,3)
			src.Voice("Attack")
			if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
			if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
			if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
			flick("throwL",src)

			var/obj/Jutsu/Weapons/A=new();A.icon_state="Sand Shuriken"
			A.Damage1=5;A.Damage2=15;A.Type="Pierce"
			A.Throwing_Speed=2;A.Critical_Ratio=3

			A.loc=src.loc;A.dir=src.dir;A.Owner=src;walk(A,src.dir,A.Throwing_Speed-(src.Throwing_Speed/10))

		if(Hand=="Left")
			if(src.icon_state=="swimming"||src.LeftHandDelay||src.AttackDelay)
				return
			if(src.icon_state=="handseal"||src.icon_state=="Katon"||src.icon_state=="Controlling"||src.Mogu||src.Guarding||src.doingG||src.firing&&!src.Mogu)
				return
			if(!src.Mobile_Thrower)
				src.AttackFrozen=1
				spawn(3)
					src.AttackFrozen=0
			src.Target_Cling()
			src.RightHandDelay=1;src.AttackDelay=1
			spawn(7-src.Swift_Throw)
				src.RightHandDelay=0;src.AttackDelay=0
			var/ZZ=rand(1,3)
			src.Voice("Attack")
			if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
			if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
			if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
			flick("throwL",src)

			var/obj/Jutsu/Weapons/A=new();A.icon_state="Sand Shuriken"
			A.Damage1=5;A.Damage2=15;A.Type="Pierce"
			A.Throwing_Speed=2;A.Critical_Ratio=3

			A.loc=src.loc;A.dir=src.dir;A.Owner=src;walk(A,src.dir,A.Throwing_Speed-(src.Throwing_Speed/10))

	Sunasoujuu()
		if(!src.SunaMode)
			if(src.Sand_On_Body<100)
				src<<"You don't have enough Sand to even start this technique. Collect more Sand.";return
			var/SandAmount=rand(100,350)
			src.Sand_On_Body-=SandAmount
			if(src.Sand_On_Body<0)
				src.Sand_On_Body=0

			src.firing=1;var/mob/Sand/Suna/P=new();P.Sand_On_Body=SandAmount;P.icon='Icons/Jutsu/Suna2.dmi';P.loc=locate(src.x-1,src.y,src.z);P.Owner=src;src.controlled=P;P.Capacity=src.Capacity;src.SunaMode=1
			src.JutsuList.Add(P)
		//	if(src.Shukaku) P.icon='Icons/Jutsus/Suna3.dmi'

	Spiked_Sand_Manipulation()
		var/HaveSunaTateOut=0
		for(var/mob/Sand/Suna/A in src.JutsuList)
			if(A.Owner==src)
				HaveSunaTateOut=1
				A.Spiked=1
				spawn(50)
					A.Spiked=0
		if(!HaveSunaTateOut)
			src<<"Your Sand Manipulation isn't out currently."

	Arms_Of_Shukaku()
		for(var/mob/Sand/Suna/A in src.JutsuList)
			if(A.Owner==src)
				A.icon='Icons/Jutsu/Suna3.dmi'
		for(var/obj/Jutsu/Sand/Suna2/A in src.JutsuList)
			if(A.Owner==src)
				A.icon='Icons/Jutsu/Suna3.dmi'

	SandSphere()
		if(src.firing)
			return
		if(src.Sand_On_Body<50)
			src<<"You don't have enough Sand on your body to create this!";return
		if(!src.sphere)
			src.Frozen2=1;src.firing=1
			var/obj/Jutsu/Sand/Sphere/A=new();A.loc=src.loc;flick("SunaSphere2",A);A.Owner=src;src.sphere=1
			src.JutsuList.Add(A)
			while(usr.sphere)
				src.sight |= (SEE_SELF|BLIND)
				for(var/obj/Jutsu/Elemental/Suiton/AXAX in oview(1))
					viewers(src)<<"The sand turns to mush."
					usr.Frozen2=0;usr.firing=0;usr.sphere=0
				for(var/turf/Landscape/Water/AXAX in oview(1))
					viewers(src)<<"The sand turns to mush."
					usr.Frozen2=0;usr.firing=0;usr.sphere=0
				var/ChakraDrain=5;usr.Chakra-=ChakraDrain
				if(usr.Chakra<ChakraDrain)
					usr.Frozen2=0;usr.firing=0;usr.sphere=0
				sleep(20)

			src.sight&=~(SEE_SELF|BLIND)
			for(var/obj/Jutsu/Sand/Sphere/ZzZ in world)
				if(ZzZ.Owner== usr)
					del(ZzZ)
			usr.usingS=0

	Desert_Coffin()
		var/mob/M=src.target
		if(src.firing||src.FrozenBind=="Shibari")
			return
		if(M.FrozenBind=="Sand")
			src<<"They're already caught!";return
		src.ChakraDrain(5000);src.icon_state="handseal";var/obj/Jutsu/Sand/kyuu/K=new()
		src.JutsuList.Add(K)
		for(var/mob/Sand/SunaNoTate/A in world)
			if(A.Owner==usr)
				K.loc=A.loc;walk_towards(K,M,2);K.Owner=usr
				A.Sand_On_Body-=100
	Desert_Funeral()
		if(src.FrozenBind=="Shibari")
			return
		src.ChakraDrain(10000);src.icon_state=""
		for(var/obj/Jutsu/Sand/kyuu/L in src.JutsuList)
			if(L.Owner==src)
				L.Sousou()