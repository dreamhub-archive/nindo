mob/var
	tmp/UnableToChargeChakra=0
	tmp/ByakuganTrack=0
	tmp/Byawatching=0
	tmp/KaitenCharge=0
	tmp/Kuusho=0
	tmp/TenketsuHagemi
	tmp/ByakuganExplode=0
	tmp/JC=0
	tmp/Kaiten=0
	tmp/bya=0
	tmp/DoingPalms=0

	tmp/ScreenX=19
	tmp/ScreenY=19
mob/proc
	ByaChakra()
		for(var/mob/M in world)
			if(M.client&&M!=src&&src.bya&&M.z==src.z)
				spawn()
					var/image/I=image('Icons/Jutsu/Chakra Pulse.dmi',M,"",FLY_LAYER+999999999999999999)
					src << I;spawn(300) del(I)
					while(I)
						var/Percentage=(M.ChakraResevoir+1)/M.MaxChakraResevoir
						Percentage=Percentage*100
						if(Percentage>50)
							I.icon_state=""
						else if(Percentage<50&&Percentage>0)
							I.icon_state="low"
						else if(Percentage<=0)
							I.icon_state="none"
						sleep(10)
	RangeExtension()
		if(src.ScreenX!=19&&src.ScreenY!=19)
			src.ScreenX=19;src.ScreenY=19
			src.client.view="[src.ScreenX]x[src.ScreenY]"
			winset(usr, "default.mapwindow", "icon-size=32")
		else if(src.bya)
			if(src.ScreenX==19&&src.ScreenY==19)
				src.ScreenX=24;src.ScreenY=24
				src.client.view="[src.ScreenX]x[src.ScreenY]"
				winset(usr, "default.mapwindow", "icon-size=0")

	Make_HC()
		var/a=25;var/b=-2;var/c=2;var/d=5;var/e=1;var/f=""
		while(a>0)
			var/obj/HyuugaCircle/H=new()
			if(d==5) f="a"
			if(d==4) f="b"
			if(d==3) f="c"
			if(d==2) f="d"
			if(d==1) f="e"
			H.icon_state="[f][e]";H.Owner=src;e ++
			if(e>5)
				e=1;d --
			H.loc=locate(src.x+b,src.y+c,src.z);b ++
			if(b>2)
				b=-2;c --
			a --
