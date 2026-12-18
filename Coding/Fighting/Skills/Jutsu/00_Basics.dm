mob/var/tmp/list/JutsuList=list()
turf
	DblClick()
		var/JukaiKoutanOn=0
		for(var/obj/Jutsu/Elemental/Mokuton/JukaiKoutan2/FA in world)
			if(FA.Owner==usr)
				JukaiKoutanOn=1
		if(JukaiKoutanOn)
			var/obj/Jutsu/Elemental/Mokuton/JukaiKoutan/A=new()
			A.loc=src;A.Owner=usr
			usr.Chakra-=100
		if(usr.Mogu)
			var/turf/T = src
			if(T.density||T.z!=src.z)
				return
			for(var/obj/Slots/Skillcards/Hiding_Like_A_Mole/AC in usr.Techniques)
				AC.DelayIt(100,usr)
			usr.loc=T
			usr.density=1;usr.layer=usr.SavedLayer;usr.Frozen=0;usr.firing=0;usr.Mogu=0
			usr.CreateCrator()
		if(usr.shunshin&&!usr.CastingGenjutsu&&!usr.Guarding)
			var/mob/USER
			if(usr.controlled)
				USER=usr.controlled
			else
				USER=usr
			if(!src.density&&USER.cantele&&USER.FrozenBind==""&&!USER.Frozen&&USER.Stun<1&&!USER.Frozen2)
				if(src.z!=USER.z)
					return
				for(var/obj/Jutsu/Sand/kyuu/K in world)
					if(K.Owner==usr)
						return
				if(USER.shunshin==5)
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=USER.loc;KK.Capacity=USER.Capacity*0.5;KK.Owner=usr;KK.icon_state="5";KK.JutsuLevel=USER.Capacity/4

				if(USER.Sand_Flicker)
					USER.overlays-='Sshushin.dmi';USER.overlays+='Sshushin.dmi'
					spawn(6)
						USER.overlays-='Sshushin.dmi'
				else
					USER.overlays -= 'Shushin.dmi';USER.overlays+='Shushin.dmi'
					spawn(6)
						USER.overlays-='Shushin.dmi'
				if(USER.shunshin==2)
					for(var/mob/M in oview(1))
						M.Bloody();M.Vitality-=10
				var/turf/T = src
				for(var/mob/LA in getline(USER,T))
					if(ismob(LA,/mob/Village/Prisons))
						return
					else
						USER.loc=LA
				for(var/turf/LA in getline(USER,T))
					if(istype(LA,/turf/AAADensity))
						return
					else
						USER.loc=LA
					sleep(0)
			//	USER.loc = T
/*
				if(usr.Clan=="Sabaku")
					for(var/mob/Sand/SunaNoTate/A in world)
						if(A.Owner==usr)
							A.loc=usr.loc;A.dir=usr.dir*/
				USER.Chakra-=5;USER.shunshin=0
		else if(usr.Touei&&usr.FrozenBind==""&&!usr.Frozen&&!usr.Frozen2&&usr.Stun<1&&!usr.caught&&usr.Status!="Asleep")
			if(!src.density&&src.z==usr.z)
				var/obj/Jutsu/Elemental/Raiton/R=new()
				R.icon_state="Touei";R.loc=src;R.layer=6
				spawn(5)
					del(R)
				flick("zan",usr)
				sleep(1)
				usr.loc=src
		else if(usr.Pill!="Red")
			if(usr.Shibari||usr.hyoushou||usr.caught)
				usr << "Your bound by something and are unable to move!"
				return
		else
			return..()


