mob/var/tmp
	ShurikenMode=0
obj/Jutsu/Kiro
	icon='Icons/Jutsu/KiroTechniques.dmi'
	ChakraShuriken
		icon_state="Shuriken"
		density=1
		Move_Delay=0
		New()
			..()
			spawn()
				while(src)
					sleep(10)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
			spawn(30)
				del(src)
		var
			Controllable=0
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.Kaiten)
					return
				var/damage=M.Max_Vitality*pick(0.15,0.3)
				M.DamageProc(damage,"Health",O)
				spawn()
					M.Bloody();M.Bloody()
					viewers()<<sound('SFX/Slice.wav',0,0,1)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	ShurikenStar
		icon = 'Icons/Jutsu/KiroTechniques.dmi'
		icon_state = "ShurikenStar"
		density=1
		Move_Delay=0
		var
			Shot=0
			Tornado=0
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					if(src.Shot)
						spawn(30)
							if(src)
								del(src)
					var/mob/O=src.Owner
					var/distance=3
					if(src.Tornado)
						spawn(1)
							for(var/obj/Jutsu/Elemental/Raiton/A in oview(2))
								del(A)
							for(var/obj/Jutsu/A in oview(2))
								spawn(1)
								if(A&&A.JutsuLevel>0)
									spawn(1)
										step_towards(A,src);sleep(1);step_towards(A,src)
							for(var/obj/Jutsu/Weapons/A in oview(distance))
								spawn(1)
								if(A)
									spawn(1)
										step_towards(A,src);sleep(1);step_towards(A,src)
						for(var/mob/M in oview(distance))
							spawn(1)
								if(M!=src.Owner)
									step_towards(M,src);sleep(1);step_towards(M,src)
						for(var/mob/M in oview(1))
							if(istype(M,/mob/Bugs/)) M.Vitality=0
							M.DamageProc(15,"Vitality",O)
							spawn()M.Bloody();viewers()<<sound('SFX/Slice.wav',0)

					var/Ars=O.Spiraling_Blade
					if(Ars>5)
						Ars=5
					src.icon_state="ShurikenStar[Ars]"
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
					for(var/mob/M in oview(1,src))
						if(M!=O)
							M.DamageProc(50,"Health",O);viewers()<<sound('Slice.wav',0);M.Bloody()
					sleep(6-Ars)
		Bump(A)
			..()
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/proc
//	ShurikenSoujuu()
//		if(src.ShurikenMode)
//			src.ShurikenMode=0;src<<"You release the Shurikens."
//			for(var/obj/A in view(20,src))
//				if(A.icon=='Icons/shuriken.dmi'&&A.icon_state=="throw")
//					walk(A,A.dir)
//					return
//		else
//			src<<"You concentrate heavily! All Shurikens thrown can be controlled through clicking!";src.ShurikenMode=1
//			while(src.ShurikenMode)
//				src.chakra-=10
//				sleep(25)
	ChakraShuriken()
		if(src.knockedout)
			return
		src.ChakraDrain(10000)
		var/obj/Jutsu/Kiro/ChakraShuriken/J=new();J.loc=src.loc;J.Owner=src;J.dir=src.dir;walk(J,J.dir)
		src.JutsuList.Add(J)
	RasenHoshi()
		if(src.knockedout)
			return
		src.ChakraDrain(25000)
		var/obj/Jutsu/Kiro/ShurikenStar/A=new();src.icon_state="handseal";src.Frozen=1;A.loc=src.loc;A.dir=src.dir;step(A,A.dir);A.Owner=src;src<<"You generate a fast blade of chakra in front of you capable of blocking techniques and slashing enemies! (Press and Release Z to turn it off)"
		src.JutsuList.Add(A)
	RasenHoshiProjectile()
		if(src.knockedout)
			return
		src.ChakraDrain(10000)
		for(var/obj/Jutsu/Kiro/ShurikenStar/A in src.JutsuList)
			if(A.Owner==src)
				src.icon_state="";walk(A,A.dir);A.Shot=1

	Tornado_Blade()
		if(src.knockedout)
			return
		src.ChakraDrain(10000)
		for(var/obj/Jutsu/Kiro/ShurikenStar/A in src.JutsuList)
			if(A.Owner==src&&A.Shot)
				A.Tornado=1


	ShurikenSmithyJutsu()
		if(src.knockedout||src.firing)
			return
		src.ChakraDrain(25000)
		src.icon_state="handseal";src<<"You generate a torrent of Chakra Shurikens and constantly evict them from your body!"
		while(src.icon_state=="handseal")
			var/obj/Jutsu/Kiro/ChakraShuriken/J=new();J.loc=src.loc;J.Owner=src;J.dir=rand(1,8)

			walk(J,J.dir);J.Controllable=1;src.Chakra-=50;src.JutsuList.Add(J);sleep(10)