obj/Jutsu/Hyuuga
	Jyuuken
		icon = 'Icons/Jutsu/jyuken.dmi'
		icon_state = ""
		density=1
		invisibility=99
		var/Capacity
		New()
			src.pixel_x = rand(-8,8);src.pixel_y = rand(-8,8)
			..()
		Bump(A)
			if(ismob(A))
				var/mob/M=A;var/mob/O=src.Owner
				if(M.Kaiten)
					return
				var/damage = round(src.Capacity);damage=round(damage/(M.Endurance))
				spawn()
					JyuukenEfx(M.x,M.y,M.z)
				M.Stamina-=damage
				spawn() M.HitBack(5,src.dir)
				spawn() M.Death(O)
				if(prob(50))
					M.Chakra-=M.Max_Chakra*0.02
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	JyuukenBig
		icon = 'Icons/Jutsu/jyuken.dmi'
		icon_state = "big"
		density=1
		invisibility=50
		var/Capacity
		New()
			src.pixel_x = rand(-8,8);src.pixel_y = rand(-8,8)
			..()
			spawn()
				while(src)
					sleep(1)
					for(var/mob/M in oview(1,src))
						spawn(1)
							var/mob/O=src.Owner
							if(M!=O&&!M.Kaiten)
								var/damage = round(src.Capacity/1.3);damage=round(damage/(M.Endurance))
								if(damage>1000)
									damage=1000
								spawn()
									JyuukenEfx(M.x,M.y,M.z)
								M.Stamina-=damage
								spawn() M.HitBack(10,src.dir)
								spawn() M.Death(O)
								if(prob(50))
									M.Chakra-=M.Max_Chakra*0.04
			spawn(30)
				del(src)
		Bump(A)
			if(istype(A,/mob/))
				var/mob/M=A
				M.loc=src.loc
				return
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	HyuugaCircle
		icon = 'Icons/Jutsu/HyuugaTechniques.dmi'
		density = 1
		icon_state = ""
		var/Owner
		New()
			..()
			spawn(300)
				del(src)
	Kaiten
		icon='Icons/Jutsu/HyuugaTechniques.dmi'
		icon_state="Kaiten"
		density=1
		layer=MOB_LAYER+1
		var
			Owner
			Strength
		Del()
			var/mob/O=src.Owner
			O.Kaiten=0
			..()
		New()
			..()
			spawn()
				var/mob/O=src.Owner
				var/distance=0
				distance=(round(O.KaitenCharge))
				if(distance<1) distance=1
				if(distance>10)
					distance=10
				while(src)
					sleep(1)
					spawn(1)
						for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
							del(src)
						for(var/obj/Jutsu/Elemental/Raiton/A in oview(distance))
							del(A)
						for(var/obj/Jutsu/A in oview(distance))
							spawn(1)
								if(A&&A.JutsuLevel)
									spawn(1)
										walk(A,0);step_away(A,src);sleep(1);step_away(A,src);sleep(1);step_away(A,src);sleep(1);step_away(A,src)
										if(A.speeding) walk(A,A.dir)
						for(var/obj/Jutsu/Weapons/A in oview(distance))
							spawn(1)
								if(A)
									spawn(1)
										walk(A,0);step_away(A,src);sleep(1);step_away(A,src);sleep(1);step_away(A,src);sleep(1);step_away(A,src)
										if(A.speeding) walk(A,A.dir)
					for(var/mob/M in oview(distance))
						spawn(1)
							if(M&&M!=src.Owner)
								var/hitback=distance-get_dist(M,src)
								if(hitback>4)
									hitback=4
								if(hitback<1)
									hitback=1
								spawn() M.HitBack(hitback,turn(get_dir(M,src),180))

								if(istype(M,/mob/Bugs/)) M.Vitality=0
								M.Death(src.Owner)
	KaitenZ
		icon='Icons/Jutsu/HyuugaTechniques.dmi'
		density=1
		icon_state="Kaiten"
		layer=MOB_LAYER+2
		var/Owner
		Del()
			var/mob/O=src.Owner
			O.Kaiten=0
			..()
		New()
			..()
			spawn()
				var/distance=0
//				var/mob/O=src.Owner
				distance=4
				if(distance<1) distance=1
				while(src)
					sleep(1)
					spawn(1)
						for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
							del(src)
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
						M.DamageProc(15,"Vitality",usr)
						spawn()M.Bloody();viewers()<<sound('SFX/Slice.wav',0)

obj/KaitenDustPart
	icon='Icons/Jutsu/HyuugaTechniques.dmi'
	icon_state="KaitenDust"
	layer=MOB_LAYER+3
	var/Owner
mob/hyuuga/ByakuganTrack
	name=""
	density=0
	New()
		spawn()
			while(src)
				src.Frozen=0;src.FrozenBind="";src.invisibility=99;src.Sprinting=1;src.Stun=0;sleep(50)
mob/proc
	ByakuganOn()
		if(!src.bya)
			src.overlays-='BEyes.dmi';src.overlays+='BEyes.dmi';src.ChakraSight(1);view()<<"[src]'s eyes grow brighter";src.bya=1;src.see_invisible=99
			src.see_infrared=src.Max_Chakra
		//	if(ByakuganMastery==0)
		//		src.AwardMedal("Byakugan!")
			src.verbs+=/mob/hyuuga/verb/ByakuganSearch
			for(var/obj/Passives/Clans/Hyuuga/Byakugan_Watch/ASD in src.Passives)
				src.verbs+=/mob/hyuuga/verb/Watch
			for(var/obj/Passives/Clans/Hyuuga/Byakugan_Sense/ASD in src.Passives)
				src.verbs+=/mob/hyuuga/verb/ByaSense
			for(var/obj/Passives/Clans/Hyuuga/I_Can_See_It/ASD in src.Passives)
				src.ByaChakra()
			src.AwardMedal("Byakugan!")
			while(src.bya)
				if(src.ByakuganExplode)
					src<<"Your byakugan closes immediately?! Your chakra is drained!";src.Chakra-=10000
					src.overlays-='BEyes.dmi';src.verbs-=/mob/hyuuga/verb/ByakuganSearch;src.verbs-=/mob/hyuuga/verb/ByaSense;src.verbs-=/mob/hyuuga/verb/Watch;src.bya=0;src.see_invisible=0
				src.Chakra-=50
				sleep(25)
		else
			if(src.bya)
				src<<"You release Byakugan.";src.see_infrared=0;src.overlays-='BEyes.dmi';src.verbs-=/mob/hyuuga/verb/ByakuganSearch;src.verbs-=/mob/hyuuga/verb/ByaSense;src.verbs-=/mob/hyuuga/verb/Watch;src.bya=0;src.see_invisible=0;src.ChakraSight(0)

	Kuusho(Number)
		if(src.firing||src.Kaiten)
			return
		if(src.FrozenBind=="Shibari")
			return

		var/ChakraCost=Number
		if(!src.bya)
			src.Kuusho=0;src<<"You need to have Byakugan on!";return
		else
			src.Kuusho=0
			src.Chakra-=ChakraCost
			if(src.target)
				src.dir=get_dir(src,src.target)
			if(prob(50))
				flick("AttackJyuuken2",src);src.Voice("Attack")
			else
				flick("AttackJyuuken",src);src.Voice("Attack")