obj/Jutsu
	var
		JutsuLevel=0
		Owner
	Weapons
		icon='Icons/Weapons.dmi'
		Move_Delay=0
		density=1
		layer=4
		var
			Damage1=3
			Damage2=10
			Type="Pierce"
			Throwing_Speed=1
			Critical_Ratio=15

			Effect=""
			Distance=0
			Exploding=0

			StateChanged=0

			Clay=0
			Golden=0
			Clay_Speed=0

			Elementz=""
			SeIconstate=""

			Path=""
			Paper=0
			tmp
				ShotFromBow=0
				ShadowClone=0

				Resistance=0

				Poisoned=0
				PoisonResistance=0
				PoisonTime=0
				PoisonTimer=0
				PoisonHealth=0
				PoisonStamina=0
				PoisonChakra=0
				PoisonChakraR=0
				PoisonBones=0
				PoisonBlood=0
				PoisonOrgans=0
				Paralyzing_Stun=0
				Death_Poison=0

		DblClick()
			if(StateChanged)
				if(src.ShadowClone)
					var/obj/Effects/SmokeCloud/A12=new();A12.loc=src.loc
					del(src)
				usr<<"You pick up [src.name]!"
				var/T = text2path("/obj/Inventory/Throwing_Weapons/[Path]")
				var/FoundThem=0
				var/obj/Inventory/Throwable_Weapons/xxA=T
				for(xxA in usr.ThrowableWeapons)
					xxA.Amount+=1
					FoundThem=1;xxA.Update()
				if(!FoundThem)
					var/obj/Inventory/Throwable_Weapons/A = new T
					A.MerchantOwner=null;A.MerchantHasIt=0
					A.Amount=1;usr.ThrowableWeapons+=A
				del(src)
		proc
			ChangeState()
				if(src.Path==""||src.Clay||src.Golden||src.Paper)
					del(src)
				src.icon='Icons/Weapons2.dmi'
				var/D=src.icon_state
				var/R=rand(1,3)
				src.icon_state="[D][R]"
				StateChanged=1
				density=0
				walk(src,0)
				spawn(100)
					if(src.ShadowClone)
						var/obj/Effects/SmokeCloud/A12=new();A12.loc=src.loc
					del(src)
			Explode()
				//Make it easier if it's a proc.
				var/mob/O=src.Owner
				if(src.Clay==2)
					if(src.Elementz=="Fire")
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=locate(src.x+1,src.y,src.z);KK.Capacity=O.Capacity*1.25;KK.Owner=O;KK.icon_state="5";KK.JutsuLevel=O.Capacity/4
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKK=new();KKK.loc=locate(src.x-1,src.y,src.z);KKK.Capacity=O.Capacity*1.25;KKK.Owner=O;KKK.icon_state="5";KKK.JutsuLevel=O.Capacity/4
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKK=new();KKKK.loc=locate(src.x,src.y+1,src.z);KKKK.Capacity=O.Capacity*1.25;KKKK.Owner=O;KKKK.icon_state="5";KKKK.JutsuLevel=O.Capacity/4
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKKK=new();KKKKK.loc=locate(src.x,src.y-1,src.z);KKKKK.Capacity=O.Capacity*1.25;KKKKK.Owner=O;KKKKK.icon_state="5";KKKKK.JutsuLevel=O.Capacity/4
					if(src.Elementz=="Earth")
						var/b=8
						while(b>0)
							var/obj/Jutsu/Elemental/Doton/Doryuudan5/D=new()
							D.name="[O]";D.loc=src.loc
							D.icon_state="missle2";D.Sharpnel=1
							D.pixel_x=rand(-10,10);D.pixel_y=rand(-10,10)
							D.Capacity=O.Capacity*(rand(8,9)*0.1);D.dir=b;D.Owner=src;walk(D,D.dir);D.JutsuLevel=O.Capacity
	//						sleep(0)
							b--
					if(src.Elementz=="Wind")
						for(var/mob/M in oview(src,4))
							spawn()
								var/turf/X=src.loc
								PushBackOfEpicProportions(O,6,X)
							spawn() AttackEfx3(M.x,M.y,M.z,M.dir)
							viewers()<<sound('SFX/HitMedium.wav',0)
							M.DamageProc(rand(100,200),"Stamina",O)
					if(src.Elementz=="Water")
						var/obj/Jutsu/Shockwave/A=new();A.Owner=src.Owner;A.loc=locate(src.x,src.y,src.z)
					//	var/obj/Jutsu/Shockwave/B=new();B.Owner=src.Owner;B.loc=locate(src.x+1,src.y,src.z)
					//	var/obj/Jutsu/Shockwave/C=new();C.Owner=src.Owner;C.loc=locate(src.x,src.y+1,src.z)
					//	var/obj/Jutsu/Shockwave/D=new();D.Owner=src.Owner;D.loc=locate(src.x,src.y-1,src.z)
					if(src.Elementz=="Lightning")
						for(var/turf/T in oview(src,1))
							var/obj/Jutsu/Elemental/Raiton/ChidoriNagashi/A=new();A.Capacity=10;A.Offensive=1;A.loc=T;A.Owner=O;A.Capacity=O.Capacity;A.JutsuLevel=O.Capacity
					del(src)
				else

					var/obj/Jutsu/Explosion/K=new();K.loc=src.loc;K.Owner=O
					del(src)
		New()
			..()
			spawn(75)
				//After 7.5 seconds, if it hasn't fallen yet, it stops.
				src.pixel_x+=rand(-2,2)
				src.pixel_y+=rand(-2,2)
				if(!src.StateChanged&&src.Clay!=2)
					src.ChangeState()
		Move()
			var/mob/O=src.Owner
			src.Resistance++
			if(src.ShotFromBow&&prob(50))
				src.Resistance--
			if(src.ShotFromBow)
				src.Quick(3)
			if(src.Resistance>=10&&!O.Speed_Keep)
				if(src.Clay<2||src.Paper)
					src.Move_Delay++
					if(src.Move_Delay==5)
						src.ChangeState()
			..()

		Bump(A)
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				var/ArmorAddUpForM=0
				if(Clay==2)
					src.loc=M.loc;return
				for(var/obj/Inventory/Gear/CA in M.contents)
					if(CA.Equipped)
						ArmorAddUpForM+=CA.ArmorAddOn
				if(prob(ArmorAddUpForM)||M.Deflection)
					view(M)<<sound('SwordClash.wav',0);src.dir=turn(src.dir,45);walk(src,src.dir)
					M.Deflection=0
					sleep(5)
					if(src.Exploding)
						src.Explode()
					else
						src.ChangeState()

				var/damage=rand(Damage1,Damage2)
				if(O.Sharp_Paper>0&&src.Paper)
					src.Type="Pierce"
					damage=damage*O.Sharp_Paper
				if(Poisoned>0)
					M.PoisonAdd(O,PoisonResistance,PoisonTime,PoisonTimer,PoisonHealth,PoisonStamina,PoisonChakra,PoisonChakraR,PoisonBones,PoisonOrgans,PoisonBlood,Paralyzing_Stun,Death_Poison)

				if(Type=="Pierce")
					damage=((M.Max_Vitality*(damage*0.01))/(src.Move_Delay+1))
					damage=damage/4
					M.DamageProc(damage,"Health",O)
					M.Bloody();viewers(M)<<sound('SFX/Slice.wav',0)
				if(Type=="Strike")
					damage=damage/(src.Move_Delay+1)
					M.DamageProc(damage,"Stamina",O)
				if(src.Exploding)
					src.Explode()
				else
					src.loc=M.loc
					src.ChangeState()
			if(isobj(A))
				if(src.Clay==2)
					src.Explode()
				if(istype(A,/obj/Jutsu/Weapons)&&src.Clay<1)
					var/obj/Jutsu/Weapons/Q = A
					if(Q.Move_Delay==src.Move_Delay)
						viewers(src)<<sound('SFX/SwordClash.wav',0);src.dir=turn(src.dir,rand(-315,315));walk(src,src.dir)
						sleep(5)
						if(src.Exploding)
							src.Explode()
						else
							src.ChangeState()
				var/obj/F=A
				if(F.density&&src.Clay<1)
					if(src.ShotFromBow)
						viewers(src)<<sound('SFX/BowHit.wav',0)
					if(src.Exploding)
						src.Explode()
					else
						src.loc=F.loc
						src.ChangeState()
			if(istype(A,/turf/)&&src.Clay<2)
				var/turf/T = A
				if(T.density)
					if(src.ShotFromBow)
						viewers(src)<<sound('SFX/BowHit.wav',0)
					if(src.Exploding)
						src.Explode()
					else
						src.loc=T.loc
						src.ChangeState()

	Elemental
		var/Element=""
		Katon
			icon='Icons/Jutsu/KatonTechniques.dmi'
		Suiton
			icon='Icons/Jutsu/SuitonTechniques.dmi'
		Raiton
			icon='Icons/Jutsu/RaitonTechniques.dmi'
		Fuuton
			icon='Icons/Jutsu/FuutonTechniques.dmi'
		Doton
			icon='Icons/Jutsu/DotonTechniques.dmi'
		Sand
			icon='Icons/Jutsu/Suna.dmi'
	SmallExplosion
		icon='Icons/Jutsu/Explosion(1).dmi'
		icon_state="Explode"
		JutsuLevel=150
		layer=MOB_LAYER+2
		dir=NORTH
		New()
			..()
			spawn()
				spawn() src.SoundEngine('SFX/Bang.wav',100)
				while(src)
					sleep(1)
					src.CreateSmoke("Light")
					for(var/mob/M in oview(1,src))
						if(M.Explosive_Awareness>=5&&!M.aflagged)
							if(prob(5))
								step_away(M,src)
						else if(M&&!M.UsingDomu&&!M.Kaiten&&!M.sphere)
							var/damage=M.Max_Stamina*0.125;var/damage2=M.Max_Vitality*0.15
							if(M.Mogu)
								damage=damage/2;damage2=damage2/2
							if(M.Danger_Close)
								damage=damage-damage*0.25
								damage2=damage2-damage2*0.25
			//				if(M.PaperStyleDance)
			//					M.PaperStyleDance=0
							view(M)<<output("<font color=red>[M] has been hit by the explosion!</font>","Attack")
							if(M)
								spawn()
									M.DamageProc(damage,"Stamina",src.Owner)
								spawn()
									M.DamageProc(damage2,"Health",src.Owner)
									M.HitBack(rand(5,8),rand(1,8))
			spawn(5)
				del(src)
	Shockwave
		icon='Icons/Jutsu/explosion2.dmi'
		icon_state="center"
		density=0
		New()
			..()
			spawn()
				if(src.icon_state=="center")
					if(src.icon_state=="center")
						spawn(8)
							src.SoundEngine('SFX/WindSFX.wav',10)
						spawn()
							for(var/mob/M in oview(src,2))
								if(M.Kaiten||M.sphere||M.Mogu)
									return
								var/mob/O=src.Owner
								var/damage=round(rand(O.Capacity*325,O.Capacity*450))
								damage=damage/(M.Endurance)
								M.DamageProc(damage,"Stamina",O)
								M.HitBack(3,get_dir(src,M))
					var/Start=8
					while(Start>0)
						var/obj/Jutsu/Shockwave/A=new();A.Owner=src.Owner;A.icon_state="1"
						A.dir=Start;A.loc=src.loc;walk(A,A.dir)
						if(A.dir==0)
							del(A)
						Start--
					spawn(3)
						del(src)
				else
					spawn(15)
						del(src)
				while(src)
					sleep(3)
					if(src.icon_state=="1"||src.icon_state=="2"||src.icon_state=="3")
						for(var/mob/M in src.loc)
							if(M.Kaiten||M.sphere||M.Mogu)
								return
							var/mob/O=src.Owner
							var/damage=round(rand(O.Capacity*250,O.Capacity*325))
							if(src.icon_state=="2")
								damage=damage*0.75
							if(src.icon_state=="3")
								damage=damage*0.5
							damage=damage/(M.Endurance)
							M.DamageProc(damage,"Stamina",O)
							if(M.Current)
								M.CurrentOn++;spawn(30)
									M.CurrentOn--
							M.dir=src.dir
							if(M.FrozenBind=="")
								M.HitBack(1,src.dir)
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
	Explosion
		icon='Icons/Jutsu/Explosion(1).dmi'
		icon_state="ExplodeMiddle"
		JutsuLevel=150
		layer=MOB_LAYER+2
		dir=NORTH
		New()
			spawn() src.SoundEngine('SFX/Bang.wav',100)
			..()
			overlays+=/obj/Jutsu/Explosion/A;overlays+=/obj/Jutsu/Explosion/B;overlays+=/obj/Jutsu/Explosion/C;overlays+=/obj/Jutsu/Explosion/D
			overlays+=/obj/Jutsu/Explosion/E;overlays+=/obj/Jutsu/Explosion/F;overlays+=/obj/Jutsu/Explosion/G;overlays+=/obj/Jutsu/Explosion/H
			spawn()
				sleep(1)
				spawn(1)
					spawn() src.CreateSmoke()
		//			for(var/obj/NinjaEquipment/TheWires/W in oview(1,src))
		//				spawn() W.BurnWire()
				for(var/mob/M in oview(1,src))
					spawn()

						if(M.Explosive_Awareness>=5&&!M.aflagged)
							if(prob(5))
								step_away(M,src)
						else if(M&&/*!M.UsingDomu&&*/!M.Kaiten/*&&!M.sphere*/)
							var/damage=M.Max_Stamina*0.25;var/damage2=M.Max_Vitality*0.30
							if(M.Mogu)
								damage=damage/2;damage2=damage2/2
							if(M.Danger_Close)
								damage=damage-damage*0.25
								damage2=damage2-damage2*0.25
		//					if(M.PaperStyleDance)
		//						M.PaperStyleDance=0
							view(M)<<output("<font color=red>[M] has been hit by the explosion!</font>","Attack")
							if(M)
								spawn()
									M.DamageProc(damage,"Stamina",src.Owner)
								spawn()
									M.DamageProc(damage2,"Health",src.Owner)
									M.HitBack(rand(5,8),rand(1,8))
			spawn(5)
				del(src)
		A
			icon_state="ExplodeTopLeft"
			pixel_x = -32
			pixel_y = 32
			layer=MOB_LAYER+1
		B
			icon_state="ExplodeTopMiddle"
			pixel_y = 32
			layer=MOB_LAYER+1
		C
			icon_state="ExplodeTopRight"
			pixel_x = 32
			pixel_y = 32
			layer=MOB_LAYER+1
		D
			icon_state="ExplodeMiddleLeft"
			pixel_x = -32
			layer=MOB_LAYER+1
		E
			icon_state="ExplodeMiddleRight"
			pixel_x = 32
			layer=MOB_LAYER+1
		F
			icon_state="ExplodeBottomLeft"
			pixel_x = -32
			pixel_y = -32
			layer=MOB_LAYER+1
		G
			icon_state="ExplodeBottomMiddle"
			pixel_y = -32
			layer=MOB_LAYER+1
		H
			icon_state="ExplodeBottomRight"
			pixel_x = 32
			pixel_y = -32
			layer=MOB_LAYER+1




