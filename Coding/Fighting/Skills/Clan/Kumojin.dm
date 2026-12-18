mob/var/tmp
	NenkinOn=0
	SpiderNPC=0
	Kumosenkyuu=0

	StruggleOutOfWeb=180

mob/proc/WebCatcher()
	if(src.FrozenBind=="Spider Web")
		src<<"Press space rapidly to break out!"
		while(src&&src.FrozenBind=="Spider Web"&&src.Struggle<src.StruggleOutOfWeb)
			src.FrozenBind="Spider Web"
			sleep(10)
	if(src.FrozenBind=="Spider Web Cacoon")
		src<<"Press space rapidly to break out!"
		while(src&&src.FrozenBind=="Spider Web Cacoon"&&src.Struggle<src.StruggleOutOfWeb)
			src.FrozenBind="Spider Web Cacoon"
			sleep(10)
	src<<"You broke out of the Spider Web!";src.FrozenBindedBy="";src.StruggleOutOfWeb=0;src.Struggle=0;src.FrozenBind=""

obj/Jutsu/Spider
	icon='Icons/Jutsu/SpiderTechniques.dmi'
	webshot
		icon_state="Shot"
		density=1
		layer = 4
		var
			Cacoon=0
			CaughtSomeone=0
		New()
			..()
			spawn(10)
				if(src.Cacoon&&src.CaughtSomeone)
					spawn(100)
						del(src)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M==src.Owner)
					return
				else
					var/mob/O=src.Owner
					if(src.Cacoon)
						src.CaughtSomeone=1
						src.icon_state="Wrap"
						if(M.FrozenBind==""||M.FrozenBind=="Spider Web")
							M.FrozenBind="Spider Web Cacoon"
							M.FrozenBindedBy="[O]"
							spawn() M.WebCatcher()
						if(M.FrozenBind=="Spider Web Cacoon")
							M.loc=src.loc
						walk(src,0)
						src.layer=5
					else
						del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			if(src.Cacoon&&!src.CaughtSomeone||!src.Cacoon)
				var/obj/Jutsu/Spider/web/K=new();K.loc=src.loc;K.Owner=src.Owner
				..()
			else
				var/mob/O=src.Owner
				for(var/mob/M in world)
					if(M&&M.FrozenBindedBy=="[O]"&&M!=O)
						M.FrozenBindedBy=null
						if(M.FrozenBind=="Spider Web Cacoon")
							M.FrozenBind=""
				for(var/obj/Jutsu/Weapons/A in oview(1,src))
					walk(A,A.dir)
				..()
	web
		icon_state="5"
		layer=TURF_LAYER+1
		density=0
		New()
			..()
			overlays+=/obj/Jutsu/Spider/web/A;overlays+=/obj/Jutsu/Spider/web/B;overlays+=/obj/Jutsu/Spider/web/C;overlays+=/obj/Jutsu/Spider/web/D
			overlays+=/obj/Jutsu/Spider/web/E;overlays+=/obj/Jutsu/Spider/web/F;overlays+=/obj/Jutsu/Spider/web/G;overlays+=/obj/Jutsu/Spider/web/H
			spawn()
				while(src)
					sleep(1)
					for(var/mob/M in oview(1,src))
						var/mob/O=src.Owner
						if(M==O)
							return
						if(M.FrozenBind=="")
							M.FrozenBind="Spider Web"
							M.FrozenBindedBy="[O]"
							spawn() M.WebCatcher()
						if(M.FrozenBind=="Spider Web")
							M.loc=src.loc
					for(var/obj/Jutsu/Weapons/A in oview(1,src))
						walk(A,0)
			spawn(300)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.FrozenBind=="")
					M.FrozenBind="Spider Web"
					M.FrozenBindedBy="[O]"
					src.loc=M.loc
					while(M.FrozenBind=="Spider Web"&&M.FrozenBindedBy=="[O]")
						M.loc=src.loc
						sleep(1)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					src.density=0
					walk(src,0)
					//src.loc=T.loc
			if(istype(A,/obj/))
