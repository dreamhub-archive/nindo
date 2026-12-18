mob/var/tmp
	InvulnerableToFire=0
	Ghit=0
	doingG=0
	InfernoBody=0

	Fire_Hand=0
	Heat_Maintenance=0

	Palm_CombustionOn=1
	Palm_CombustionCharge=0

	Flame_Avatar=0
mob/proc/GHitDrain()
	while(src.Ghit>0) src.Ghit--;sleep(1)
obj/Jutsu/Elemental/Katon
	icon='Icons/Jutsu/KatonTechniques.dmi'
	Element="Katon"
	proc/RandomFlameProc(Color,PixelY,PixelX,Yvar,Xvar,Dir=SOUTH,Number1=1,Number2=3)
		if(Color=="Orange")
			var/a=rand(Number1,Number2)
			while(a>0)
				var/obj/Jutsu/Elemental/Katon/Fire/F=new()
				F.pixel_y=rand(PixelY,PixelY+Yvar)
				F.pixel_x=rand(PixelX,PixelX+Xvar)
				F.dir=Dir
				src.overlays+=F
				a--
		if(Color=="Blue")
			var/a=rand(Number1,Number2)
			while(a>0)
				var/obj/Jutsu/Elemental/Katon/Fire2/F=new()
				F.pixel_y=rand(PixelY,PixelY+Yvar)
				F.pixel_x=rand(PixelX,PixelX+Xvar)
				F.dir=Dir
				src.overlays+=F
				a--
	Fire2
		icon='Icons/Jutsu/BKatonTechniques.dmi'
		layer=MOB_LAYER+3
		icon_state="Fire"
		New()
			..()
			spawn(20)
				del(src)
			for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
				del(src)
			for(var/mob/M in oview(1,src))
				spawn()
					var/mob/O=src.Owner
					if(M.Kaiten||M.sphere)
						return
					if(M==O) return
//					if(M.UsingDomu)
//						return
					if(M.InvulnerableToFire) return
					M.DamageProc(rand(35,50),"Stamina",O)
					M.DamageProc(rand(35,50),"Health",O)
					if(M.Burning<100&&prob(10+O.Burn_Baby))
						M.Burning+=rand(1,3)
	Fire
		layer=MOB_LAYER+3
		icon_state="Fire"
		New()
			..()
			spawn(20)
				del(src)
			for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
				del(src)
/*			for(var/obj/NinjaEquipment/TheWires/W in oview(1,src))
				spawn()
					sleep(1)
					if(W)
						W.BurnWire()*/
			for(var/mob/M in oview(1,src))
				spawn()
					var/mob/O=src.Owner
					if(M.Kaiten||M.sphere)
						return
					if(M==O) return