obj/Effects/SmokeCloud
	icon='NarutoStuff.dmi'
	icon_state="Smoke"
	layer=MOB_LAYER+2
	New()
		src.SoundEngine('SFX/Smoke.wav',100)
		..()
		spawn(5)
			del(src)
obj/Blood
	icon='Icons/HUD/Blood.dmi'
	var
		Destination
		Owner
		AcidicProperties=0
	proc
		FormWall()
			icon='Icons/Jutsu/KetsuekiTechniques.dmi'
			flick("Form Wall",src)
			spawn(600)
				del(src)
			while(src.Destination!=null)
				if(src.loc==Destination)
					src.density=1;src.icon_state="Wall"
				sleep(2)
	New()
		..()
		spawn(1200)
			del(src)
	DblClick()
		if(usr.BloodClone>0)
			usr.BloodClone--
			if(usr.BloodClone<0)
				usr.BloodClone=0
			var/mob/Clones/Clone/K=new();K.CloneType="TKageBunshin"
			K.loc=src.loc;K.Owner=src;K.Physique=usr.Max_Physique;K.Endurance=0;K.Vitality=usr.Vitality/10;usr.Chakra-=usr.Chakra/10
			for(var/V in src.vars)
				var/list/BAD = list("locs","cansave","GateIn","key","ckey","client","type","parent_type","verbs","vars","group","x","y","z","loc","contents","alterV","alterC","alterR","OriginalVillage","Orank","OClan","ImmuneToDeath","Owner")
				if(!BAD.Find(V))
					K.vars[V] = usr.vars[V]
			if(K)
				K.icon=src.icon;K.overlays+=src.overlays;K.name="[src.name]";K.Clone=1;K.Sprinting=1
			del(src)

	Click()
		if(usr.BloodShot)
			usr.BloodShot=0
			var/obj/Jutsu/Blood/Blood_Whatever/A=new();A.Owner=usr;A.icon_state="Ball"
			if(Owner)
				A.BloodOwner=Owner
			if(AcidicProperties)
				A.AcidicProperties=src.AcidicProperties
			A.loc=src.loc;walk(A,usr.dir)