//			if(src.StanceMastery>74&&src.Reflex>=30&&src.NinjutsuKnowledge>1000&&ChakraCost>1000)
//				var/obj/Jutsu/Hyuuga/JyuukenBig/J=new();J.nin=ChakraCost;J.loc=src.loc;J.Owner=src;J.dir=src.dir;walk(J,J.dir)
//			else
			var/obj/Jutsu/Hyuuga/Jyuuken/J=new();J.Capacity=src.Physique*100;J.loc=src.loc;J.Owner=src;J.dir=src.dir;walk(J,J.dir)
/*	TenketsuHagemi()
		if(src.firing||src.Kaiten||src.inso)
			return
		if(!src.bya)
			src<<"You need to have Byakugan on!";return
		else
			src.Chakra-=100
			for(var/mob/M in get_step(src,src.dir))
				M<<"You were struck in one of your Chakra Points!";src<<"You struck [M] in one of their tenketsu points, slowly rejuvinating their chakra.";sleep(100);M.TenketsuHagemi=1;M<<"You suddenly feel your chakra being regenerated tremendously!"
				while(M.TenketsuHagemi)
					M.Chakra+=rand(10,50);M.ChakraResevoir+=M.MaxChakraResevoir*0.01
					if(M.Chakra>=M.Max_Chakra||M.ChakraResevoir>=M.MaxChakraResevoir)
						M.Chakra=M.Max_Chakra;M.TenketsuHagemi=0
					if(M.ChakraResevoir>=M.MaxChakraResevoir)
						M.ChakraResevoir=M.MaxChakraResevoir;M.TenketsuHagemi=0
					sleep(5)
				return*/
	Kaiten()
		if(src.firing)
			return
		if(src.FrozenBind!="")
			src<<"You're frozen, you can't spin now.";return
		if(!src.Kaiten&&!src.firing)
			src.Frozen2=1;src.firing=1;src.ChakraDrain(2500);var/ChargeTime=1;src<<"You enter into stance. Tap Z rapidly to charge the strength of the Kaiten!";src.client.screen+=new/obj/Effects/ZMash;src.KaitenCharge=1
			while(ChargeTime)
				src.icon_state="JyuukenStance";ChargeTime--;sleep(10)
			for(var/obj/Effects/ZMash/AAC in src.client.screen)
				del(AAC)
			src<<"Press and Release X to stop Rotation. It will automatically stop after [(round(25))/10] seconds.";src.dir=NORTH;sleep(1);src.dir=EAST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=WEST
			if(src.havekonchuu)	{src.konchuudraining=0;src.konchuuperson=null;src.havekonchuu=0;src<<"A bug fell off your back.."}
			var/obj/Kaiten/A=new();A.Owner=src;A.loc=src.loc;A.Strength=src.KaitenCharge;var/obj/KaitenDustPart/B=new();B.Owner=src;B.loc=src.loc
			src.Kaiten=1;spawn(round(25))
				src.Kaiten=0
			var/ZA=1
			while(ZA==1)
				if(src.Kaiten)
					src.dir=NORTH;sleep(1);src.dir=EAST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=WEST;src.Stamina-=round(src.Max_Stamina*0.01)
				else
					src.CreateCrator();src.firing=0;src.Frozen2=0
					for(var/obj/Kaiten/AAA in world)
						if(src==AAA.Owner)
							del(AAA)
					for(var/obj/KaitenDustPart/BBB in world)
						if(src==BBB.Owner)
							del(BBB)
					ZA=0
			if(!src.Spinstill)
				src.Frozen2=1
			src.dir=NORTH;sleep(1);src.dir=EAST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=WEST;src.Frozen2=0
			src.KaitenCharge=0
			if(prob(10)&&!src.Spinstill)
				src.PPasives_Add("Fighting/Fighting_Styles/Gentle_Fist_Passives/Spinstill")
			if(prob(5))
				src.PPasives_Add("Fighting/Fighting_Styles/Gentle_Fist_Passives/Reverse_Spin")
	KaitenKizu()
		if(src.firing)
			return
		if(src.FrozenBind!="")
			src<<"You're frozen right now, you can't spin.";return
		if(!src.Kaiten&&!src.firing)
			src.Frozen2=1;src.firing=1;src.dir=NORTH;sleep(1);src.dir=EAST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=WEST;var/obj/KaitenZ/A=new();A.Owner=src;A.loc=src.loc;var/obj/KaitenDustPart/B=new();B.Owner=src;B.loc=src.loc;src.Kaiten=1;spawn(30)
				src.Kaiten=0
			var/ZA=1
			while(ZA==1)
				if(src.Kaiten)
					src.dir=NORTH;sleep(1);src.dir=WEST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=EAST
				else
					src.CreateCrator();src.firing=0;src.Frozen2=0
					for(var/obj/KaitenZ/AAA in world)
						if(src==AAA.Owner)
							del(AAA)
					for(var/obj/KaitenDustPart/BBB in world)
						if(src==BBB.Owner)
							del(BBB)
					ZA=0
			if(!src.Spinstill)
				src.Frozen2=1
			src.dir=NORTH;sleep(1);src.dir=EAST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=WEST;src.Frozen2=0
			src.KaitenCharge=0
	HakkeRokujonyonshou()
		if(src.FrozenBind=="Shibari"||src.Kaiten)
			return
		var/Drain=250;src.icon_state="JyuukenStance";src.Stamina-=Drain;src.DoingPalms=2;src.AttackDelay=1;src.firing=1;src.Make_HC();src.canattack=0
		var/HowFast=0
		var/Mas=0
		for(var/obj/Passives/Fighting/Fighting_Styles/Gentle_Fist_Passives/Sixty_Four_Drive/ASD in src.Passives)
			HowFast=ASD.Mastery/10
			Mas=ASD.Mastery
			if(HowFast>0.9)
				HowFast=0.9
		spawn(30-Mas)
			src.Frozen=0;src.firing=0;src.canattack=1;src.AttackDelay=0;src.icon_state=""
		sleep(30-Mas)
		for(var/obj/HyuugaCircle/H in world)
			if(H.Owner==src)
				del(H)
		if(prob(50))
			src.PPasives_Add("Fighting/Fighting_Styles/Gentle_Fist_Passives/Sixty_Four_Drive")

		var/Doing128=0
		if(src.DoingPalms!=3)
			src.DoingPalms=1
		if(src.DoingPalms==3)
			Doing128=1
		for(var/mob/M in oview(1,src))
			spawn()
				if(!M.knockedout&&!M.CaughtUnderground)
					var/i=128;var/A=0;var/ChanceToCauseBlood=0
					if(Doing128)
						i=i*2
					ChanceToCauseBlood=1
					while(i>0&&get_dist(M,src)<=2)
						if(src.knockedout||get_dist(M,src)>2||!src.bya&&!src.Tenketsu_Memory)
							i=0
						src.AttackDelay=1;src.dir=get_dir(src,M);src.JC++
						spawn(5)
							if(src.JC>0)
								src.JC--
						M.Frozen=1;M.firing=1
						if(prob(50))
							flick("AttackJyuuken2",src);src.Voice("Attack")
						else
							flick("AttackJyuuken",src);src.Voice("Attack")
						if(M.JC>0)
							viewers()<<sound('SFX/JyukenClash.wav',0);M.dir=get_dir(M,src);var/a=pick("AttackJyuuken","AttackJyuuken2");flick(a,M);spawn() AttackEfx3(M.x,M.y,M.z,M.dir)
							M.JC--
						else
							var/damage1=round(rand(src.Physique*0.4,src.Physique))
							if(M.NenkinOn)
								damage1=0
							M.Stamina-=damage1/(M.Endurance/5);spawn()JyuukenEfx(M.x,M.y,M.z)
							if(!M.NenkinOn)
								M.Chakra-=M.Max_Chakra*0.0075
							if(M.Guarding)
								viewers()<<sound('SFX/Guard.wav',0)
							else
								viewers()<<sound('SFX/HitWeak.wav',0)
								if(!M.Guarding)
									flick("hit",M)
							if(damage1>0)
								M.Voice("Hurt")
						if(A==2)
							view() << "<font color = #00ffff size = 1>[src] says: 2 Palms!</font>"
						if(A==6)
							view() << "<font color = #00ffff size = 1>[src] says: 4 Palms!</font>"
						if(A==14)
							view() << "<font color = #00ffff size = 1>[src] says: 8 Palms!</font>"
						if(A==30)
							view() << "<font color = #00ffff size = 1>[src] says: 16 Palms!</font>"
						if(A==62)
							view() << "<font color = #00ffff size = 1>[src] says: 32 Palms!</font>"
						if(A==126)
							view() << "<font color = #00ffff size = 1>[src] says: 64 Palms!</font>"
						if(A==254)
							view() << "<font color = #00ffff size = 1>[src] says: 128 Palms!</font>"
						A+=1
						i--
				//		if(M.KujakuMyouhouon)
				//			M.KujakuMyouhouon=0;M.controlled = null;M.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;M.client.eye = M;M.underlays -= 'Icons/Jutsu/Kujaku.dmi'
				//			for(var/mob/KujakuMyouhou/KujakuHead/P in world) if(P.Owner==M) del(P)
						if(ChanceToCauseBlood&&!M.NenkinOn)
							if(prob(15))
								M.Vitality-=25;spawn() M.Bloody()
						if(istype(M,/mob/Bugs/)) del(M)
						sleep(1-HowFast)
	//			if(M.JC>5)
				M<<"<font color = #00ffff size = 1>[src] has plugged up your chakra tenketsu points!</font>";M.Frozen=0;step(M,M.dir);sleep(1);step(M,M.dir);sleep(1);step(M,M.dir);sleep(1);step(M,M.dir);M.firing=0;src.AttackDelay=0;M.Death(src);M.UnableToChargeChakra=1;spawn(rand(300,500))
					M.UnableToChargeChakra=0;M<<"<font color = #00ffff size = 1>Your tenketsu points open up and your chakra begins flowing again!</font>"
		src.AttackDelay=0
		src.DoingPalms=0
	HakkeHyakunijuuhachishouz()
		if(src.DoingPalms!=2)
			src<<"Start up 64 palms then use this!";return
		var/Drain=500;src.Stamina-=Drain;src<<"You change your pose quickly.";src.DoingPalms=3



	Relentless_Palm()
		if(src.firing||src.Kaiten)
			return
		if(src.FrozenBind=="Shibari")
			return