//					if(M.UsingDomu)
//						return
					if(M.InvulnerableToFire) return
					M.DamageProc(rand(35,50),"Stamina",O)
					M.DamageProc(rand(35,50),"Health",O)
					if(M.Burning<100&&prob(10+O.Burn_Baby))
						M.Burning+=rand(1,3)
	GoukakyuuTail
		icon_state="Tail"
		layer = MOB_LAYER+3
		New()
			..()
			spawn()
				var/mob/O=src.Owner
				if(O&&O.Blue_Fire)
					src.icon='Icons/Jutsu/KatonGoukakyuu2B.dmi'
			spawn(34)
				del(src)
	Smokescreen
		icon_state="Smokescreen"
		layer=MOB_LAYER+3
		JutsuLevel=1
		dir=SOUTH
		density=0
		opacity=1
		var
			BurningAsh=0
		New()
			..()
			spawn(100)
				del(src)
	Goukakyuu
		icon='Icons/Jutsu/KatonGoukakyuu2.dmi'
		icon_state="5"
		layer=MOB_LAYER+2
		JutsuLevel=1
		dir=SOUTH
		pixel_x=-32
		pixel_y=-32
		var
			IsGFMA=0
			Capacity=10
		New()
			..()
			spawn()
				while(src&&src.Owner)
					var/mob/O=src.Owner
					if(O&&O.Blue_Fire)
						src.icon='Icons/Jutsu/KatonGoukakyuu2B.dmi'
					sleep(2)
				//	spawn(8)
					spawn()
						for(var/mob/M in oview(10))
							spawn()
								if(M.client) M.client.sound_system.PlaySound('SFX/FireSFX.wav',src.loc)
					//	src.SoundEngine('SFX/FireSFX.wav',10,rand(1,100))
					var/DamageRangingField=1
					if(O.Magma)
						DamageRangingField=2
					if(IsGFMA==1)
						for(var/mob/M in oview(0,src))
							step(M,src.dir)
					spawn(1)
						for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
							spawn()
								del(src)
							sleep(1)
						for(var/obj/Jutsu/Toad_Oil/E in oview(DamageRangingField,src))
							for(var/turf/TT in cardinal(src))
								var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new()
								AA.loc=TT;AA.Capacity=src.Capacity*1.25;AA.Owner=src.Owner
							del(E)
						for(var/obj/Jutsu/Elemental/E in oview(DamageRangingField,src))
							spawn()
								var/damage=round(src.Capacity*pick(0.9,1))
								damage=damage*2
					//			if(O.Powerful) damage+=(O.Capacity)
								if(E.Element=="Mokuton"||E.Element=="Hyouton"||E.Element=="Doton")
									if(E.Element=="Mokuton"||E.Element=="Hyouton")
										damage*=2
									if(E.Element=="Doton")
										damage/=10
									E.DamageProc((damage),"Stamina",O)
								if(E.Element=="Fuuton")
									O.InvulnerableToFire=1
									spawn(30)
										O.InvulnerableToFire=0
									for(var/turf/TT in cardinal(src))
										var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new()
										AA.loc=TT;AA.Capacity=src.Capacity/2;AA.Owner=src.Owner
									del(E)
								if(E.Element=="Suiton")
									spawn()
										if((E.JutsuLevel*2)>src.JutsuLevel)
											del(src)
										else
											del(E)
							sleep(1)

						//	for(var/obj/NinjaEquipment/TheWires/W in oview(1,src))
						///		spawn()
						//			sleep(1)
						//			if(W)
					///					W.BurnWire()
					spawn(1)
						for(var/mob/M in oview(DamageRangingField,src))
							spawn()
								if(!M) continue
								if(M.Kaiten||M.sphere||M.Mogu||M.UsingDomu||M.InvulnerableToFire||M.NotGettingBurnt) return
								if(M==O&&M.name=="Boss(NPC)") return
								if(M.PaperStyleDance)
									M.PaperStyleDance=0
								if(M.Ghit<=0)
									var/damage=round(src.Capacity*pick(0.9,1))
									if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi')
										damage*=2
		//							if(O.Powerful) damage+=(O.Capacity)
									if(M.Clan=="Ketsueki")
										damage=damage*1.5
									if(M.Clan=="Hoshigaki")
										M.thirst+=1
									damage=damage*2
									damage+=O.Heated_Soul+O.Burning_Passion
									damage=((damage-M.Heat_Maintenance)-M.Fire_Resistance)
									if(damage<=0)
										damage=0
									if(M.Flame_God&&src.icon!='Icons/Jutsu/BKatonTechniques.dmi')
										damage=damage/2

									if(damage>220+O.Overheat)
										damage=220+O.Overheat

									if(M.Burning<100&&prob(10+O.Burn_Baby))
										M.Burning+=rand(1,3)
									view(M)<<output("<font color=red>[M] has been hit by the flames for [damage] damage!</font>","Attack")
									M.DamageProc((damage*(2/5)),"Stamina",O)
									if(M/*&&!M.BoneMembrane*/)
										M.DamageProc((damage*(3/5)),"Health",O)
									if(M)
										M.Ghit=5;M.GHitDrain()
								sleep(1)

					sleep(8)
				del(src)
			spawn(rand(45,75))
			//	if(prob(50))
			//		src.CreateSmoke("Light")
				del(src)
	Gouenkyuu
		icon='Icons/Jutsu/KatonGoukakyuu2.dmi'
		icon_state="5"
		JutsuLevel=1
		layer=MOB_LAYER+2
		dir=NORTH
		density=1
		pixel_x=-32
		pixel_y=-32
		var/Capacity=10
		var/Pushes=0
		var/PushCap=15//This is how many times it pushes the person backfore exploding
		New()
			..()
			spawn()
				var/mob/O=src.Owner
				if(O&&O.Blue_Fire)
					src.icon='Icons/Jutsu/KatonGoukakyuu2B.dmi'

				while(src)
					sleep(1)
			//			src.SoundEngine('FireSFX.wav',10)
					for(var/mob/M in view(2,src))
						spawn()
							M.Frozen=1
							step(M,src.dir);M.DamageProc(O.Capacity*0.5,"Health",O);
							Pushes+=1
							sleep(1)
							if(Pushes>=PushCap)
								M.Frozen=0
								del(src)
					if(Pushes>=PushCap)
						del(src)
					var/DamageRangingField=1
					if(O.Magma)
						DamageRangingField=2
					spawn(1)
						for(var/mob/M in oview(DamageRangingField,src))
							if(!M) continue
							if(M.Kaiten) return
							if(M.Mogu) return
							if(M.InvulnerableToFire) return
							if(M.PaperStyleDance)
								M.PaperStyleDance=0
							if(M.InvulnerableToFire||M.NotGettingBurnt) return
							if(M.Ghit<=0&&M!=O)
								var/damage=round(src.Capacity*2.3)
								if(M.Clan=="Ketsueki")
									damage=damage*2
								damage=damage*2
								damage+=O.Heated_Soul+O.Burning_Passion
								damage=((damage-M.Heat_Maintenance)-M.Fire_Resistance)
								if(damage<=0)
									damage=0
								if(M.Flame_God&&src.icon!='Icons/Jutsu/BKatonTechniques.dmi')
									damage=damage/2

								if(damage>220+O.Overheat)
									damage=220+O.Overheat

								if(M.Burning<100&&prob(10+O.Burn_Baby))
									M.Burning+=rand(1,3)

								view(M)<<output("<font color=red>[M] has been hit by the flames for [damage] damage!</font>","Attack")

								M.DamageProc(damage,"Stamina",O)
								if(!M.BoneMembrane)
									M.DamageProc(damage,"Health",O)
								M.Ghit=5;M.GHitDrain()
					for(var/obj/Jutsu/Toad_Oil/E in oview(DamageRangingField,src))
						for(var/turf/TT in cardinal(src))
							var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new()
							AA.loc=TT;AA.Capacity=src.Capacity*1.25;AA.Owner=src.Owner
						del(E)
					for(var/obj/Jutsu/Elemental/E in oview(DamageRangingField,src))
						var/damage=round(src.Capacity*pick(0.9,1))
			//			if(O.Powerful) damage+=(O.Capacity)
						if(E.Element=="Mokuton"||E.Element=="Hyouton")
							damage*=2
						if(E.Element=="Doton")
							damage/=10
						E.DamageProc((damage),"Stamina",O)
				//	for(var/obj/NinjaEquipment/TheWires/W in oview(1,src))
				///		spawn()
				//			sleep(1)
				//			if(W)
			///					W.BurnWire()
					for(var/obj/Jutsu/Elemental/Fuuton/Z in oview(DamageRangingField,src))
						O.InvulnerableToFire=1
						spawn(30)
							O.InvulnerableToFire=0
						for(var/turf/TT in cardinal(src))
							var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new()
							AA.loc=TT;AA.Capacity=src.Capacity/2;AA.Owner=src.Owner

						del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
						if((Z.JutsuLevel*2)>src.JutsuLevel)
							del(src)
						else
							del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
				//	for(var/obj/Jutsu/Paper/A in oview(DamageRangingField,src))
				//		del(src)
					sleep(2)
				spawn(500)
					del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				step(M,src.dir)
				M.Frozen++
				spawn(3)
					M.Frozen--
				Pushes+=1
				if(Pushes>=PushCap)
					M.Frozen=0
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	katonG
		icon_state="housenka"
		density=1
		var
			WillOWisp=0
			Capacity=10
			ExplodingNature=0
		New(Pwner)
			..()
			var/mob/O=Pwner
			if(O&&O.Blue_Fire)
				src.icon='Icons/Jutsu/BKatonTechniques.dmi'
			if(src.WillOWisp)
				src.icon_state="WillOWisp"
			spawn()
				while(src.WillOWisp)
					for(var/mob/M in oview(2,src))
						if(src.Owner==M)
							return

						walk_towards(src,M)
					sleep(20)
			spawn(40)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.sphere) return
				if(M.Kaiten)
					if(prob(25))
						src.dir=turn(src.dir,90)
						return
					if(prob(25))
						src.dir=turn(src.dir,-90)
						return
					else
						src.dir=turn(src.dir,180)
						return
				if(src.icon_state=="Fire Ring")
					step(M,src.dir)
					var/mob/O=src.Owner
					var/damage=round(O.Capacity*1)
					damage=damage*2
					damage+=(src.ExplodingNature*3)
					if(M.Flame_God&&src.icon!='Icons/Jutsu/BKatonTechniques.dmi')
						damage=damage/2
					M.DamageProc(damage,"Health",O)
					M.DamageProc(damage,"Stamina",O)
					if(M.Burning<100&&prob(10+O.Burn_Baby))
						M.Burning+=rand(1,3)
				else
					src.loc=M.loc
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			var/Range=0
			Range+=round(src.ExplodingNature/15)
			if(Range>2)
				Range=3
			if(Range==0)
				if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
				var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=src.loc;K.Capacity=src.Capacity/2;K.Owner=src.Owner
			for(var/turf/T in oview(Range,src))
				if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
				var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=T;K.Capacity=src.Capacity/2;K.Owner=src.Owner
			..()

	KRyuuka
		icon_state="bam"
		density=1
		layer=OBJ_LAYER+3
		glide_size=16
		var/Capacity=10
		var/Cannon=0
		New(Pwner)
			..()
			var/mob/O=Pwner
			if(O.Blue_Fire) src.icon='Icons/Jutsu/BKatonTechniques.dmi'
			if(src.Cannon)
				spawn()
					while(src)
						sleep(8)
						for(var/mob/M in src.loc)
							M.DamageProc(1000,"Health",src.Owner)
							M.DamageProc(1000,"Stamina",src.Owner)
							if(M.Burning<100&&prob(10+O.Burn_Baby))
								M.Burning+=rand(1,3)
			spawn(70) del(src)
		Move()
			var/obj/Jutsu/Elemental/Katon/KRyuukaTrail/L=new();L.Cannon=src.Cannon;L.icon = src.icon;L.loc = src.loc;L.dir = src.dir;L.Owner = src.Owner
			..()
		Bump(A)
			..()
			if(ismob(A))
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/E=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/F=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/G=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/H=new()
			AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z);E.loc=locate(src.x+2,src.y,src.z);F.loc=locate(src.x-2,src.y,src.z);G.loc=locate(src.x,src.y+2,src.z);H.loc=locate(src.x,src.y-2,src.z)
			AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2;E.Capacity=src.Capacity/2;F.Capacity=src.Capacity/2;G.Capacity=src.Capacity/2;H.Capacity=src.Capacity/2
			AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner;E.Owner=src.Owner;F.Owner=src.Owner;G.Owner=src.Owner;H.Owner=src.Owner
			..()
	KRyuukaTrail
		icon_state = "trail"
		layer = OBJ_LAYER+2
		density = 1
		var/Cannon=0
		New()
			if(src.Cannon)
				spawn()
					while(src)
						sleep(8)
						for(var/mob/M in oview(1))
							M.DamageProc(350,"Health",src.Owner)
							M.DamageProc(350,"Stamina",src.Owner)
			spawn(70) del(src)
		Del()
			flick("trail die",src);sleep(3);..()
	katonEndanTrail
		icon_state = "EndanBody"
		layer=MOB_LAYER+2
		density = 0
		var
			Capacity=10;firststep=0
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					for(var/obj/Jutsu/Toad_Oil/E in oview(1,src))
						for(var/turf/TT in cardinal(src))
							var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new()
							AA.loc=TT;AA.Capacity=src.Capacity*1.25;AA.Owner=src.Owner
						del(E)
					for(var/obj/Jutsu/Elemental/Fuuton/Z in oview(1,src))
						var/mob/O=src.Owner
						O.InvulnerableToFire=1
						spawn(30)
							O.InvulnerableToFire=0
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
						if(Z.JutsuLevel+500>src.JutsuLevel)
							del(src)
						else
							del(Z)
			spawn(70) del(src)
	katonEndan
		icon_state = "EndanHead"
		layer=MOB_LAYER+2
		density=1
		var
			Capacity=10;firststep=0
		New(Pwner)
			..()
			var/mob/O=Pwner
			if(O.Blue_Fire) src.icon='Icons/Jutsu/BKatonTechniques.dmi'
			spawn()
				if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
				while(src)
					sleep(1)
					for(var/obj/Jutsu/Toad_Oil/E in oview(1,src))
						for(var/turf/TT in cardinal(src))
							var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new()
							AA.loc=TT;AA.Capacity=src.Capacity*1.25;AA.Owner=src.Owner
						del(E)
					for(var/obj/Jutsu/Elemental/Fuuton/Z in oview(1,src))
						O.InvulnerableToFire=1
						spawn(30)
							O.InvulnerableToFire=0
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
						if(Z.JutsuLevel+500>src.JutsuLevel)
							del(src)
						else
							del(Z)
			spawn(70) del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				spawn()
					var/mob/O=src.Owner
					if(M.Kaiten) return
					if(M==O&&M.name=="Boss(NPC)") return
				//	if(M.UsingDomu) return
					if(M.InvulnerableToFire) return
				//	if(M.PaperStyleDance)
				//		M.PaperStyleDance=0
					if(M.Ghit<=0)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=src.loc;K.Capacity=src.Capacity;K.Owner=src.Owner;src.loc=M.loc
						var/damage=round(src.Capacity*5.5)
						damage=damage*2
						if(damage>220+O.Overheat)
							damage=220+O.Overheat
					//	if(O.Powerful) damage+=(O.Capacity)
						if(M.Clan=="Ketsueki")
							damage=damage*1.5
						if(M.Clan=="Hoshigaki")
							M.thirst+=1

						if(M.Flame_God&&src.icon!='Icons/Jutsu/BKatonTechniques.dmi')
							damage=damage/2
						view(M)<<output("<font color=red>[M] has been hit by the flames for [damage] damage!</font>","Attack")

						M.DamageProc((damage),"Stamina",O)
						if(!M.BoneMembrane)
							M.DamageProc((damage),"Health",O)
						M.Ghit=5;M.GHitDrain();M.Death(O)

			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/Jutsu/Elemental/))
				var/obj/Jutsu/Elemental/E=A
				var/mob/O=src.Owner
				var/damage=round(src.Capacity*pick(0.9,1))
	//			if(O.Powerful) damage+=(O.Capacity)
				if(E.Element=="Mokuton"||E.Element=="Hyouton")
					damage*=2
				E.DamageProc((damage),"Stamina",O)
				del(src)
			else if(istype(A,/obj/))
				del(src)
		Move()
			var/obj/Jutsu/Elemental/Katon/katonEndanTrail/T=new()
			T.loc = src.loc;T.icon= src.icon;T.dir = src.dir;T.Owner = src.Owner
			src.firststep++
			if(!src.firststep)
				src.firststep=1
				var/mob/M=src.Owner
				T.loc=get_step(T,M.dir);T.icon_state="EndanTail"
				if(M.dir==SOUTH) T.pixel_y=16
				if(M.dir==NORTH) T.pixel_y=-16;T.layer=MOB_LAYER-1
				if(M.dir==WEST) T.pixel_x=8
				if(M.dir==EAST) T.pixel_x=-8
			if(src.firststep>1)
				if(prob(50))
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=src.loc;K.Capacity=src.Capacity;K.Owner=src.Owner
				..()
	Houka
		icon='Icons/Jutsu/KatonGoukakyuu2.dmi'
		icon_state="5"
		layer=MOB_LAYER+2
		dir=NORTH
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
						src.SoundEngine('FireSFX.wav',10)
					var/mob/O=src.Owner
					var/DamageRangingField=1
					if(O.Magma)
						DamageRangingField=2
					for(var/mob/M in oview(DamageRangingField,src))
						if(M.Kaiten) return
						if(M.Mogu) return
					//	if(M.PaperStyleDance)
					//		M.PaperStyleDance=0
						if(M.InvulnerableToFire) return
						if(M.Ghit<=0&&M!=O)
							var/damage=round(src.Capacity*1.5)
							if(M.Clan=="Ketsueki")
								damage=damage*2
							damage=((damage-M.Heat_Maintenance)-M.Fire_Resistance)
							if(damage<=0)
								damage=0
							if(M.Flame_God&&src.icon!='Icons/Jutsu/BKatonTechniques.dmi')
								damage=damage/2
					//		if(O.Powerful) damage+=(O.Capacity)
							view(M)<<output("<font color=red>[M] has been hit by the flames for [damage] damage!</font>","Attack")

							M.DamageProc((damage),"Stamina",O)
							if(!M.BoneMembrane)
								M.DamageProc((damage),"Health",O)
							M.Ghit=5;M.GHitDrain()
			///		for(var/obj/NinjaEquipment/TheWires/A in oview(DamageRangingField,src))
			//			sleep(1)
			//			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();AA.loc=locate(A.x,A.y,A.z);AA.Capacity=src.Capacity;AA.Owner=src.Owner;del(A)

					for(var/obj/Jutsu/Toad_Oil/E in oview(DamageRangingField,src))
						for(var/turf/TT in cardinal(src))
							var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new()
							AA.loc=TT;AA.Capacity=src.Capacity*1.25;AA.Owner=src.Owner
						del(E)
					for(var/obj/Jutsu/Elemental/Fuuton/Z in oview(DamageRangingField,src))
						O.InvulnerableToFire=1
						spawn(30)
							O.InvulnerableToFire=0
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
						del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
						if((Z.JutsuLevel*2)>src.JutsuLevel)
							del(src)
						else
							del(Z)
					sleep(8)
			spawn(55)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/B=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/C=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/D=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/E=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/F=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/G=new();var/obj/Jutsu/Elemental/Katon/Goukakyuu/H=new()
			AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z);E.loc=locate(src.x+2,src.y,src.z);F.loc=locate(src.x-2,src.y,src.z);G.loc=locate(src.x,src.y+2,src.z);H.loc=locate(src.x,src.y-2,src.z)
			AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2;E.Capacity=src.Capacity/2;F.Capacity=src.Capacity/2;G.Capacity=src.Capacity/2;H.Capacity=src.Capacity/2
			AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner;E.Owner=src.Owner;F.Owner=src.Owner;G.Owner=src.Owner;H.Owner=src.Owner
			..()
	Gouryuuka
		G1
			icon_state="Gouryuuka1"
			density=0
			layer=MOB_LAYER+1

		G2
			icon_state="Gouryuuka2"
			density=0
			layer=MOB_LAYER+1

		G3
			icon_state="Gouryuuka3"
			density=1
			layer=MOB_LAYER
			var/Capacity=10
			New()
				..()
				spawn(100)
					del(src)
			Move()
				var/a=rand(3,5)
				while(a>0)
					var/obj/Jutsu/Elemental/Katon/Fire/F=new()
					F.loc=src.loc
					F.icon=src.icon
					F.pixel_x=(src.pixel_x+rand(1,38))
					F.pixel_y=(src.pixel_y+rand(1,38))
					a--
				..()
			Bump(A)
				..()
				if(ismob(A))
					var/mob/M = A
					if(M.Kaiten||M.sphere)
						del(src)
					var/mob/O=src.Owner
					var/damage=round(rand(src.Capacity*3,src.Capacity*3.5))