//Blood Effects:
proc/Blood(dx,dy,dz,mob/M)
	spawn()
		var/random=rand(1,13)
		if(random>5) return
		var/obj/o=new/obj/effect(locate(dx,dy,dz));o.icon='Icons/HUD/Blood.dmi';var/r=rand(1,7);flick("[r]",o);var/obj/Blood/x=new/obj/Blood(locate(dx,dy,dz))

		if(M)
			x.Owner=M
			x.AcidicProperties+=(M.Acid_Blood*10)
			x.AcidicProperties+=M.Acidic_Burn
		spawn(9)
			del(o)
			if(!x)return
			var/v=rand(1,7);x.pixel_x=rand(-8,8);x.pixel_y=rand(-8,8);x.icon_state="l[v]"
mob/proc/Bloody()
	spawn()
		var/random=rand(1,13)
		if(prob(25))
			Hit_Vitals("Blood",1)

		if(prob(1))
			src.PPasives_Add("Basic/Blood_Passives/Blood_Ninja")
		if(random>5) return
		var/obj/o=new/obj/effect(locate(src.x,src.y,src.z));o.icon='Icons/HUD/Blood.dmi';var/r=rand(1,7);flick("[r]",o);var/obj/Blood/x=new/obj/Blood(locate(src.x,src.y,src.z));x.Owner=src
		x.Owner=src
		x.AcidicProperties+=(src.Acid_Blood*10)
		x.AcidicProperties+=src.Acidic_Burn
		spawn(9)
			del(o)
			if(!x)return
			var/v=rand(1,7);x.pixel_x=rand(-8,8);x.pixel_y=rand(-8,8);x.icon_state="l[v]"