mob/hyuuga/verb
	ByaSense()
		set name="Byakugan Sense"
		set category="Doujutsu"
		set desc="Senses everyone on the map within a certain radius!"
		src.ByaChakra()
	Watch(mob/M in view(10,usr))
		set name="Watch"
		set category="Doujutsu"
		set desc="Keep constant watch on a target."
		if(!usr.Byawatching)
			usr<<"You watch [M]!"
			usr.Byawatching=1;usr.client.perspective = EYE_PERSPECTIVE;usr.client.eye=M
			while(usr.Byawatching)
				if(M.z!=usr.z)
					usr<<"They've gone out of reach!";usr.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;usr.client.eye=usr;usr.Byawatching=0
				sleep(50)
		else
			usr.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;usr.client.eye=usr;usr.Byawatching=0
	ByakuganSearch()
		set name="Byakugan Search"
		set category="Doujutsu"
		if(usr.ByakuganTrack)
			usr.ByakuganTrack=0;usr.firing=0;usr.controlled=null;usr.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;usr.client.eye=usr
			for(var/mob/hyuuga/ByakuganTrack/P in world) if(P.Owner == usr) del(P)
		else
			usr.firing=1;var/mob/hyuuga/ByakuganTrack/P=new();P.loc=locate(usr.x-1,usr.y,usr.z);P.Owner=usr;P.Sprinting=1;usr.controlled = P;usr.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE;usr.client.eye = P;usr.ByakuganTrack=1