//				var/obj/M=A
				//src.loc=M.loc
				walk(src,0)
				src.density=0
		Del()
			var/mob/O=src.Owner
			for(var/mob/M in world)
				if(M&&M.FrozenBindedBy=="[O]"&&M!=O)
					M.FrozenBindedBy=null
					if(M.FrozenBind=="Spider Web")
						M.FrozenBind=""
			for(var/obj/Jutsu/Weapons/A in oview(1,src))
				walk(A,A.dir)
			..()
		A
			icon_state="1"
			pixel_x = -32
			pixel_y = 32
		B
			icon_state="5"
			pixel_y = 32
		C
			icon_state="3"
			pixel_x = 32
			pixel_y = 32
		D
			icon_state="5"
			pixel_x = -32
		E
			icon_state="5"
			pixel_x = 32
		F
			icon_state="7"
			pixel_x = -32
			pixel_y = -32
		G
			icon_state="5"
			pixel_y = -32
		H
			icon_state="8"
			pixel_x = 32
			pixel_y = -32
	Kumosouiki
		icon_state="Souki"
		density=0
		layer=TURF_LAYER+1
		New()
			spawn()
				while(src)
					sleep(1)
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
						if(M==O)
							return
						else
							O<<"[M] has touched your spider web at [src.x],[src.y],[src.z]."
					sleep(10)
			spawn(6000)
				del(src)
	arrow
		icon_state="arrow"
		density = 1
		layer = MOB_LAYER+999999999
		New()
			..()
			spawn(25)
				del(src)
		Bump(A)
			..()
			var/mob/O = src.Owner
			if(ismob(A))
				var/mob/M = A
				if(M.Deflection)
					view(M)<<sound('SFX/SwordClash.wav',0);src.dir=turn(src.dir,45);walk(src,src.dir);M.Deflection=0
				if(M.sphere)
					src.loc=M.loc;del(src)
				if(M.Kaiten)
					src.dir = turn(src.dir,45)
				if(M.sphere)
					return
		//		var/percentile=O.GoldenSpike*0.02
				var/damage=(M.Max_Vitality*0.25)+(M.Max_Vitality/**percentile*/)
			//	if(prob(src.Percision*3))
				M.DamageProc(damage*2,"Health",O)
				view(M)<<"[M] was hit by [O]'s the arrow for [damage] damage!!"
				view(M)<<sound('SFX/Slice.wav',0)
				spawn() M.Bloody();M.Bloody();M.Bloody()
			//	else
			//		M.DamageProc(damage,"Health",O)
			//		view(M)<<"[M] was hit by [O]'s the arrow for [damage] damage!!"
			//		view(M)<<sound('SFX/Slice.wav',0)
			//		spawn() M.Bloody();M.Bloody();M.Bloody()
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
	bow
		icon='Icons/Jutsu/SpiderTechniques.dmi'
		icon_state="Warbow"
		density = 0
		layer = MOB_LAYER+999999999
	bowU
		icon='Icons/Jutsu/bow underlay.dmi'
		icon_state="Warbow"
		density = 0
		layer = OBJ_LAYER
		/*
mob/NPC
	KumojinSpider
		name="Kumo Spider(NPC)"
		icon='Icons/NPCs/Spider.dmi'
		icon_state=""
		health=1000
		stamina=1000
		chakra=1000
		SpiderNPC=1
		CNNPC=0
		var/tmp/Swift=0
		Move()
			if(src.Frozen||src.FrozenBind!="")
				if(src.FrozenBind=="Spider Web")
					src.FrozenBind=""
					src.FrozenBindedBy=""
					return 1
				else
					return 0
			..()
		Bump(mob/M)
			..()
			if(istype(M,/mob/))
				if(M==Owner||M.name==src.name)
					return
				else
					if(M.knockedout||src.AttackDelay)
						return
					src.AttackDelay=1;flick("Attack",src);src.Attacking(M,1)
					sleep(11-src.Swift);src.AttackDelay=0;return*/