/*
Rock Creation System:
*/
obj/Effects/Rocks
	icon='Icons/Jutsu/RockEffects.dmi'
	icon_state="1"
	layer=MOB_LAYER+1
	New()
		src.icon_state="[rand(1,6)]"
		src.pixel_x+=rand(4,30)
		src.pixel_y+=rand(4,30)
		spawn(3)
			del(src)
atom/proc/CreateRocks(Range)
	var/z=1
	if(Range=="Light")
		z=rand(3,5)
	if(Range=="Medium")
		z=rand(3,10)
	if(Range=="Strong")
		z=rand(10,20)
	while(z>0)
		var/obj/Effects/Rocks/s=new/obj/Effects/Rocks
		s.loc=src.loc
		z--

/*
Smoke Creation System:
*/
obj/Effects/smoke
	icon='Icons/Jutsu/NarutoStuff2.dmi'
	icon_state="Broken"
	layer=MOB_LAYER+1
	New()
		var/randz=rand(1,4)
		if(randz==1) src.dir=NORTHEAST
		if(randz==2) src.dir=NORTHWEST
		if(randz==3) src.dir=SOUTHEAST
		if(randz==4) src.dir=SOUTHWEST
		spawn(1)
			src.pixel_x-=16;src.pixel_y-=16
			src.pixel_x+=rand(1,16);src.pixel_y+=rand(1,16)
			while(src)
				if(src.dir==NORTHEAST)
					src.pixel_x+=rand(-1,8);src.pixel_y+=rand(-1,8)
				if(src.dir==NORTHWEST)
					src.pixel_x+=rand(-8,1);src.pixel_y+=rand(-1,8)
				if(src.dir==SOUTHEAST)
					src.pixel_x+=rand(-1,8);src.pixel_y+=rand(-8,1)
				if(src.dir==SOUTHWEST)
					src.pixel_x+=rand(-8,1);src.pixel_y+=rand(-8,1)
				sleep(5)
		var/r=rand(20,30)
		spawn(r)
			del(src)