//					if(O.Powerful) damage+=(O.Capacity*5)
					if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') damage*=2
					damage=((damage-M.Heat_Maintenance)-M.Fire_Resistance)
					if(damage<=0)
						damage=0
					if(M.Flame_God&&src.icon!='Icons/Jutsu/BKatonTechniques.dmi')
						damage=damage/2
					M.DamageProc(damage*(2/3),"Stamina",O)
					M.DamageProc(damage*(1/3),"Health",O)
					M.SoundEngine('HitStrong.wav',10)
					if(M.PaperStyleDance)
						M.PaperStyleDance=0
					view(M)<<output("<font color=red>[M] was hit by Gouryuuka!([damage])</font>","Attack")
					spawn(1) M.dir=src.dir;M.HitBack(4,src.dir)
					del(src)
				if(istype(A,/turf/))
					var/turf/T = A
					if(T.density)
						del(src)
				if(istype(A,/obj/Jutsu/Elemental/))
					var/obj/Jutsu/Elemental/E=A
					var/mob/O=src.Owner
					var/damage=round(src.Capacity*pick(0.9,1))
			//		if(O.Powerful) damage+=(O.Capacity)
					if(E.Element=="Mokuton"||E.Element=="Hyouton")
						damage*=2
					E.DamageProc((damage),"Stamina",O)
					del(src)
				else if(istype(A,/obj/))
					del(src)
			Del()
				for(var/turf/T in getcircle(src,2))
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new()
					AA.loc=T;AA.Capacity=src.Capacity/4;AA.Owner=src.Owner
				..()
		G4
			icon_state="Gouryuuka4"
			density=1
			layer=MOB_LAYER
	Zukko
		icon_state="Zukko"
		density=1
		var/Capacity=10
		var/Wrath=0
		proc/Explode()
			for(var/turf/T in oview(1,src))
				if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
				var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=T;K.Capacity=src.Capacity/2;K.Owner=src.Owner
			sleep(10)
			for(var/turf/T in oview(2,src))
				if(!(T in oview(1)))
					if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=T;K.Capacity=src.Capacity/2;K.Owner=src.Owner
			sleep(10)
			for(var/turf/T in oview(3,src))
				if(!(T in oview(2)))
					if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=T;K.Capacity=src.Capacity/2;K.Owner=src.Owner
			sleep(10)
			for(var/turf/T in oview(4,src))
				if(!(T in oview(3)))
					if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=T;K.Capacity=src.Capacity/2;K.Owner=src.Owner
			sleep(10)
			for(var/turf/T in oview(5,src))
				if(!(T in oview(4)))
					if(src.icon=='Icons/Jutsu/BKatonTechniques.dmi') src.Capacity*=2
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=T;K.Capacity=src.Capacity/2;K.Owner=src.Owner
			del(src)
		New(Pwner)
			var/mob/O=Pwner
			if(O.Blue_Fire)
				src.icon='Icons/Jutsu/BKatonTechniques.dmi'
			spawn(10)
				if(src.Wrath)
					walk(src,0)
					var/Shot=24
					var/Go=0
					while(Go<Shot)
						var/obj/Jutsu/Elemental/Katon/katonG/F=new(O)
						F.loc=src.loc;F.Owner=O;F.Capacity=O.Capacity
						F.JutsuLevel=O.Capacity
						if(Go==1||Go==9||Go==17)
							F.dir=NORTH
						if(Go==2||Go==10||Go==18)
							F.dir=NORTHEAST
						if(Go==3||Go==11||Go==19)
							F.dir=EAST
						if(Go==4||Go==12||Go==20)
							F.dir=SOUTHEAST
						if(Go==5||Go==13||Go==21)
							F.dir=SOUTH
						if(Go==6||Go==14||Go==22)
							F.dir=SOUTHWEST
						if(Go==7||Go==15||Go==23)
							F.dir=WEST
						if(Go==8||Go==16||Go==24)
							F.dir=NORTHWEST
						walk(F,F.dir)
						Go++
						sleep(1)
					del(src)
				else
					walk(src,0);src.icon_state="nonexistant";src.Explode()
			..()
		Bump(A)
			..()
			if(ismob(A)&&!src.Wrath)
				var/mob/M = A
				if(M.sphere) return
				if(M.Kaiten)
					if(prob(25))
						src.dir=turn(src.dir,90)
						return
					if(prob(25))
						src.dir=turn(src.dir,-90)
						return
					else
						src.dir=turn(src.dir,180)
						return
				walk(src,0);src.icon_state="nonexistant";src.Explode()
			if(istype(A,/turf/)&&!src.Wrath)
				var/turf/T = A
				if(T.density)
					walk(src,0);src.icon_state="nonexistant";src.Explode()
			if(istype(A,/obj/)&&!src.Wrath)
				walk(src,0);src.icon_state="nonexistant";src.Explode()

	Molten_Earth
		icon_state = "MoltenEarth"
		density=0
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
					//	if(M==O)
					//		return
						if(M.name!="Crows"&&M.icon!='Crows.dmi'&&M.client||M.name!="Crows"&&M.icon!='Crows2.dmi'&&M.client)
							M.DamageProc(10,"Health",O)
							if(M.Mogu)
								M.DamageProc(200,"Health",O)
							M.DamageProc(10,"Stamina",O)
							if(M.Burning<100&&prob(10+O.Burn_Baby))
								M.Burning+=rand(1,3)
							M.Sprinting=0
					for(var/obj/Jutsu/Elemental/Suiton/A in range(1,src))
						del(src)
					sleep(rand(10,60))
			spawn(rand(500,600))
				del(src)
		Del()
	//		if(prob(50))
	//			src.CreateSmoke("Light")
			..()
