mob/var/tmp
	CurrentOn=0
	UsingDaitoppa=0
proc/PushBackOfEpicProportions(Owner,Intensity=2,loc)
	var/turf/T=loc
	var/mob/O=Owner
	var/RangeOf=10
	if(Intensity==1)
		RangeOf=5
	for(var/mob/M in oview(T,4))
		M.DamageProc(rand(100,200),"Stamina",O)
		M.HitBack(RangeOf,turn(get_dir(M,T),180))
obj/Jutsu/Elemental/Fuuton
	icon='Icons/Jutsu/FuutonTechniques.dmi'
	Element="Fuuton"
	KazeDangan
		icon_state = "KazeDangan(Projectile)"
		density=1
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					spawn(8)
						src.SoundEngine('SFX/WindSFX.wav',10)
					sleep(1)
					for(var/obj/Jutsu/Elemental/Raiton/Z in src.loc)
						if(Z.JutsuLevel*0.5>src.JutsuLevel)
							del(src)
						else
							del(Z)
					for(var/obj/Jutsu/Explosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
					for(var/obj/Jutsu/SmallExplosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)

			spawn(30)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/mob/O=src.Owner
				var/damage=round(rand(src.Capacity*85,src.Capacity*125))
				if(O.Gust) damage=damage+damage*0.05
				if(O.Whirlwind) damage=damage+damage*0.1
				if(O.Storm) damage=damage+damage*0.2
				if(O.Tornado) damage=damage+damage*0.4
				if(O.Hurricane) damage=damage+damage*0.8
				if(O.CurrentOn) damage+=damage;O.CurrentOn=0
				damage=damage/(M.Endurance/3)
				M.DamageProc(damage,"Stamina",O)
				if(M.Current)
					M.CurrentOn++;spawn(30)
						M.CurrentOn--
				spawn() M.SoundEngine('SFX/HitStrong.wav',10)
				if(M.RaiArmor)
					M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
				view(M)<<output("<font color=white>[M] was by Kaze Dangan!([damage])</font>","Attack")
				spawn(1) M.HitBack(6,src.dir)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	Reppushou
		icon_state = "Reppushou"
		density=0
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					spawn(8)
						src.SoundEngine('SFX/WindSFX.wav',10)
					sleep(1)
					for(var/mob/M in src.loc)
						if(M.Kaiten||M.sphere||M.Mogu)
							return
						var/mob/O=src.Owner;var/damage=round(rand(src.Capacity*125,src.Capacity*150))
						if(damage>50)
							damage=50
						if(O.Gust) damage=damage+damage*0.05
						if(O.Whirlwind) damage=damage+damage*0.1
						if(O.Storm) damage=damage+damage*0.2
						if(O.Tornado) damage=damage+damage*0.4
						if(O.Hurricane) damage=damage+damage*0.8
						if(O.CurrentOn) damage+=damage;O.CurrentOn=0
						damage=damage/(M.Endurance)
						M.DamageProc(damage,"Stamina",O)
						if(M.Current)
							M.CurrentOn++;spawn(30)
								M.CurrentOn--
						if(M&&M.RaiArmor)
							M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
						view(M)<<output("<font color=white>[M] was by Fuuton Reppushou!([damage])</font>","Attack")
						M.dir=src.dir
						if(M.FrozenBind=="")
							M.HitBack(1,src.dir)
					for(var/obj/Jutsu/Elemental/Raiton/Z in src.loc)
						if(Z.JutsuLevel*0.5>src.JutsuLevel)
							del(src)
						else
							del(Z)
					for(var/obj/Jutsu/Weapons/Z in src.loc)
						if(Z.dir==src.dir)
							Z.Throwing_Speed=0;Z.loc=src.loc
							spawn()
								while(src&&Z)
									Z.loc=src.loc;sleep(1)
						else
							if(Z.dir==turn(src.dir,45)||Z.dir==turn(src.dir,-45)||Z.dir==turn(src.dir,90)||Z.dir==turn(src.dir,-90))
								Z.dir=src.dir;Z.loc=src.loc
							else
								del(Z)
					for(var/obj/Jutsu/Explosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
					for(var/obj/Jutsu/SmallExplosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
			spawn(30)
				del(src)
	VacuumSphere
		icon_state = "VacuumSphere"
		density=1
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					spawn(8)
						src.SoundEngine('SFX/WindSFX.wav',10)
					for(var/obj/Jutsu/Elemental/Raiton/Z in src.loc)
						if(Z.JutsuLevel*0.5>src.JutsuLevel)
							del(src)
						else
							del(Z)
					for(var/obj/Jutsu/Explosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
					for(var/obj/Jutsu/SmallExplosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
			spawn(30)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/mob/O=src.Owner
				var/damage=M.Max_Vitality*0.05
				if(O.Gust) damage=damage+damage*0.05
				if(O.Whirlwind) damage=damage+damage*0.1
				if(O.Storm) damage=damage+damage*0.2
				if(O.Tornado) damage=damage+damage*0.4
				if(O.Hurricane) damage=damage+damage*0.8
				if(O.CurrentOn) damage+=damage;O.CurrentOn=0
				if(M.Current)
					M.CurrentOn++;spawn(30)
						M.CurrentOn--
				M.DamageProc(damage,"Health",O)
				if(M.RaiArmor)
					M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
				viewers()<<sound('SFX/HitStrong.wav',0,0,1)
				spawn()
					M.Bloody();M.Bloody();M.Bloody()
				M.HitBack(1,src.dir)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
	FuutonRenkuudan
		icon='Icons/Jutsu/FuutonRenkuudan.dmi'
		layer=MOB_LAYER+2
		density=1
		pixel_x=-32
		pixel_y=-32
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					spawn(8)
						src.SoundEngine('SFX/WindSFX.wav',10)
			spawn(10)
				del(src)
		Del()
			var/turf/X=src.loc
			spawn() PushBackOfEpicProportions(src.Owner,X)
			spawn() src.CreateSmoke("Strong")
			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				if(M.Kaiten||M.sphere){return}
				var/mob/O=src.Owner
				var/damage=round(rand(src.Capacity*850,src.Capacity*1005))
				if(O.Gust) damage=damage+damage*0.05
				if(O.Whirlwind) damage=damage+damage*0.1
				if(O.Storm) damage=damage+damage*0.2
				if(O.Tornado) damage=damage+damage*0.4
				if(O.Hurricane) damage=damage+damage*0.8
				if(O.CurrentOn) damage+=damage;O.CurrentOn=0
				damage=damage/(M.Endurance/3)
				M.DamageProc(damage,"Stamina",O)
				if(M.Current)
					M.CurrentOn++;spawn(30)
						M.CurrentOn--
				M.DamageProc(damage,"Stamina",O)
				for(var/i=5, i>0, i--)
					spawn()M.SoundEngine('SFX/HitStrong.wav',10)
				if(M.RaiArmor)
					M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
				view(M)<<output("<font color=white>[M] was by Renkuudan!([damage])</font>","Attack")
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	Fdaitoppa
		icon='Icons/Jutsu/FuutonDaitoppax1.dmi'
		layer = MOB_LAYER+2
		pixel_x=-32
		pixel_y=-32
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					spawn(8)
						src.SoundEngine('SFX/WindSFX.wav',10)
					sleep(1)
					spawn(1) for(var/mob/M in view(1,src))
						spawn()
							if(M.Mogu||M.sphere)
								return
							var/mob/O=src.Owner;var/damage=round(src.Capacity*rand(10,25))
							if(O.Gust) damage=damage+damage*0.05
							if(O.Whirlwind) damage=damage+damage*0.1
							if(O.Storm) damage=damage+damage*0.2
							if(O.Tornado) damage=damage+damage*0.4
							if(O.Hurricane) damage=damage+damage*0.8
							if(O.CurrentOn) damage+=damage;O.CurrentOn=0
							damage=damage/(M.Endurance/3)
							M.DamageProc(damage,"Stamina",O)
							if(M.Current)
								M.CurrentOn++;spawn(30)
									M.CurrentOn--
							if(M.RaiArmor)
								M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
							M.DamageProc(damage,"Stamina",O)
							if(M)
								view(M)<<output("<font color=white>[M] has been shot back by the wind!([damage])","Attack")
								M.HitBack(1,src.dir)
	/*				for(var/obj/O in view(1,src))
						if(istype(O,/obj/WEAPONS/Kunai)||istype(O,/obj/WEAPONS/Shuriken))
							walk(O,0)
							O.dir=src.dir
							walk(O,O.dir)*/
			spawn(55)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/mob/O=src.Owner
				var/damage=M.Max_Vitality*0.45
				if(O.Gust) damage=damage+damage*0.05
				if(O.Whirlwind) damage=damage+damage*0.1
				if(O.Storm) damage=damage+damage*0.2
				if(O.Tornado) damage=damage+damage*0.4
				if(O.Hurricane) damage=damage+damage*0.8
				if(O.CurrentOn) damage+=damage;O.CurrentOn=0
				damage=damage/(M.Endurance/3)
				M.DamageProc(damage,"Health",O)
				if(M.Current)
					M.CurrentOn++;spawn(30)
						M.CurrentOn--
				if(M.RaiArmor)
					M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
				viewers()<<sound('SFX/Slice.wav',0,0,1)
				spawn()
					M.Bloody();M.Bloody();M.Bloody();M.Bloody();M.Bloody();M.Bloody()
				src.loc=M.loc
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	KazeKiri
		icon_state="JuuhaShou"
		glide_size=16
		density=1
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					spawn(8)
						src.SoundEngine('WindSFX.wav',10)
					for(var/obj/Jutsu/Elemental/Raiton/Z in src.loc)
						if(Z.JutsuLevel*0.5>src.JutsuLevel)
							del(src)
						else
							del(Z)
					for(var/obj/Jutsu/Explosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
					for(var/obj/Jutsu/SmallExplosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
			spawn(30)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/mob/O=src.Owner
				var/damage=M.Max_Vitality*0.2
				if(O.Gust) damage=damage+damage*0.05
				if(O.Whirlwind) damage=damage+damage*0.1
				if(O.Storm) damage=damage+damage*0.2
				if(O.Tornado) damage=damage+damage*0.4
				if(O.Hurricane) damage=damage+damage*0.8
				if(O.CurrentOn) damage+=damage;O.CurrentOn=0
				M.DamageProc(damage,"Health",O)
				if(M.Current)
					M.CurrentOn++;spawn(30)
						M.CurrentOn--
				if(M.RaiArmor)
					M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
				viewers()<<sound('SFX/Slice.wav',0,0,1)
				spawn()
					M.Bloody();M.Bloody();M.Bloody()
				src.loc=M.loc
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	WindScytheParts
		layer = MOB_LAYER+2
		density = 1
		A
			icon_state="F3,1"
			pixel_x = -32
			pixel_y = 64
		B
			icon_state="F3,2"
			pixel_y = 64
		C
			icon_state="F3,3"
			pixel_x = 32
			pixel_y = 64
		F
			icon_state="F2,1"
			pixel_x = -32
			pixel_y = 32
		G
			icon_state="F2,2"
			pixel_y = 32
		H
			icon_state="F2,3"
			pixel_x=32
			pixel_y=32
		D
			icon_state="F1,1"
			pixel_x=-32
		E
			icon_state="F1,3"
			pixel_x=32
	WindScythe
		icon_state="F1,2"
		Element = "Fuuton"
		layer = MOB_LAYER+2
		density = 1
		JutsuLevel=1
		var/Capacity=10
		New()
			..()
			overlays+=/obj/Jutsu/Elemental/Fuuton/WindScytheParts/A;overlays+=/obj/Jutsu/Elemental/Fuuton/WindScytheParts/B;overlays+=/obj/Jutsu/Elemental/Fuuton/WindScytheParts/C;overlays+=/obj/Jutsu/Elemental/Fuuton/WindScytheParts/D;overlays+=/obj/Jutsu/Elemental/Fuuton/WindScytheParts/E;overlays+=/obj/Jutsu/Elemental/Fuuton/WindScytheParts/F;overlays+=/obj/Jutsu/Elemental/Fuuton/WindScytheParts/G;overlays+=/obj/Jutsu/Elemental/Fuuton/WindScytheParts/H
			spawn()
				while(src)
					spawn(8)
						src.SoundEngine('SFX/WindSFX.wav',10)
					sleep(1)
					var/mob/O=src.Owner
					for(var/mob/M in oview(1,src))
						if(!M.Mogu)
							if(M.sphere)
								viewers()<<sound('SFX/Guard.wav',0);return
							var/damage=rand(M.Max_Vitality*0.03,M.Max_Vitality*0.05)
							if(O.Gust) damage=damage+damage*0.05
							if(O.Whirlwind) damage=damage+damage*0.1
							if(O.Storm) damage=damage+damage*0.2
							if(O.Tornado) damage=damage+damage*0.4
							if(O.Hurricane) damage=damage+damage*0.8
							if(O.CurrentOn) damage+=damage;O.CurrentOn=0
							if(M.Current)
								M.CurrentOn++;spawn(30)
									M.CurrentOn--
							spawn()
								M.Bloody();M.Bloody();M.Bloody();M.Bloody()
							M.DamageProc(damage,"Health",O)
							if(M.RaiArmor)
								M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
					for(var/obj/Jutsu/Elemental/Raiton/Z in src.loc)
						if(Z.JutsuLevel*0.5>src.JutsuLevel)
							del(src)
						else
							del(Z)
					for(var/obj/Jutsu/Explosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
					for(var/obj/Jutsu/SmallExplosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
			spawn(30)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.sphere)
					viewers()<<sound('SFX/Guard.wav',0);return
				var/damage=rand(M.Max_Vitality*0.03,M.Max_Vitality*0.05)
				view(M) << "[M] was hit by Wind Scythe for [damage] damage!!"
				spawn()
					M.Bloody();M.Bloody();M.Bloody();M.Bloody()
				step(M,src.dir)
				M.DamageProc(damage,"Health",O)
				if(M.RaiArmor)
					M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0

	Gust
		icon_state = "(air)"
		density=0
		layer=MOB_LAYER+1
		var/Capacity=10
		var
			Super=0
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					var/mob/O=src.Owner
					for(var/mob/M in src.loc)
						if(M.Mogu)
							return
						if(M!=O)
							var/HitBackRange=5
							if(Super)
								HitBackRange=10
							M.HitBack(HitBackRange,src.dir)
							if(M.RaiArmor)
								M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
			spawn(30)
				del(src)
		Move()
			var/obj/Jutsu/Elemental/Fuuton/Gust/L=new();L.loc=src.loc;L.dir=src.dir;L.Owner=src.Owner
			..()
	Whirlwind
		icon_state = "Whirlwind"
		density=0
		layer=MOB_LAYER+1
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					spawn(8)
						src.SoundEngine('SFX/WindSFX.wav',10)
					var/mob/O=src.Owner
					for(var/mob/M in oview(4))
						if(M!=src.Owner)
							step_towards(M,src)
					for(var/mob/M in src.loc)
						if(M!=src.Owner)
							M.DamageProc(50,"Stamina",O)
							if(prob(5))
								M.DamageProc(25,"Health",O)
							if(prob(5))
								M.HitBack(10,get_dir(src,M))
							if(M.RaiArmor)
								M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
			spawn(30)
				del(src)
	Wind_Needle
		icon_state="Dot"
		density = 1
		layer=MOB_LAYER+1
		var/Capacity=10
		New()
			src.pixel_x+=rand(8,16)
			src.pixel_y+=rand(8,16)
			..()
			spawn()
				while(src)
					for(var/obj/Jutsu/Z in oview(1,src))
						del(src)
			spawn(50)
				del(src)
		Bump(A)
			..()
			if(istype(A,/obj/Jutsu/Elemental/Raiton/ChidoriSenbon/))
				var/obj/Jutsu/Elemental/Raiton/ChidoriSenbon/AC=A
				src.loc=AC.loc
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				var/damage=rand(10,35)

				M.DamageProc(damage,"Health",O)
				M.SoundEngine('SFX/Slice.wav',100)

				if(prob(45))
					spawn() M.Bloody()

				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				var/obj/ZZ=A
				if(ZZ.density)
					del(src)
	Shout
		icon_state="Dot"
		density=1
		New()
			..()
			spawn()
				src.SoundEngine('SFX/WindSFX.wav',10)
			spawn(20)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				spawn(1) M.HitBack(14,src.dir)
				src.SoundEngine('SFX/HitStrong.wav',10)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					src.SoundEngine('SFX/HitStrong.wav',10)
					del(src)
			if(istype(A,/obj/))
				src.SoundEngine('SFX/HitStrong.wav',10)
				del(src)
	AirBall
		icon_state = "KazeDangan(Projectile)"
		density=1
		var/Capacity=10
		proc
			Explode()
				var/turf/X=src.loc
				spawn() PushBackOfEpicProportions(src.Owner,1,X)
		New()
			..()
			spawn()
				while(src)
					spawn(8)
						src.SoundEngine('SFX/WindSFX.wav',10)
					sleep(1)
					for(var/obj/Jutsu/Elemental/Raiton/Z in src.loc)
						if(Z.JutsuLevel*0.5>src.JutsuLevel)
							del(src)
						else
							del(Z)
					for(var/obj/Jutsu/Explosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)
					for(var/obj/Jutsu/SmallExplosion/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(src)

			spawn(30)
				del(src)
		Del()
			src.Explode()
			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/mob/O=src.Owner;var/damage=round(rand(src.Capacity*85,src.Capacity*125))
				if(O.Gust) damage=damage+damage*0.05
				if(O.Whirlwind) damage=damage+damage*0.1
				if(O.Storm) damage=damage+damage*0.2
				if(O.Tornado) damage=damage+damage*0.4
				if(O.Hurricane) damage=damage+damage*0.8
				damage=damage/(M.Endurance/3)
				M.DamageProc(damage,"Stamina",O)
				spawn() M.SoundEngine('SFX/HitStrong.wav',10)
				if(M.RaiArmor)
					M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0
				view(M)<<output("<font color=white>[M] was by the ball of air!([damage])</font>","Attack")
				spawn(1) M.HitBack(4,src.dir)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob/var/tmp
	Like_The_Wind=0
	Razor_Hand=0
	Pressure_Hand=0
	Pressure_Feet=0
	Razor_Feet=0
	WindStop=0
mob/proc
	Pressure_Hand()
		src.ChakraDrain(200)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		src<<"Wind Chakra begins to circle your hands!"
		src.Pressure_Hand=1
		src.overlays-='Icons/Player/Jutsu/PressureHand.dmi'
		src.overlays+='Icons/Player/Jutsu/PressureHand.dmi'
		while(src.Pressure_Hand)
			src.Chakra-=rand(10,30)
			sleep(rand(10,30))
		src.overlays-='Icons/Player/Jutsu/PressureHand.dmi'
	Razor_Hand()
		src.ChakraDrain(200)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		src<<"Wind Chakra begins to cover the very tips of your hands, like sharp blades!"
		src.Razor_Hand=1
		while(src.Razor_Hand)
			src.Chakra-=rand(30,50)
			sleep(rand(10,30))

	Pressure_Feet()
		src.ChakraDrain(200)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		src<<"Wind Chakra begins to circle your Feet!"
		src.Pressure_Feet=1
		while(src.Pressure_Feet)
			src.Chakra-=rand(10,30)
			sleep(rand(10,30))
	Razor_Feet()
		src.ChakraDrain(200)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		src<<"Wind Chakra begins to cover the very tips of your Feet, like sharp blades!"
		src.Razor_Feet=1
		while(src.Razor_Feet)
			src.Chakra-=rand(30,50)
			sleep(rand(10,30))
	Like_The_Wind()
		src.ChakraDrain(5000)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		src.Like_The_Wind=1;src<<"Wind Chakra helps you push off the ground!"
		spawn(30)
			src.Like_The_Wind=0

	Whispering_Air()
		src.ChakraDrain(5000)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		var/mob/M=src.target
		var/Message=input(src,"Type in a message.","Message")
		spawn(50)
			M<<"You hear words in the wind."
			M<<"<b><i>[Message]</i></b>"
	Daitoppa()
		if(src.UsingDaitoppa)
			for(var/obj/Jutsu/Elemental/Fuuton/Fdaitoppa/A in view(2,src))
				if(A.Owner==src)
					walk(A,src.dir)
			src.UsingDaitoppa=0;src.doingG=0;src.icon_state="";src.Frozen=0
			src.overlays-='Icons/Jutsu/FuutonTechniques.dmi'
		src.ChakraDrain(10000)
		src.Handseals(5,"Fuuton")
		if(src.HandsSlipped) return
		src.icon_state="Katon";src.doingG=1;src.Frozen=1;src.UsingDaitoppa=1
		src.overlays-='Icons/Jutsu/FuutonTechniques.dmi';src.overlays+='Icons/Jutsu/FuutonTechniques.dmi'
		spawn(30)
			src.icon_state="";src.doingG=0;src.Frozen=0;src.UsingDaitoppa=0
			src.overlays-='Icons/Jutsu/FuutonTechniques.dmi'
		var/obj/Jutsu/Elemental/Fuuton/Fdaitoppa/K=new();K.icon_state="";K.dir=src.dir;K.loc=src.loc;K.dir=src.dir;K.Capacity=src.Capacity;K.Owner=src;step(K,src.dir);sleep(1);step(K,src.dir)
		src<<"By pressing the Skillcard again, you can shoot the gust of wind as a projectile!"
	Power_Shout()
		src.ChakraDrain(2000)
		src.Handseals(15,"Fuuton")
		if(src.HandsSlipped) return
		src.icon_state="Katon"
		spawn(10)
			src.icon_state=""
		var/obj/Jutsu/Elemental/Fuuton/Shout/F=new();F.loc=src.loc;F.Owner=src;F.dir=src.dir;walk(F,src.dir)
	RenkuudanJutsu()
		src.ChakraDrain(75000)
		src.Handseals(20,"Fuuton")
		if(src.HandsSlipped) return
		src.icon_state="Katon"
		spawn(20)
			src.icon_state=""
		var/obj/Jutsu/Elemental/Fuuton/FuutonRenkuudan/K=new();K.loc=usr.loc;K.dir=usr.dir;K.name="[usr]";K.Owner=usr;walk(K,usr.dir);K.Capacity=src.Capacity

	Atsugai()
		src.ChakraDrain(100000)
		src.Handseals(25,"Fuuton")
		if(src.HandsSlipped) return
		src.icon_state="Katon";src.Frozen=1
		spawn(100)
			src.icon_state="";src.Frozen=0
		for(var/turf/T in range(5,src))
			if(src.dir==NORTH||src.dir==SOUTH)
				if(T.y==src.y)
					var/obj/Jutsu/Elemental/Fuuton/Gust/A=new();A.name="[src]";A.Owner=src;A.Capacity=src.Capacity;A.JutsuLevel=src.Capacity;A.loc=T;A.dir=src.dir;walk(A,src.dir);A.Super=1
			if(src.dir==WEST||src.dir==EAST)
				if(T.x==src.x)
					var/obj/Jutsu/Elemental/Fuuton/Gust/A=new();A.name="[src]";A.Owner=src;A.Capacity=src.Capacity;A.JutsuLevel=src.Capacity;A.loc=T;A.dir=src.dir;walk(A,src.dir);A.Super=1
		spawn(100)
			src.icon_state="";src.Frozen=0
			for(var/obj/Jutsu/Elemental/Fuuton/Gust/C in world)
				if(C.Owner==src)
					del(C)
	Wind_Needles()
		src.ChakraDrain(2000)
		src.Handseals(15,"Fuuton")
		if(src.HandsSlipped) return
		src.icon_state="Katon"
		spawn(100)
			src.icon_state=""
		while(src.icon_state=="Katon")
			var/obj/Jutsu/Elemental/Fuuton/Wind_Needle/F=new();F.loc=src.loc;F.Owner=src;F.dir=src.dir
			var/D=rand(1,3)
			if(D==1)
				F.dir=turn(F.dir,45);step(F,F.dir);F.dir=src.dir
			if(D==2)
				F.dir=turn(F.dir,-45);step(F,F.dir);F.dir=src.dir
			walk(F,F.dir)
			sleep(10)
	FuutonVacuumSphere(Uses)
		src.ChakraDrain(30000)
		src.Handseals(15,"Fuuton")
		if(src.HandsSlipped) return
		src.Frozen=1
		spawn(2)
			src.Frozen=0
			var/X=Uses*0.1
			if(X<1) X=1
			if(X>5) X=5
			while(X>0)
				src.icon_state="Katon"
				var/d=0
				var/obj/Jutsu/Elemental/Fuuton/VacuumSphere/K=new();K.name="[src]";K.loc=src.loc;K.loc=get_step(K,d);K.Capacity=src.Capacity;K.dir=src.dir;K.Owner=src;walk(K,src.dir);K.JutsuLevel=src.Capacity
				if(X==4) d=turn(src.dir,45)
				if(X==3) d=turn(src.dir,-45)
				X--;sleep(1)
			src.icon_state=""
	Vacuum_Wave()
		src.ChakraDrain(30000)
		src.Handseals(15,"Fuuton")
		if(src.HandsSlipped) return
		var/A=1
		src<<"You begin to spin!"
		while(A<8)
			src.icon_state="Katon"
			src.dir=A
			var/obj/Jutsu/Elemental/Fuuton/KazeKiri/K=new();K.name="[src]";K.loc=src.loc;K.dir=src.dir;K.Owner=src;walk(K,src.dir);K.JutsuLevel=src.Capacity;K.Capacity=src.Capacity
			A++
			sleep(1)
		src.icon_state=""
	Vacuum_Great_Sphere()
		src.ChakraDrain(30000)
		src.Handseals(15,"Fuuton")
		if(src.HandsSlipped) return

		src.icon_state="katon"
		var/obj/Jutsu/Elemental/Fuuton/Fdaitoppa/K=new();K.density=1;K.loc=src.loc;K.dir=src.dir;K.Capacity=src.Capacity;K.Owner=src;step(K,src.dir);sleep(1);step(K,src.dir)

		sleep(20)
		src.icon_state=""





/*
	FuutonSenbonDice(Uses)
		src.ChakraDrain(10000)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		for(var/obj/WEAPONS/Senbon/A in view(10,src))
			if(A.icon=='Icons/Senbon.dmi'&&A.Owner==src)
				if(Uses>500)
					A.TilesA+=1
					A.TilesA=A.TilesA*4
				if(Uses>100)
					A.TilesA+=1
					A.TilesA=A.TilesA*3
				else
					A.TilesA+=1
					A.TilesA=A.TilesA*2*/
	Wind_Stop()
		src.ChakraDrain(2500)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		src.icon_state="block"
		sleep(2)
		src.icon_state="hands out"
		src.WindStop=1;spawn(1)
			src.WindStop=0
		spawn(3)
			src.icon_state=""
		walk(src,0)





	WindTrick()
		src.ChakraDrain(5000)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		var/A=1+src.Wind_Trick_Range
		src.icon_state="block"
		sleep(3)
		/*
		for(var/obj/WEAPONS/Z in oview((5+A)))
			Z.dir=get_dir(src,Z);Z.TilesA+=A
	*/
		src.icon_state="hands out"
		spawn(3)
			src.icon_state=""
		var/HitBackRange=1
		HitBackRange=round(HitBackRange+src.Wind_Trick_Force)
		src.SoundEngine('SFX/WindSFX.wav',10)
		for(var/mob/M in oview((5+A)))
			spawn()
				var/Mdir=get_dir(M,src)
				M<<"You feel a strong wind turrent pushing you!"
				if(Mdir==NORTH)
					M.dir=SOUTH
				if(Mdir==EAST)
					M.dir=WEST
				if(Mdir==WEST)
					M.dir=EAST
				if(Mdir==SOUTH)
					M.dir=NORTH
				if(Mdir==NORTHEAST)
					M.dir=SOUTHWEST
				if(Mdir==SOUTHWEST)
					M.dir=NORTHEAST
				if(Mdir==NORTHWEST)
					M.dir=SOUTHEAST
				if(Mdir==SOUTHEAST)
					M.dir=NORTHWEST
				M.HitBack(HitBackRange,M.dir)
		if(prob(50)&&!src.Wind_Trick_Range)
			src.PPasives_Add("Elemental/Wind_Style_Passives/Wind_Trick_Passives/Wind_Trick_Range")
		if(prob(50)&&!src.Wind_Trick_Force)
			src.PPasives_Add("Elemental/Wind_Style_Passives/Wind_Trick_Passives/Wind_Trick_Force")
	AirDash()
		if(src.Frozen||src.FrozenBind!="")
			return
		src.ChakraDrain(10000)
		src<<"You increase your speed with a dash of swift air."
		src.Sprinting=1
		step(src,src.dir);sleep(1);step(src,src.dir);sleep(1)
		if(prob(50))
			step(src,src.dir)
	Gust()
		src.ChakraDrain(10000)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		src.icon_state="blast";src.Frozen=1;var/obj/Jutsu/Elemental/Fuuton/Gust/A=new();A.loc=src.loc;walk(A,src.dir);A.Owner=src
		spawn(15)
			src.icon_state=""
			src.Frozen=0
			for(var/obj/Jutsu/Elemental/Fuuton/Gust/C in world)
				if(C.Owner==src)
					del(C)
	SpinningWind(Uses)
		var/mob/M=src.target
		src.ChakraDrain(5000)
		src.Handseals(1,"Fuuton")
		if(src.HandsSlipped) return
		var/A=Uses
		if(A>10) A=10
		if(A<1) A=1
		if(M in oview(A))
			if(M.dir==NORTH)
				M.dir=EAST;return
			if(M.dir==EAST)
				M.dir=SOUTH;return
			if(M.dir==SOUTH)
				M.dir=WEST;return
			if(M.dir==WEST)
				M.dir=NORTH;return
			if(M.dir==NORTHEAST)
				M.dir=SOUTHEAST;return
			if(M.dir==SOUTHEAST)
				M.dir=SOUTHWEST;return
			if(M.dir==SOUTHWEST)
				M.dir=NORTHWEST;return
			if(M.dir==NORTHWEST)
				M.dir=NORTHEAST;return
	Whirlwind()
		if(src.InGarou||src.FrozenBind)
			return
		else
			src.ChakraDrain(1000)
			src.Handseals(1,"Fuuton")
			if(src.HandsSlipped) return
			src.Frozen=1;src.firing=1
			src<<"You begin to spin!"
			var/XC=8
			while(XC>0)
				src.dir++
				if(src.dir>8)
					src.dir=1
				XC--
				sleep(1)
			src.Frozen=0;src.firing=0
			var/obj/Jutsu/Elemental/Fuuton/Whirlwind/A=new();A.Owner=src;A.loc=src.loc;walk(A,src.dir)
	FuutonKazeDanganzz()
		src.ChakraDrain(10000)
		src.Handseals(10,"Fuuton")
		if(src.HandsSlipped) return
	//	if(prob(50))
	//		view()<<"<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: Fuuton: Kaze Dangan No Jutsu!"
		flick("Attack1",src);src.Frozen=1
		spawn(2)
			src.Frozen=0;var/obj/Jutsu/Elemental/Fuuton/KazeDangan/K=new();K.name="[src]";K.loc=src.loc;K.Capacity=src.Capacity;K.dir=src.dir
			K.Owner=src;walk(K,src.dir);K.JutsuLevel=src.Capacity

	FuutonReppushou()
		src.ChakraDrain(10000)
		src.Handseals(5,"Fuuton")
		if(src.HandsSlipped) return
	//	if(prob(50))
	//		view()<<"<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: Fuuton: Reppushou No Jutsu!"
		if(src.dir==NORTHEAST||src.dir==SOUTHEAST) src.dir=EAST
		if(src.dir==NORTHWEST||src.dir==SOUTHWEST) src.dir=WEST
		var/TheRange=2+src.Heavy_Wind
		for(var/turf/T in range(TheRange,src))
			if(src.dir==NORTH||src.dir==SOUTH)
				if(T.y==src.y)
					var/obj/Jutsu/Elemental/Fuuton/Reppushou/K=new();K.name="[src]";K.loc=T;K.Capacity=src.Capacity;K.dir=src.dir;K.Owner=src;walk(K,src.dir);K.JutsuLevel=src.Capacity
			if(src.dir==WEST||src.dir==EAST)
				if(T.x==src.x)
					var/obj/Jutsu/Elemental/Fuuton/Reppushou/K=new();K.name="[src]";K.loc=T;K.Capacity=src.Capacity;K.dir=src.dir;K.Owner=src;walk(K,src.dir);K.JutsuLevel=src.Capacity
		if(prob(50)&&!src.Heavy_Wind)
			src.PPasives_Add("Elemental/Wind_Style_Passives/Gale_Wind_Palm_Passives/Heavy_Wind")


	KazeNoYaibaJutsu()
		if(usr.firing||usr.Frozen||usr.FrozenBind!="")
			return
		else
			if(src.target)
				src.dir=get_dir(src,src.target)
			flick("Attack1",src)
			spawn() src.SoundEngine('SFX/WindSFX.wav',10)
			sleep(5)
			viewers()<<sound('SFX/AttackSwish1.wav',0)
			for(var/mob/M in get_step(src,src.dir))
				if(M.Mogu)
					return
				if(M.sphere|Kaiten||M.ingat||M.intank)
					src<<"Your attack doesn't affect [M]!";return
				else
					src.ChakraDrain(10000)
					src<<"You slash [M] with a sword made of Wind!"
					var/damage=0
					var/C=rand(0,100)
					if(C>20)
						damage=round(rand(M.Max_Vitality*0.2,M.Max_Vitality*0.4))
					if(C>50)
						damage=round(rand(M.Max_Vitality*0.4,M.Max_Vitality*0.6))
					if(C>80)
						damage=round(rand(M.Max_Vitality*0.6,M.Max_Vitality*0.8))
					if(prob(45)&&damage>0)
						damage=damage*2
						src<<"Critical hit!"
					if(damage==0)
						M<<"You skillfully dodge the attack."
						src<<"[M] skillfully dodged the attack!?"
					view()<<"[src] hits [M] with a Blade of Wind for [damage] damage!"
					M.DamageProc(damage,"Health",src)
					spawn()M.Bloody();spawn()M.Bloody()
					if(M.RaiArmor)
						M.overlays-='Icons/Jutsu/RaiArmor.dmi';M.tempmix='Icons/Jutsu/ChakraAura.dmi';M.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);M.overlays-=Q;M.RaiArmor=0;M.Touei=0

	FuutonAirBall()
		src.ChakraDrain(10000)
		src.Handseals(0,"Fuuton")
		if(src.HandsSlipped) return
		flick("Attack1",src);src.Frozen=1
		spawn(2)
			src.Frozen=0;var/obj/Jutsu/Elemental/Fuuton/AirBall/K=new();K.name="[src]";K.loc=src.loc;K.Capacity=src.Capacity;K.dir=src.dir
			K.Owner=src;walk(K,src.dir);K.JutsuLevel=src.Capacity




	FuutonKazeKiri()
		src.ChakraDrain(15000)
		src.Handseals(4,"Fuuton")
		if(src.HandsSlipped) return
		src.icon_state="Katon"
		spawn(20)
			src.icon_state=""
		var/obj/Jutsu/Elemental/Fuuton/KazeKiri/K=new();K.name="[src]";K.loc=src.loc;K.dir=src.dir;K.Owner=src;walk(K,src.dir);K.JutsuLevel=src.Capacity;K.Capacity=src.Capacity

	KazeGai()
		src.ChakraDrain(25000)
		src.Handseals(50,"Fuuton")
		if(src.HandsSlipped) return
		var/obj/Jutsu/Elemental/Fuuton/WindScythe/K=new();K.loc=src.loc;K.JutsuLevel=src.Capacity;K.dir=src.dir;K.name="[src]";K.Owner=src;walk(K,src.dir)
		if(src.dir==WEST) K.pixel_y=-32
		if(src.dir==EAST) K.pixel_y=-32