mob/proc/CreateSmoke(Range)
	var/z=1
	if(Range=="Light")
		z=rand(5,10)
	if(Range=="Medium")
		z=rand(12,15)
	if(Range=="Strong")
		z=rand(20,23)
	while(z>0)
		var/obj/s=new/obj/Effects/smoke
		s.loc=src.loc
		z--
obj/proc/CreateSmoke()
	var/z=rand(5,12)
	while(z>0)
		var/obj/s=new/obj/Effects/smoke
		s.loc=src.loc
		z--
		sleep(1)
turf/proc/CreateSmoke(Range)
	var/z=1
	if(Range=="Light")
		z=rand(5,10)
	if(Range=="Medium")
		z=rand(7,12)
	if(Range=="Strong")
		z=rand(12,15)
	while(z>0)
		var/obj/s=new/obj/Effects/smoke
		s.loc=src.loc
		z--

//Smoke Bomb
mob/proc/SmokeBomb(Range)
	var/z=1
	if(Range=="Light")
		z=rand(20,30)
	if(Range=="Medium")
		z=rand(35,45)
	if(Range=="Strong")
		z=rand(55,70)
	while(z>0)
		var/obj/s=new/obj/Effects/SmokeA
		if(Range=="Strong")
			for(var/turf/T in oview(1,src))
				var/obj/a=new/obj/Effects/SmokeA
				a.loc=T
		s.loc=src.loc
		z--