mob/proc
	Heat_Maintenance()
		src.ChakraDrain(5000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src.Heat_Maintenance=10+(src.Heat_Maintenance_Mastery*2.5)
		src<<"You begin to use up your Chakra to keep your body at a constant temperature."
		while(src.Heat_Maintenance)
			src.Chakra-=50
			if(src.Ghit>0)
				src.Chakra-=50*Ghit

			sleep(10)
	Inferno_Body()
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src.InfernoBody=1;src<<"You heat the chakra around your body creating flames around you!"
		while(src.InfernoBody)
			src.Stamina-=10;src.Vitality-=10;src.Chakra-=10
			src.overlays-='Icons/Jutsu/InfernoBody.dmi';src.overlays+='Icons/Jutsu/InfernoBody.dmi'
			sleep(rand(10,60))
			if(src.knockedout)
				src.InfernoBody=0
		src.overlays-='Icons/Jutsu/InfernoBody.dmi'
		for(var/obj/Slots/Skillcards/Inferno_Body/A in src.Techniques)
			if(A.TurnedOn)
				A.Deactivate(src)
	Flame_Avatar()
		src<<"You begin to generate a massive amount of chakra throughout your body to release a powerful heat."
		if(src.InfernoBody)
			src.InfernoBody=0
		src.ChakraDrain(9000)
		src.Flame_Avatar=1
		while(src.Flame_Avatar)
			for(var/mob/M in oview(4,src))
				if(M!=src)
					if(!M.Heat_Maintenance&&!M.InfernoBody)
						M.Vitality-=20
						M.Stamina-=20
				M.Burning++
			if(src.Struggle>0)
				src.Struggle+=5
			if(src.knockedout)
				src.Flame_Avatar=0
			src.Chakra-=100
			sleep(50)


	Heat_Kick()
		src.ChakraDrain(5000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src.Kick("Heat Kick")

	Flame_Kick()
		src.ChakraDrain(10000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src.Kick("Flame Kick")
	Fireball_Kick()
		src.ChakraDrain(10000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src.Kick("Fireball Kick")
	Flameline_Flick()
		src.ChakraDrain(20000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src.Kick("Flameline Flick")
	Ifrit_Foot()
		src.ChakraDrain(20000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src.Kick("Ifrit Foot")
	Ring_Of_Fire()
		src.ChakraDrain(10000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src.Kick("Ring Of Fire")


	Firepuff()
		src.ChakraDrain(5000)
		src.Handseals(5,"Katon")
		if(src.HandsSlipped) return
		src.icon_state="katon"
		spawn(30)
			src.icon_state=""
		for(var/mob/M in get_step(src,src.dir))
			if(!M.Heat_Maintenance)
				M<<"You feel an incredible gust of hot air, burning your skin!"
				M.Burning+=rand(10,35)


	Smokescreen()
		src.ChakraDrain(10000)
		src.Handseals(10,"Katon")
		if(src.HandsSlipped) return
		var/HowFarItGoes=4
		var/AZ=2
		if(HowFarItGoes>9)
			AZ=9
		else
			AZ=HowFarItGoes
		src.icon_state="Katon"
		spawn(30)
			src.icon_state=""
		var/TilesForward=AZ
		sleep(1)
		var/turf/T=get_step(src,src.dir)
		while(TilesForward>0)
			T=get_step(T,src.dir)
			TilesForward--
		if(T)
			for(var/turf/O in view(HowFarItGoes,T))
				var/obj/Jutsu/Elemental/Katon/Smokescreen/M = new();M.Owner=src;M.JutsuLevel=src.Capacity;M.loc=O
	Burning_Ash()
		src.ChakraDrain(10000)
		src.Handseals(15,"Katon")
		if(src.HandsSlipped) return
		src.icon_state="Katon"
		spawn(30)
			src.icon_state=""
		src<<"You release the smoke, press the skillcard again to set it off!"
		var/HowFarItGoes=3
		var/TilesForward=2+HowFarItGoes
		sleep(1)
		var/turf/T=get_step(src,src.dir)
		while(TilesForward>0)
			T=get_step(T,src.dir)
			TilesForward--
		if(T)
			for(var/turf/O in view(HowFarItGoes,T))
				var/obj/Jutsu/Elemental/Katon/Smokescreen/M = new();M.BurningAsh=1;M.Owner=src;M.JutsuLevel=src.Capacity;M.loc=O



	Fire_Hand()
		src.ChakraDrain(5000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		src<<"You generate Heat into your hands, a punch by you could burn an opponent!"
		src.Fire_Hand=1
		while(src.Fire_Hand)
			src.Chakra-=10
			sleep(10)
	Palm_Combustion()
		src.ChakraDrain(5000)
		src.Handseals(5,"Katon")
		if(src.HandsSlipped) return
		src<<"You begin to gather heated energy in the palms of your hands. The second you leave this stance you'll shoot it out. Press Z to release."
		src.icon_state="blast";src.Palm_CombustionOn=1
		src.Palm_CombustionCharge=0
		while(src.icon_state=="blast")
			src.Palm_CombustionCharge+=rand(5,10)
			if(src.Palm_CombustionCharge>50)
				src<<"The fire begins to burn your hand.";src.Burning+=rand(1,2)
			if(src.Palm_CombustionOn==2)
				src.icon_state=""
			sleep(10)
		src.Palm_CombustionOn=0
		if(src.icon_state=="hit"||src.icon_state=="dead"||src.knockedout||src.icon_state=="rasenganhit")
			src<<"You lost concentration and the fire exploded!"
			var/FireLocationX=src.x;var/FireLocationY=src.y;var/FireLocationZ=src.z
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=locate(FireLocationX,FireLocationY,FireLocationZ);K.Capacity=src.Capacity+(Palm_CombustionCharge*20);K.Owner=src;K.icon_state="5";K.JutsuLevel=src.Capacity
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=locate(FireLocationX+1,FireLocationY,FireLocationZ);KK.Capacity=src.Capacity+(Palm_CombustionCharge*20);KK.Owner=src;KK.icon_state="5";KK.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKK=new();KKK.loc=locate(FireLocationX-1,FireLocationY,FireLocationZ);KKK.Capacity=src.Capacity+(Palm_CombustionCharge*20);KKK.Owner=src;KKK.icon_state="5";KKK.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKK=new();KKKK.loc=locate(FireLocationX,FireLocationY+1,FireLocationZ);KKKK.Capacity=src.Capacity+(Palm_CombustionCharge*20);KKKK.Owner=src;KKKK.icon_state="5";KKKK.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKKK=new();KKKKK.loc=locate(FireLocationX,FireLocationY-1,FireLocationZ);KKKKK.Capacity=src.Capacity+(Palm_CombustionCharge*20);KKKKK.Owner=src;KKKKK.icon_state="5";KKKKK.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();AA.loc=locate(FireLocationX+2,FireLocationY,FireLocationZ);AA.Capacity=src.Capacity+(Palm_CombustionCharge*20);AA.Owner=src;AA.icon_state="5";AA.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAA=new();AAA.loc=locate(FireLocationX-2,FireLocationY,FireLocationZ);AAA.Capacity=src.Capacity+(Palm_CombustionCharge*20);AAA.Owner=src;AAA.icon_state="5";AAA.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAAA=new();AAAA.loc=locate(FireLocationX,FireLocationY+2,FireLocationZ);AAAA.Capacity=src.Capacity+(Palm_CombustionCharge*20);AAAA.Owner=src;AAAA.icon_state="5";AAAA.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAAAA=new();AAAAA.loc=locate(FireLocationX,FireLocationY-2,FireLocationZ);AAAAA.Capacity=src.Capacity+(Palm_CombustionCharge*20);AAAAA.Owner=src;AAAAA.icon_state="5";AAAAA.JutsuLevel=src.Capacity/4
		else
			var/obj/Jutsu/Elemental/Katon/katonG/F=new(Pwner=src);F.loc=src.loc;F.Owner=src;F.dir=src.dir;F.Capacity=src.Capacity+(Palm_CombustionCharge*20);F.Owner=src
			F.ExplodingNature=Palm_CombustionCharge
			walk(F,F.dir)


		src.Palm_CombustionCharge=0
	Phoenix_Bullets()
		src.ChakraDrain(5000)
		src.Handseals(5,"Katon")
		if(src.HandsSlipped) return
		src<<"You gather flame at your finger tips."

	Fire_Trick()
		src.ChakraDrain(5000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		if(src.Flame_Defense)
			src.InvulnerableToFire=1;spawn(10) src.InvulnerableToFire=0
		src<<"You heat the air in front of you."
		var/FireLocationX=src.x;var/FireLocationY=src.y;var/FireLocationZ=src.z
		if(src.dir==NORTH) FireLocationX=src.x;FireLocationY=src.y+1;FireLocationZ=src.z
		if(src.dir==EAST) FireLocationX=src.x+1;FireLocationY=src.y;FireLocationZ=src.z
		if(src.dir==WEST) FireLocationX=src.x-1;FireLocationY=src.y;FireLocationZ=src.z
		if(src.dir==SOUTH) FireLocationX=src.x;FireLocationY=src.y-1;FireLocationZ=src.z
		sleep(10)
		var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=locate(FireLocationX,FireLocationY,FireLocationZ);K.Capacity=src.Capacity;K.Owner=src;K.icon_state="5";K.JutsuLevel=src.Capacity
		if(src.Fire_Trick_Range>0)
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=locate(FireLocationX+1,FireLocationY,FireLocationZ);KK.Capacity=src.Capacity*0.5;KK.Owner=src;KK.icon_state="5";KK.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKK=new();KKK.loc=locate(FireLocationX-1,FireLocationY,FireLocationZ);KKK.Capacity=src.Capacity*0.5;KKK.Owner=src;KKK.icon_state="5";KKK.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKK=new();KKKK.loc=locate(FireLocationX,FireLocationY+1,FireLocationZ);KKKK.Capacity=src.Capacity*0.5;KKKK.Owner=src;KKKK.icon_state="5";KKKK.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKKK=new();KKKKK.loc=locate(FireLocationX,FireLocationY-1,FireLocationZ);KKKKK.Capacity=src.Capacity*0.5;KKKKK.Owner=src;KKKKK.icon_state="5";KKKKK.JutsuLevel=src.Capacity/4
		if(src.Fire_Trick_Range>1)
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();AA.loc=locate(FireLocationX+2,FireLocationY,FireLocationZ);AA.Capacity=src.Capacity*0.25;AA.Owner=src;AA.icon_state="5";AA.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAA=new();AAA.loc=locate(FireLocationX-2,FireLocationY,FireLocationZ);AAA.Capacity=src.Capacity*0.25;AAA.Owner=src;AAA.icon_state="5";AAA.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAAA=new();AAAA.loc=locate(FireLocationX,FireLocationY+2,FireLocationZ);AAAA.Capacity=src.Capacity*0.25;AAAA.Owner=src;AAAA.icon_state="5";AAAA.JutsuLevel=src.Capacity/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAAAA=new();AAAAA.loc=locate(FireLocationX,FireLocationY-2,FireLocationZ);AAAAA.Capacity=src.Capacity*0.25;AAAAA.Owner=src;AAAAA.icon_state="5";AAAAA.JutsuLevel=src.Capacity/4
		if(prob(1))
			src.PPasives_Add("Elemental/Fire_Style_Passives/Fire_Trick_Passives/Fire_Trick_Range")
	Flame_Wall()
		src.ChakraDrain(5000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		if(src.Flame_Defense)
			src.InvulnerableToFire=1;spawn(10) src.InvulnerableToFire=0
		src<<"You heat the air directly in front of you in a line!"
		spawn(10)
			var/TilesForward=2
			sleep(1)
			var/turf/T=get_step(src,src.dir)
			while(TilesForward>0)
				T=get_step(T,src.dir)
				TilesForward--
			if(T)
				for(var/turf/O in range(3,T))
					if(src.dir==NORTH||src.dir==SOUTH)
						if(T.y==src.y)
							var/obj/Jutsu/Elemental/Katon/Goukakyuu/A=new();A.name="[src]";A.Owner=src;A.Capacity=src.Capacity*4;A.JutsuLevel=src.Capacity;A.loc=T;A.dir=src.dir;walk(A,src.dir)
					if(src.dir==WEST||src.dir==EAST)
						if(T.x==src.x)
							var/obj/Jutsu/Elemental/Katon/Goukakyuu/A=new();A.name="[src]";A.Owner=src;A.Capacity=src.Capacity*4;A.JutsuLevel=src.Capacity;A.loc=T;A.dir=src.dir;walk(A,src.dir)

	Will_O_Wisp()
		src.ChakraDrain(8000)
		src.Handseals(10,"Katon")
		if(src.HandsSlipped) return
		src<<"You emit flames from your body that circle around you acting as living entity."
		src.Frozen=1;src.icon_state="hands out";src.firing=1
		spawn(10)
			src.Frozen=0;src.icon_state="";src.firing=0
		var/R=8
		while(R>0)
			var/obj/Jutsu/Elemental/Katon/katonG/A=new();A.WillOWisp=1;A.loc=src.loc;A.Owner=src;A.Capacity=src.Capacity
			A.JutsuLevel=src.Capacity
			if(R==8)
				spawn() step(R,NORTH)
			if(R==7)
				step(R,NORTHEAST)
			if(R==6)
				step(R,NORTHWEST)
			if(R==5)
				step(R,WEST)
			if(R==4)
				step(R,EAST)
			if(R==3)
				step(R,SOUTHEAST)
			if(R==2)
				step(R,SOUTH)
			if(R==1)
				step(R,SOUTHWEST)
			R--
			sleep(0.5)


	Phoenix_Fire()
		src.ChakraDrain(8000)
		src.Handseals(10,"Katon")
		if(src.HandsSlipped) return
		var/i=3
		if(src.Fireball_Multi)
			i=6
		while(i>0)
			src.icon_state="Katon"
			var/obj/Jutsu/Elemental/Katon/katonG/F=new(Pwner=src);F.loc=src.loc;F.Owner=src;F.dir=src.dir;F.Capacity=src.Capacity*(src.ToadOil+1);F.Owner=src
			if(i==5&&F)
				F.dir=turn(F.dir,45);step(F,F.dir)
				if(F)
					F.dir=src.dir
			if(i==4&&F)
				F.dir=turn(F.dir,-45);step(F,F.dir)
				if(F)
					F.dir=src.dir
			if(i==3&&F)
				F.dir=turn(F.dir,45)
			if(i==2&&F)
				F.dir = turn(F.dir,-45)
			//if(F&&F.icon=='Icons/Jutsu/BKatonTechniques.dmi') F.RandomFlameProc("Blue",4,1,24,32,src.dir,3,5)
			walk(F,F.dir);F.JutsuLevel=src.Capacity*(src.ToadOil+1);i--;sleep(1)
		src.icon_state=""
		if(prob(50)&&src.Fireball_Multi==0)
			src.PPasives_Add("Elemental/Fire_Style_Passives/Phoenix_Fire_Passives/Fireball_Multi")

	Dragon_Fire()
		src.ChakraDrain(30000)
		src.Handseals(30,"Katon")
		if(src.HandsSlipped) return
		src.doingG=1;src.Frozen=1;src.firing=1;src.icon_state="Katon";spawn(30)
			src.icon_state="";src.firing=0;src.doingG=0;src.Frozen=0;src.overlays-='Icons/Jutsu/KatonTechniques.dmi'
		var/obj/Jutsu/Elemental/Katon/KRyuuka/K=new(Pwner=src);K.loc = src.loc;K.JutsuLevel=src.Capacity*(src.ToadOil+1);K.Capacity=src.Capacity*(src.ToadOil+1)*2;K.dir = src.dir;K.name="[src]";K.Owner=src;walk(K,src.dir,0)

	Fire_Dragon_Bullet()
		src.ChakraDrain(30000)
		src.Handseals(35,"Katon")
		if(src.HandsSlipped) return
		if(src.dir==NORTHEAST||src.dir==SOUTHEAST)
			src.dir=EAST
		if(src.dir==NORTHWEST||src.dir==SOUTHWEST)
			src.dir=WEST
		src.doingG=1;src.Frozen=1;src.firing=1;src.icon_state="Katon";spawn(30)
			src.icon_state="";src.firing=0;src.doingG=0;src.Frozen=0;src.overlays-='Icons/Jutsu/KatonTechniques.dmi'

		var/HowFarItGoes=4
		var/TilesForward=2
		sleep(1)
		var/turf/T=get_step(src,src.dir)
		while(TilesForward>0)
			T=get_step(T,src.dir)
			TilesForward--
		if(T)
			for(var/turf/Ts in view(HowFarItGoes,T))
				if(Ts.y==src.y&&src.dir==EAST&&Ts.x<src.x+2||Ts.y==src.y&&src.dir==WEST&&Ts.x>src.x-2||Ts.x==src.x&&src.dir==NORTH&&Ts.y>src.y+2||Ts.x==src.x&&src.dir==SOUTH&&Ts.y<src.y-2)
					if(T!=src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=Ts;K.Capacity=src.Capacity*(src.ToadOil+1);K.Owner=src;K.icon_state="5";K.Owner=src;K.Capacity=src.Capacity*(src.ToadOil+1);K.JutsuLevel=src.Capacity*(src.ToadOil+1)
						sleep(1)
	Fire_Dragon_Flame_Projectile()
		src.ChakraDrain(30000)
		src.Handseals(35,"Katon")
		if(src.HandsSlipped) return
		if(src.dir==NORTHEAST||src.dir==SOUTHEAST)
			src.dir=EAST
		if(src.dir==NORTHWEST||src.dir==SOUTHWEST)
			src.dir=WEST
	//	if(prob(50))
	//		viewers(src)<<"<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: <FONT COLOR=#8b0000>K</FONT><FONT COLOR=#980000>a</FONT><FONT COLOR=#a50000>t</FONT><FONT COLOR=#b20000>o</FONT><FONT COLOR=#bf0000>n</FONT><FONT COLOR=#cc0000>:</FONT><FONT COLOR=#d90000> </FONT><FONT COLOR=#e60000>K</FONT><FONT COLOR=#f30000>a</FONT><FONT COLOR=#ff0000>r</FONT><FONT COLOR=#fc0206>y</FONT><FONT COLOR=#f9040c>u</FONT><FONT COLOR=#f50612>u</FONT><FONT COLOR=#f20818> </FONT><FONT COLOR=#ee0b1f>E</FONT><FONT COLOR=#ea0d25>n</FONT><FONT COLOR=#e70f2b>d</FONT><FONT COLOR=#e31131>a</FONT><FONT COLOR=#e01337>n</FONT><FONT COLOR=#dc143c>!</FONT>"
		var/obj/Jutsu/Elemental/Katon/katonEndan/J=new(Pwner=src);var/obj/Jutsu/Elemental/Katon/katonEndan/K=new(Pwner=src);var/obj/Jutsu/Elemental/Katon/katonEndan/L=new(Pwner=src)
		src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.overlays+='Icons/Jutsu/KatonTechniques.dmi'
		src.doingG=1;src.Frozen=1;src.firing=1;src.icon_state="Katon"
		if(src.Flame_Defense)
			src.InvulnerableToFire=1;spawn(30) src.InvulnerableToFire=0
		spawn(70)
			src.icon_state="Katon";src.firing=0;src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.doingG=0;src.Frozen=0
		K.loc=src.loc;K.Capacity=src.Capacity*(src.ToadOil+1);K.Owner=src;J.Capacity=src.Capacity*(src.ToadOil+1);J.Owner=src;L.Capacity=src.Capacity*(src.ToadOil+1);L.Owner=src
		step(K,src.dir);sleep(1);step(K,src.dir)
		step(L,src.dir);sleep(1);step(L,src.dir)
		step(J,src.dir);sleep(1);step(J,src.dir)
		K.icon_state="EndanHead"
		var/obj/Jutsu/Elemental/Katon/GoukakyuuTail/T=new()
		if(usr.dir==SOUTH)
			T.pixel_y = 16
			J.loc=locate(src.x+1, src.y, src.z)
			L.loc=locate(src.x-1, src.y, src.z)
		if(usr.dir==NORTH)
			T.pixel_y = -16
			T.layer = MOB_LAYER-1
			J.loc=locate(src.x+1, src.y, src.z)
			L.loc=locate(src.x-1, src.y, src.z)
		if(usr.dir==WEST)
			T.pixel_x = 8
			J.loc=locate(src.x, usr.y+1, usr.z)
			L.loc=locate(src.x, usr.y-1, usr.z)
		if(usr.dir==EAST)
			T.pixel_x = -8
			J.loc=locate(src.x, usr.y+1, usr.z)
			L.loc=locate(src.x, usr.y-1, usr.z)
		T.loc=usr.loc
		step(T,usr.dir);walk(K,src.dir);walk(J,src.dir);walk(L,src.dir)

	Fire_Rocket()
		var/mob/M=src.target
		src.ChakraDrain(30000)
		src.Handseals(35,"Katon")
		if(src.HandsSlipped) return
		var/i=1+src.To_The_Sun
		if(i>5) i=5
		while(i>0)
			src.icon_state="Katon"
			var/obj/Jutsu/Elemental/Katon/Houka/F=new();F.loc=src.loc;F.Owner=src;F.dir=src.dir;F.Capacity=src.Capacity*(src.ToadOil+1)
			if(i==5) F.dir=turn(F.dir,45);step(F,F.dir);F.dir=src.dir
			if(i==4) F.dir=turn(F.dir,-45);step(F,F.dir);F.dir=src.dir
			if(i==3) F.dir=turn(F.dir,45)
			if(i==2) F.dir = turn(F.dir,-45)
			walk(F,F.dir);F.JutsuLevel=src.Capacity*(src.ToadOil+1);i--;sleep(1)
			if(src.target)
				var/turf/T=M.loc;walk_towards(F,T)
		src.icon_state=""
		if(prob(1))
			src.PPasives_Add("Elemental/Fire_Style_Passives/Fire_Rocket_Passives/To_The_Sun")


	Grand_Dragon_Fire()
		src.ChakraDrain(50000)
		src.Handseals(50,"Katon")
		if(src.HandsSlipped) return
		src.icon_state="Katon"
		spawn(6)
			src.icon_state=""
		var/A=1+src.Dragon_Rush
		if(A<1) A=1
		if(A>6) A=6
		while(A>0)
			var/obj/Jutsu/Elemental/Katon/Gouryuuka/G3/G=new();G.Owner=src;G.Capacity=src.Capacity*(src.ToadOil+1)*1.25
			if(src.Blue_Fire)
				G.icon='Icons/Jutsu/BKatonTechniques.dmi'
			var/obj/Jutsu/Elemental/Katon/Gouryuuka/G1/G1=new();G1.icon=G.icon
			var/obj/Jutsu/Elemental/Katon/Gouryuuka/G2/G2=new();G2.icon=G.icon
			var/obj/Jutsu/Elemental/Katon/Gouryuuka/G4/G4=new();G4.icon=G.icon
			if(src.dir==SOUTH)
				G.pixel_x=-16;G4.pixel_x=32;G1.pixel_y=32;G2.pixel_x=32;G2.pixel_y=32
			if(src.dir==NORTH)
				G.pixel_x=-16;G4.pixel_x=32;G1.pixel_y=32;G2.pixel_x=32;G2.pixel_y=32
			if(src.dir==EAST||src.dir==NORTHEAST||src.dir==SOUTHEAST)
				G.pixel_x=-16;G.pixel_y=-16;G4.pixel_x=32
				//G1.pixel_x=-16
				G1.pixel_y=32;G2.pixel_x=32;G2.pixel_y=32
			if(src.dir==WEST||src.dir==NORTHWEST||src.dir==SOUTHWEST)
				G.pixel_x=-16;G.pixel_y=-16;G4.pixel_x=32
				//G1.pixel_x=-16
				G1.pixel_y=32;G2.pixel_x=32;G2.pixel_y=32
			G.overlays+=G1;G.overlays+=G2;G.overlays+=G4
			if(A==4||A==1) G.loc=usr.loc
			else if(A==3) G.loc=get_step(src,turn(src.dir,45))
			else if(A==2) G.loc=get_step(src,turn(src.dir,-45))
			G.dir=usr.dir;walk(G,G.dir);A--;sleep(1)
		if(prob(1))
			src.PPasives_Add("Elemental/Fire_Style_Passives/Grand_Dragon_Fire_Passives/Dragon_Rush")

	Head_Mincing_Pain()
		src.ChakraDrain(100000)
		src.Handseals(10,"Katon")
		if(src.HandsSlipped) return
		src.icon_state="Katon";var/obj/Jutsu/Elemental/Katon/Zukko/F=new();F.loc=src.loc;F.Owner=src;F.dir=src.dir;F.Capacity=src.Capacity*(src.ToadOil+1)*2.5;F.Owner=src;walk(F,F.dir);F.JutsuLevel=src.Capacity*(src.ToadOil+1);sleep(1);src.icon_state=""

	FireBlast()
		var/mob/M=src.target
		if(!M)
			return
		src.ChakraDrain(15000)
		src.Handseals(1,"Katon")
		if(src.HandsSlipped) return
		if(src.Flame_Defense)
			src.InvulnerableToFire=1;spawn(10) src.InvulnerableToFire=0
		src<<"You snap your fingers as you heat the air around [M]."
		var/FireLocationX=M.x;var/FireLocationY=M.y;var/FireLocationZ=M.z
		sleep(10)
		var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=locate(FireLocationX,FireLocationY,FireLocationZ);K.Capacity=src.Capacity*(src.ToadOil+1);K.Owner=src;K.icon_state="5";K.JutsuLevel=src.Capacity*(src.ToadOil+1)/4
		if(src.Fire_Trick_Range>0)
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=locate(FireLocationX+1,FireLocationY,FireLocationZ);KK.Capacity=src.Capacity*(src.ToadOil+1)*0.5;KK.Owner=src;KK.icon_state="5";KK.JutsuLevel=src.Capacity*(src.ToadOil+1)/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKK=new();KKK.loc=locate(FireLocationX-1,FireLocationY,FireLocationZ);KKK.Capacity=src.Capacity*(src.ToadOil+1)*0.5;KKK.Owner=src;KKK.icon_state="5";KKK.JutsuLevel=src.Capacity*(src.ToadOil+1)/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKK=new();KKKK.loc=locate(FireLocationX,FireLocationY+1,FireLocationZ);KKKK.Capacity=src.Capacity*(src.ToadOil+1)*0.5;KKKK.Owner=src;KKKK.icon_state="5";KKKK.JutsuLevel=src.Capacity*(src.ToadOil+1)/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKKK=new();KKKKK.loc=locate(FireLocationX,FireLocationY-1,FireLocationZ);KKKKK.Capacity=src.Capacity*(src.ToadOil+1)*0.5;KKKKK.Owner=src;KKKKK.icon_state="5";KKKKK.JutsuLevel=src.Capacity*(src.ToadOil+1)/4
		if(src.Fire_Trick_Range>1)
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();AA.loc=locate(FireLocationX+2,FireLocationY,FireLocationZ);AA.Capacity=src.Capacity*(src.ToadOil+1)*0.25;AA.Owner=src;AA.icon_state="5";AA.JutsuLevel=src.Capacity*(src.ToadOil+1)/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAA=new();AAA.loc=locate(FireLocationX-2,FireLocationY,FireLocationZ);AAA.Capacity=src.Capacity*(src.ToadOil+1)*0.25;AAA.Owner=src;AAA.icon_state="5";AAA.JutsuLevel=src.Capacity*(src.ToadOil+1)/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAAA=new();AAAA.loc=locate(FireLocationX,FireLocationY+2,FireLocationZ);AAAA.Capacity=src.Capacity*(src.ToadOil+1)*0.25;AAAA.Owner=src;AAAA.icon_state="5";AAAA.JutsuLevel=src.Capacity*(src.ToadOil+1)/4
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/AAAAA=new();AAAAA.loc=locate(FireLocationX,FireLocationY-2,FireLocationZ);AAAAA.Capacity=src.Capacity*(src.ToadOil+1)*0.25;AAAAA.Owner=src;AAAAA.icon_state="5";AAAAA.JutsuLevel=src.Capacity*(src.ToadOil+1)/4

	Phoenix_Wrath()
		src.ChakraDrain(100000)
		src.Handseals(10,"Katon")
		if(src.HandsSlipped) return
		src.icon_state="Katon"


		var/obj/Jutsu/Elemental/Katon/Zukko/F=new(src);F.Wrath=1
		F.loc=src.loc;F.Owner=src
		F.dir=src.dir
		F.Capacity=src.Capacity*(src.ToadOil+1)*2.5
		F.Owner=src;walk(F,F.dir);F.JutsuLevel=src.Capacity*(src.ToadOil+1)
		sleep(1);src.icon_state=""

/*
	MoltenEarth(Uses)
		src.ChakraDrain(75000)
		src.Handseals(70,"Katon")
		if(src.HandsSlipped) return
		src.icon_state="handseal";src.Frozen=1
		src.overlays-='Icons/Jutsu/FireShockwave.dmi';src.overlays+='Icons/Jutsu/FireShockwave.dmi';spawn(4)
			src.overlays-='Icons/Jutsu/FireShockwave.dmi'
		for(var/turf/T in oview(1))
			var/obj/Jutsu/Elemental/Katon/Molten_Earth/A=new()
			A.Owner=src;A.Capacity=src.Capacity;A.JutsuLevel=src.Capacity/5;A.loc=T
		sleep(1)
		var/AZ=2
		var/HowFarItGoes=src.ChakraC*0.1
		if(HowFarItGoes>9)
			AZ=9
		else
			AZ=HowFarItGoes
		if(Uses>200)
			AZ+=1
		var/Z=1
		while(Z<AZ)
			for(var/turf/T in oview(Z,src))
				if(!(T in oview(Z-1)))
					var/obj/Jutsu/Elemental/Katon/Molten_Earth/A=new();A.Owner=src;A.Capacity=src.Capacity;A.JutsuLevel=src.Capacity/5;A.loc=T
			Z++
			sleep(1)
		if(Z<AZ)
			src.icon_state="";src.Frozen=0

*/
	Atomic_Cannon()
		src.ChakraDrain(1000000)
		src.Handseals(50,"Katon")
		if(src.HandsSlipped) return
		src.doingG=1;src.Frozen=1;src.firing=1;src.icon_state="Katon";spawn(30)
			src.icon_state="";src.firing=0;src.doingG=0;src.Frozen=0;src.overlays-='Icons/Jutsu/KatonTechniques.dmi'
		var/obj/Jutsu/Elemental/Katon/KRyuuka/K=new(Pwner=src);K.Cannon=1;K.density=0;K.loc = src.loc;K.JutsuLevel=src.Capacity;K.Capacity=src.Capacity*2;K.dir = src.dir;K.name="[src]";K.Owner=src;walk(K,src.dir,0)




	Fireball_Jutsu(Uses)
		src.ChakraDrain(10000)
		src.Handseals(10,"Katon")
		if(src.HandsSlipped) return
		src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.overlays-='Icons/Jutsu/BKatonTechniques.dmi'
		if(src.Blue_Fire)
			src.overlays+='Icons/Jutsu/BKatonTechniques.dmi'
		else
			src.overlays+='Icons/Jutsu/KatonTechniques.dmi'

		if(src.Flame_Defense)
			src.InvulnerableToFire=1;spawn(34) src.InvulnerableToFire=0

		var/obj/Jutsu/Elemental/Katon/GoukakyuuTail/T=new();T.Owner=src;T.loc=src.loc;T.icon_state="Tail"
		if(src.dir==SOUTH)
			T.pixel_y = -16;T.layer=MOB_LAYER+1
		if(src.dir==NORTH)
			T.pixel_y= 16;T.layer=MOB_LAYER-1
		if(src.dir==WEST)
			T.pixel_x = -8;T.layer=MOB_LAYER-1
		if(src.dir==EAST)
			T.pixel_x = 8;T.layer=MOB_LAYER-1
		T.dir=src.dir

		src.Frozen=1;src.doingG=1;src.icon_state="Katon"
		spawn(34)
			src.doingG=0;src.Frozen=0;src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.overlays-='Icons/Jutsu/BKatonTechniques.dmi';src.icon_state=""

		var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=src.loc;K.Capacity=src.Capacity*(src.ToadOil+1);K.Owner=src;step(K,src.dir);sleep(1);step(K,src.dir);K.icon_state="5";K.Owner=src;K.Capacity=src.Capacity*(src.ToadOil+1);K.JutsuLevel=src.Capacity*(src.ToadOil+1)
		if(src.Fireball_Range>0)
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=src.loc;KK.Capacity=src.Capacity*(src.ToadOil+1);KK.Owner=src;step(KK,src.dir);sleep(1);step(KK,src.dir);sleep(1);step(KK,src.dir);sleep(1);step(KK,src.dir);KK.icon_state="5";KK.Owner=src;KK.Capacity=src.Capacity*(src.ToadOil+1);KK.JutsuLevel=src.Capacity*(src.ToadOil+1)
		if(src.Fireball_Range>1)
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKK=new();KKK.loc=src.loc;KKK.Capacity=src.Capacity*(src.ToadOil+1);KKK.Owner=src;KKK.dir=src.dir;KKK.dir=turn(KKK.dir,-45);step(KKK,KKK.dir);KKK.dir=src.dir;step(KKK,src.dir);sleep(1);step(KKK,src.dir);sleep(1);step(KKK,src.dir);KKK.icon_state="5";KKK.Owner=src;KKK.Capacity=src.Capacity*(src.ToadOil+1);KKK.JutsuLevel=src.Capacity*(src.ToadOil+1)
			var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKK=new();KKKK.loc=src.loc;KKKK.Capacity=src.Capacity*(src.ToadOil+1);KKKK.Owner=src;KKKK.dir=src.dir;KKKK.dir=turn(src.dir,45);step(KKKK,KKKK.dir);KKKK.dir=src.dir;step(KKKK,src.dir);sleep(1);step(KKKK,src.dir);sleep(1);step(KKKK,src.dir);KKKK.icon_state="5";KKKK.Owner=src;KKKK.Capacity=src.Capacity*(src.ToadOil+1);KKKK.JutsuLevel=src.Capacity*(src.ToadOil+1)
		if(prob(50)&&src.Fireball_Range==0)
			src.PPasives_Add("Elemental/Fire_Style_Passives/Fireball_Passives/Fireball_Range")
	Great_Blazeball()
		src.ChakraDrain(20000)
		src.Handseals(40,"Katon")
		if(src.HandsSlipped) return

		src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.overlays-='Icons/Jutsu/BKatonTechniques.dmi'
		if(src.Blue_Fire)
			src.overlays+='Icons/Jutsu/BKatonTechniques.dmi'
		else
			src.overlays+='Icons/Jutsu/KatonTechniques.dmi'

		if(src.Flame_Defense)
			src.InvulnerableToFire=1;spawn(34) src.InvulnerableToFire=0
		src.Frozen=1;src.doingG=1;src.icon_state="Katon"
		spawn(34)
			src.doingG=0;src.Frozen=0;src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.overlays-='Icons/Jutsu/BKatonTechniques.dmi';src.icon_state=""

		var/obj/Jutsu/Elemental/Katon/Gouenkyuu/F=new();
		F.loc=src.loc;
		F.Owner=src;
		F.dir=src.dir;
		F.Capacity=src.Capacity*(src.ToadOil+1)*2;
		walk(F,F.dir);
		F.JutsuLevel=src.Capacity*(src.ToadOil+1)
	/*	if(src.dir==SOUTH)
			var/obj/Jutsu/Elemental/Katon/Gouenkyuu/FF1=new();FF1.loc=locate(src.x,src.y+1,src.z);FF1.Owner=src;FF1.dir=src.dir;FF1.nin=src.nin*2;FF1.Owner=src;walk(FF1,FF1.dir);FF1.JutsuLevel=src.KatonKnowledge;sleep(1);
			var/obj/Jutsu/Elemental/Katon/Gouenkyuu/FFF1=new();FFF1.loc=locate(src.x,src.y-1,src.z);FFF1.Owner=src;FFF1.dir=src.dir;FFF1.nin=src.nin*2;FFF1.Owner=src;walk(FFF1,FFF1.dir);FF1.JutsuLevel=src.KatonKnowledge;sleep(1);
		if(src.dir==NORTH)
			var/obj/Jutsu/Elemental/Katon/Gouenkyuu/FF2=new();FF2.loc=locate(src.x,src.y+1,src.z);FF2.Owner=src;FF2.dir=src.dir;FF2.nin=src.nin*2;FF2.Owner=src;walk(FF2,FF2.dir);FF2.JutsuLevel=src.KatonKnowledge;sleep(1);
			var/obj/Jutsu/Elemental/Katon/Gouenkyuu/FFF2=new();FFF2.loc=locate(src.x,src.y-1,src.z);FFF2.Owner=src;FFF2.dir=src.dir;FFF2.nin=src.nin*2;FFF2.Owner=src;walk(FFF2,FFF2.dir);FF2.JutsuLevel=src.KatonKnowledge;sleep(1);
		if(src.dir==WEST)
			var/obj/Jutsu/Elemental/Katon/Gouenkyuu/FF3=new();FF3.loc=locate(src.x+1,src.y,src.z);FF3.Owner=src;FF3.dir=src.dir;FF3.nin=src.nin*2;FF3.Owner=src;walk(FF3,FF3.dir);FF3.JutsuLevel=src.KatonKnowledge;sleep(1);
			var/obj/Jutsu/Elemental/Katon/Gouenkyuu/FFF3=new();FFF3.loc=locate(src.x-1,src.y,src.z);FFF3.Owner=src;FFF3.dir=src.dir;FFF3.nin=src.nin*2;FFF3.Owner=src;walk(FFF3,FFF3.dir);FFF3.JutsuLevel=src.KatonKnowledge;sleep(1);
		if(src.dir==EAST)
			var/obj/Jutsu/Elemental/Katon/Gouenkyuu/FF4=new();FF4.loc=locate(src.x+1,src.y,src.z);FF4.Owner=src;FF4.dir=src.dir;FF4.nin=src.nin*2;FF4.Owner=src;walk(FF4,FF4.dir);FF4.JutsuLevel=src.KatonKnowledge;sleep(1);
			var/obj/Jutsu/Elemental/Katon/Gouenkyuu/FFF4=new();FFF4.loc=locate(src.x-1,src.y,src.z);FFF4.Owner=src;FFF4.dir=src.dir;FFF4.nin=src.nin*2;FFF4.Owner=src;walk(FFF4,FFF4.dir);FFF4.JutsuLevel=src.KatonKnowledge;sleep(1);
	*/

	Great_Fire_Majestic_Annihilation()
	//	var/N=src.Capacity*(src.ToadOil+1)*5
		var/X=src.x
		var/Y=src.y
		var/Z=src.z
		var/G=1
		var/H=0
		var/HC=0
		var/GC=12
		var/NI=src.Capacity*(src.ToadOil+1)*rand(3,5)
		if(src.dir==NORTHEAST||src.dir==SOUTHEAST)
			src.dir=EAST
		if(src.dir==NORTHWEST||src.dir==SOUTHWEST)
			src.dir=WEST
		src.Handseals(65)
		if(src.HandsSlipped) return
		src.ChakraDrain(169000)

		src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.overlays-='Icons/Jutsu/BKatonTechniques.dmi'
		if(src.Blue_Fire)
			src.overlays+='Icons/Jutsu/BKatonTechniques.dmi'
		else
			src.overlays+='Icons/Jutsu/KatonTechniques.dmi'

		if(src.Flame_Defense)
			src.InvulnerableToFire=1;spawn(34) src.InvulnerableToFire=0
		src.Frozen=1;src.doingG=1;src.icon_state="Katon"
		spawn(34)
			src.doingG=0;src.Frozen=0;src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.overlays-='Icons/Jutsu/BKatonTechniques.dmi';src.icon_state=""

	//	if(src.UchihaMastery>=100)
	//		N*=1.1
		if(src.dir==NORTH)
			while(G<=GC)
				while(H<=HC)
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/A=new();A.loc=locate(X+H,Y+G,Z);A.Capacity=NI;A.Owner=src;A.JutsuLevel=src.Capacity*(src.ToadOil+1);A.dir=src.dir;A.IsGFMA=1;
					H++
				sleep(1)
				if(G>5)
					H=0
					HC+=1
					H=HC*(-1)
				else if(G==5)
					H=-3
					HC=3
				else if(G<3)
					H=0
					H-=G
					HC+=1
				else
					H=-2
					HC=2
				G++
		if(src.dir==SOUTH)
			while(G<=GC)
				while(H<=HC)
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/A=new();A.loc=locate(X-H,Y-G,Z);A.Capacity=NI;A.Owner=src;A.JutsuLevel=src.Capacity*(src.ToadOil+1);A.dir=src.dir;A.IsGFMA=1;
					H++
				sleep(1)
				if(G>5)
					H=0
					HC+=1
					H=HC*(-1)
				else if(G==5)
					H=-3
					HC=3
				else if(G<3)
					H=0
					H-=G
					HC+=1
				else
					H=-2
					HC=2
				G++
		if(src.dir==WEST)
			while(G<=GC)
				while(H<=HC)
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/A=new();A.loc=locate(X-G,Y-H,Z);A.Capacity=NI;A.Owner=src;A.JutsuLevel=src.Capacity*(src.ToadOil+1);A.dir=src.dir;A.IsGFMA=1;
					H++
				sleep(1)
				if(G>5)
					H=0
					HC+=1
					H=HC*(-1)
				else if(G==5)
					H=-3
					HC=3
				else if(G<3)
					H=0
					H-=G
					HC+=1
				else
					H=-2
					HC=2
				G++
		if(src.dir==EAST)
			while(G<=GC)
				while(H<=HC)
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/A=new();A.loc=locate(X+G,Y+H,Z);A.Capacity=NI;A.Owner=src;A.JutsuLevel=src.Capacity*(src.ToadOil+1);A.dir=src.dir;A.IsGFMA=1;
					H++
				sleep(1)
				if(G>5)
					H=0
					HC+=1
					H=HC*(-1)
				else if(G==5)
					H=-3
					HC=3
				else if(G<3)
					H=0
					H-=G
					HC+=1
				else
					H=-2
					HC=2
				G++


	Phoenix_Magatama()
		src.ChakraDrain(10000)
		src.Handseals(10,"Katon")
		if(src.HandsSlipped) return
		var/i=1
		if(src.Fireball_Multi)
			i=3
		while(i>0)
			src.icon_state="Katon"
			var/obj/Jutsu/Elemental/Katon/katonG/F=new(Pwner=src);F.loc=src.loc;F.Owner=src;F.dir=src.dir;F.Capacity=src.Capacity*(src.ToadOil+1)*10;F.Owner=src
			var/txt=rand(1,3);F.ExplodingNature=3
			F.icon_state="Magatama [txt]"
			if(i==3&&F)
				F.dir=turn(F.dir,45)
			if(i==2&&F)
				F.dir = turn(F.dir,-45)
			//if(F&&F.icon=='Icons/Jutsu/BKatonTechniques.dmi') F.RandomFlameProc("Blue",4,1,24,32,src.dir,3,5)
			walk(F,F.dir);F.JutsuLevel=src.Capacity*(src.ToadOil+1);i--;sleep(1)
		src.icon_state=""
		if(prob(30))
			src.PPasives_Add("Elemental/Fire_Style_Passives/Phoenix_Fire_Passives/Fireball_Multi")