mob/proc
/*	SpiderSummon()
		if(src.Status=="Asleep"||src.intank||src.Guarding||src.DoingHandseals||src.doingG||src.Kaiten||src.resting||src.meditating||src.sphere||src.ingat||src.firing||src.FrozenBind!=""&&src.FrozenBind!="Spider Web"||src.doingG||src.Chidorion||src.Rasenganon)
			return
		src.icon_state="handseal"
		src.ChakraDrain(30000/src.SpiderMastery)
		spawn(10)
			var/obj/SmokeCloud/S=new();S.loc=src.loc
			var/mob/NPC/KumojinSpider/A=new();A.loc=src.loc;A.Owner=src;A.tai=src.SpiderMastery;src.icon_state=""
*/
	Kumosouiki()
		if(src.firing||src.Kaiten)
			return
		else
			var/ChakraLoss=10
			src.Chakra-=ChakraLoss
			src<<"You place down a Spider Web, anyone touching it will automatically alert you."
	KumoshibariZ()
		if(src.firing||src.Kaiten)
			return
		else
			src.ChakraDrain(5000);var/obj/Jutsu/Spider/webshot/K=new()
			src.icon_state="Katon"
			spawn(20)
				src.icon_state=""
			K.name="[src]";K.loc=locate(src.x,src.y,src.z);K.dir=src.dir;K.Owner=src
			K.JutsuLevel=1;walk(K,src.dir)
	KumosoukaZ()
		if(src.firing||src.Kaiten)
			return
		else
			src.ChakraDrain(10000);var/i=5
			while(i>0)
				src.icon_state="Katon"
				var/obj/Jutsu/Spider/webshot/F=new();F.JutsuLevel=1;F.name="[src]";F.loc=locate(src.x,src.y,src.z);F.dir=src.dir;F.Owner=src
				if(i==4) F.dir = turn(F.dir,45);step(F,F.dir);F.dir=src.dir
				if(i==3) F.dir = turn(F.dir,-45);step(F,F.dir);F.dir = src.dir
				if(i==2) F.dir = turn(F.dir,45)
				if(i==1) F.dir = turn(F.dir,-45)
				walk(F,F.dir);i --
			src.icon_state=""
			return
	Spider_Web_Unrolling()
		if(src.firing||src.Kaiten)
			return
		else
			src.ChakraDrain(7500);var/obj/Jutsu/Spider/web/K=new();K.density=1
			src.icon_state="Katon"
			spawn(20)
				src.icon_state=""
			K.name="[src]";K.loc=locate(src.x,src.y,src.z);K.dir=src.dir;K.Owner=src
			K.JutsuLevel=1;walk(K,src.dir)
	Sticky_Wall()
		if(src.firing||src.Kaiten)
			return
		else
			src.ChakraDrain(10000)
			src.icon_state="Katon"
			spawn(20)
				src.icon_state=""
			for(var/turf/T in range(1,src))
				if(src.dir==NORTH||src.dir==SOUTH)
					if(T.y==src.y)
						var/obj/Jutsu/Spider/web/K=new();K.name="[src]";K.loc=T;K.dir=src.dir;K.Owner=src;K.JutsuLevel=1;step(K,src.dir)

				if(src.dir==WEST||src.dir==EAST)
					if(T.x==src.x)
						var/obj/Jutsu/Spider/web/K=new();K.name="[src]";K.loc=T;K.dir=src.dir;K.Owner=src;K.JutsuLevel=1;step(K,src.dir)
	Spider_Cacoon()
		if(src.firing||src.Kaiten)
			return
		else
			src.ChakraDrain(5000);var/obj/Jutsu/Spider/webshot/K=new();K.Cacoon=1
			K.name="[src]";K.loc=src.loc;K.dir=src.dir;K.Owner=src
			K.JutsuLevel=1;walk(K,src.dir)
			src.icon_state="Katon"
			spawn(20)
				src.icon_state=""


	NenkinNoYoroi()
		if(src.firing||src.Kaiten)
			return
		else
			src.NenkinOn=1;var/I='Icons/Player/Base2.dmi';I += rgb(138,104,0);src.Oicon=src.icon;src.icon=I;src.ChakraDrain(15000)
			spawn(100+src.Sticky_Armor)
				src.NenkinOn=0;src<<"The armor wears off!";src.icon=usr.Oicon
	NenkinShoot(WhatWeaponItIs="")
		if(src.firing||src.Kaiten)
			return
		else
			src.ChakraDrain(15000)
			src.icon_state="Katon"
			spawn(20)
				src.icon_state=""
			var/obj/Jutsu/Weapons/A=new();A.icon_state="[WhatWeaponItIs]"
			var/DuhSpeed=5
			if(WhatWeaponItIs=="KDagger")
				A.Type="Pierce"
				A.Damage1=5;A.Damage2=10
				DuhSpeed=1
				A.Critical_Ratio=25
			else
				A.Type="Strike"
				A.Damage1=525;A.Damage2=1050
				DuhSpeed=1
				A.Critical_Ratio=1

			A.Throwing_Speed=DuhSpeed-(src.Spit_Speed/10);A.Golden=1
			A.loc=src.loc;A.dir=src.dir;A.Owner=src;walk(A,src.dir)
	Kumosenkyuu()
		if(src.Kumosenkyuu)
			src<<"You take back in the bow.";src.Kumosenkyuu=0;src.Frozen=0;src.Normal()
			for(var/obj/Jutsu/Spider/bow/B in world)
				if(usr==B.Owner)
					del(B)
			for(var/obj/Jutsu/Spider/bowU/B2 in world)
				if(usr==B2.Owner)
					del(B2)
			return
		if(src.firing||src.Kaiten||src.Frozen)
			return
		else
			src.ChakraDrain(20000);src<<"You harden your webbing into a bow!";view(8)<<"<b>[src] hardens his webbing into a bow!";src.Kumosenkyuu=1;src.Face()
			var/obj/Jutsu/Spider/bow/B=new();B.loc = locate(src.x,src.y,src.z);B.dir = src.dir;B.Owner=usr;B.JutsuLevel=1
			var/obj/Jutsu/Spider/bowU/B2=new();B2.loc=locate(src.x,src.y,src.z);B2.dir = src.dir;B2.Owner=usr;B2.JutsuLevel=1
			usr<<"Attack to shoot arrows, while it's on you step, but you can change directions."