mob/owner/verb/TestLargeSmokeBomb()
	src.LSmokeBomb()
mob/proc/LSmokeBomb()
	var/z=0
	while(z<6)
		for(var/turf/T in oview(z,src))
			if(get_dist(T,src)==z)
				var/n=rand(10,15)
				while(n>0)
					var/obj/a=new/obj/Effects/SmokeA
					a.loc=T
					n--
		z++
		sleep(7)

obj/Effects/SmokeA
	icon='NarutoStuff.dmi'
	icon_state="SmokeR"
	layer=MOB_LAYER+1
	New()
		flick("SmokeA",src)
		var/randz=rand(1,4)
		if(randz==1) src.dir=NORTHEAST
		if(randz==2) src.dir=NORTHWEST
		if(randz==3) src.dir=SOUTHEAST
		if(randz==4) src.dir=SOUTHWEST
		spawn(1)
			src.pixel_x+=rand(-16,16)
			src.pixel_y+=rand(-16,16)
			while(src)
				if(src.dir==NORTHEAST)
					src.pixel_x+=rand(-1,8)
					src.pixel_y+=rand(-1,8)
				if(src.dir==NORTHWEST)
					src.pixel_x+=rand(-8,1)
					src.pixel_y+=rand(-1,8)
				if(src.dir==SOUTHEAST)
					src.pixel_x+=rand(-1,8)
					src.pixel_y+=rand(-8,1)
				if(src.dir==SOUTHWEST)
					src.pixel_x+=rand(-8,1)
					src.pixel_y+=rand(-8,1)
				sleep(5)
		var/r=rand(70,120)
		spawn(r)
			del(src)
	Del()
		flick("SmokeD",src)
		sleep(3)
		..()


mob/proc/CreateBubbles(Range)
	var/z=1
	if(Range=="Light")
		z=rand(1,3)
	if(Range=="Medium")
		z=rand(3,5)
	if(Range=="Strong")
		z=rand(5,10)
	if(Range=="Da Heavy")
		z=rand(5,10)

	while(z>0)
		var/obj/s=new/obj/Effects/Bubbles
		if(Range=="Da Heavy")
			s.icon_state=pick("HeavyBubble1","HeavyBubble2","HeavyBubble3","HeavyBubble4")
		s.loc=src.loc
		z--
obj/proc/CreateBubbles(Range)
	var/z=1
	if(Range=="Light")
		z=rand(1,3)
	if(Range=="Medium")
		z=rand(3,5)
	if(Range=="Strong")
		z=rand(5,10)
	while(z>0)
		var/obj/s=new/obj/Effects/Bubbles
		s.loc=src.loc
		z--
obj/Effects/Bubbles
	icon='Icons/Jutsu/SuitonTechniques.dmi'
	icon_state="Bubbles"
	layer=MOB_LAYER+1
	New()
		var/randz=rand(1,4)
		if(randz==1) src.dir=NORTHEAST
		if(randz==2) src.dir=NORTHWEST
		if(randz==3) src.dir=SOUTHEAST
		if(randz==4) src.dir=SOUTHWEST
		spawn(1)
			src.pixel_x+=rand(14,18)
			src.pixel_y+=rand(14,18)
			while(src)
				if(src.dir==NORTHEAST)
					src.pixel_x+=rand(-1,8)
					src.pixel_y+=rand(-1,8)
				if(src.dir==NORTHWEST)
					src.pixel_x+=rand(-8,1)
					src.pixel_y+=rand(-1,8)
				if(src.dir==SOUTHEAST)
					src.pixel_x+=rand(-1,8)
					src.pixel_y+=rand(-8,1)
				if(src.dir==SOUTHWEST)
					src.pixel_x+=rand(-8,1)
					src.pixel_y+=rand(-8,1)
				sleep(5)
		var/r=rand(5,10)
		spawn(r)
			del(src)