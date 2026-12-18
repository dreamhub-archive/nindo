mob/var/tmp
	KusaBy
	Tsutakei=0
obj/Jutsu/Elemental/Mokuton
	icon='Icons/Jutsu/Mokuton.dmi'
	Element="Mokuton"
	RazorLeaf
		icon='Icons/Jutsu/KusakinTechniques.dmi'
		density=1
		layer=MOB_LAYER+1
		Move_Delay=0
		var
			Shield=0
		New()
			..()
			spawn()
				if(src.icon_state=="Season")
					while(src)
						sleep(10)
						for(var/mob/M in oview(1,src))
							var/mob/O=src.Owner
							if(M!=O)
								M.DamageProc(50,"Health",O);viewers()<<sound('Slice.wav',0);M.Bloody()
			spawn(45)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.Owner
				if(M.Kaiten||M.sphere)
					return
				if(src.Shield)
					if(A==O)
						return
				var/damage=round(rand(M.Max_Vitality*0.01,M.Max_Vitality*0.15));M.DamageProc(damage,"Health",O);view(M)<<output("[M] was hit by the leaves!([damage])","Attack")
				spawn() viewers()<<sound('Slice.wav',0);M.Bloody()

				if(src.icon_state=="Season")
					M.Bloody();M.Bloody();M.Bloody()
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				var/obj/O=A
				if(findtext(O.icon_state,"RazorLeaf",1,0)==1)
					src.loc=O.loc
					return
				else
					del(src)
		RazorLeaf1 icon_state="RazorLeaf1"
		RazorLeaf2 icon_state="RazorLeaf2"
		RazorLeaf3 icon_state="RazorLeaf3"
		RazorLeaf4 icon_state="RazorLeaf4"
	KusakinW2
		icon='Icons/Jutsu/KusakinTechniques.dmi'
		icon_state = "WhipHead"
		density=1
		Move_Delay=1
		New()
			..()
			spawn(50)
			del(src)
		Move()
			var/prevloc=src.loc
			..()
			var/prevdir=src.dir
			var/obj/Jutsu/Elemental/Mokuton/WhipTrail/A=new(prevloc)
			A.icon_state="Whip";A.dir=prevdir;A.Owner=src.Owner
			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				var/mob/O=src.Owner
				if(M.Kaiten||M.sphere)
					return
				var/damage=round((O.Capacity+O.Physique)*rand(65,125))
				M.DamageProc(damage/M.Endurance,"Stamina",O);view(M)<<output("[M] was whipped!([damage/M.Endurance])","Attack")
				if(prob(50)) M.HitBack(1,src.dir)
				spawn() M.Bloody()
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			for(var/obj/Jutsu/Elemental/Mokuton/WhipTrail/A in world)
				if(A.Owner==src.Owner)
					del(A)
			..()
	WhipTrail
		icon='Icons/Jutsu/KusakinTechniques.dmi'
		density=1
	KusaHand
		icon='Icons/Jutsu/KusakinTechniques.dmi'
		density=1
		icon_state = ""
		layer = 5
		New()
			..()
			spawn()
				while(src)
					sleep(2)
					if(src.icon_state=="VineGuard")
						for(var/mob/M in src.loc)
							var/mob/O=src.Owner
							if(M==O)
								return
							if(M.sphere|M.intsu|M.ingat|M.Kaiten)
								del(src)
							if(M.FrozenBind=="Kusa")
								M<<"The grip tightens on you!";M.DamageProc(O.Capacity*1.5,"Stamina",O)
							if(M.FrozenBind=="")
								M<<"You've been binded by the Leaves!";M.FrozenBind="Kusa";M.KusaBy="[O]"
					sleep(10)
			spawn(121)
				del(src)
		Del()
			for(var/mob/M in world)
				var/mob/O=src.Owner
				if(M.KusaBy=="[O]")
					M<<"You've been freed!";M.FrozenBind="";M.KusaBy="";M.Death(O)
		//	sleep(2)
			..()
	VineForest
		icon='Icons/Jutsu/KusakinTechniques.dmi'
		icon_state = "VineForest"
		density=0
		layer = 5
		New()
			..()
			spawn()
				while(src)
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
						if(M==O)
							return
						if(prob(75))
							M.DamageProc(M.Max_Vitality*0.03,"Health",O)
							M.DamageProc(M.Max_Stamina*0.03,"Stamina",O)
							spawn() M.Bloody();M.Bloody()
						M.Stun+=10
					for(var/obj/Jutsu/Elemental/Katon/Z in src.loc)
						var/obj/Jutsu/Elemental/Katon/Goukakyuu/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Capacity=AA.Capacity;AA.Owner=src.Owner
						del(src)
					sleep(50)
			spawn(600)
				del(src)


	WoodBarrier
		icon_state="cmid"
		density=1
		layer=MOB_LAYER+1
		New()
			.=..()
			spawn()
				flick("mid",src);sleep(1)
			spawn(500)
				flick("emid",src);del(src)
	JukaiKoutan
		name="Woodland"
		density = 1
		layer = MOB_LAYER+1
		glide_size=32
		New()
			.=..()
			spawn()
				if(prob(50))
					src.icon_state="EntangleBottom2";var/obj/Jutsu/Elemental/Mokuton/A=new();A.layer=src.layer;A.icon=src.icon;A.icon_state="EntangleTop2";A.pixel_y+=32;A.animate_movement=SYNC_STEPS;src.overlays+=A
				else
					src.icon_state="EntangleBottom";var/obj/Jutsu/Elemental/Mokuton/A=new();A.layer=src.layer;A.icon=src.icon;A.icon_state="EntangleTop";A.pixel_y+=32;A.animate_movement=SYNC_STEPS;src.overlays+=A
				spawn(600)
					del(src)
	JukaiKoutan2
		name="Woodland"
		icon_state="Entangle"
		density=1
		opacity=1
		New()
			..()
			spawn(600)
				for(var/obj/Jutsu/Elemental/Mokuton/JukaiKoutan/A in world)
					if(A.Owner==src.Owner)
						del(A)
				del(src)
	WoodSpikes1
		icon_state="1stay"
		density=1
		layer=MOB_LAYER+1
		New()
			.=..()
			spawn()
				flick("1",src)
				for(var/mob/M in src.loc)
					if(M.Kaiten||M.sphere)
						return
					var/mob/O=src.Owner;var/damage=M.Max_Vitality*0.15;M.DamageProc(damage,"Health",O);viewers()<<sound('Slice.wav',0,0,1)
					spawn()
						M.Bloody();M.Bloody();M.Bloody()
			spawn(300)
				flick("1del",src);del(src)
	WoodSpikes2
		icon_state="3"
		density=1
		layer=MOB_LAYER+1
		New()
			spawn(4)
				del(src)
mob/Kusakin/WoodCage
	name=""
	density=0
	New()
		spawn()
			while(src)
				src.Frozen=0;src.FrozenBind="";src.invisibility=99;src.Sprinting=1;src.Stun=0
				sleep(50)
	Del()
		var/mob/O=src.Owner
		for(var/turf/T in oview(3,src))
			if(!(T in oview(2)))
				var/obj/Jutsu/Elemental/Mokuton/JukaiKoutan2/A=new/obj/Jutsu/Elemental/Mokuton/JukaiKoutan2(locate(T.x,T.y,T.z))
				A.Vitality=(500+O.Solid_Wood)*2;A.Owner=O
			else
				if(prob(20))
					var/obj/Jutsu/Elemental/Mokuton/JukaiKoutan2/A=new/obj/Jutsu/Elemental/Mokuton/JukaiKoutan(locate(T.x,T.y,T.z))
					A.Vitality=(500+O.Solid_Wood);A.Owner=O
		..()
mob/var/tmp
	Tracking_Seed=0
	Tracking_Seed_Owner=""
	Wood_Cages=0
mob/proc
	Flower_Growth()
		src.ChakraDrain(10000)
		src.Handseals(5)
		if(src.HandsSlipped) return
		for(var/obj/Landscape/Ferns/A in oview(3,src))
			if(prob(50))
				A.Growth_Cycle()
		usr<<"You place your Chakra into the ferns around you adding life. Hopefully they'll grow."


	Flower_Chakra_Steal()
		src.Handseals(5)
		if(src.HandsSlipped) return
		src<<"You gather your handseals to attempt to steal the chakra from lifeforms around you."
		for(var/obj/Landscape/Ferns/A in oview(3,src))
			if(A.AGrowth!="Seed")
				A.AGrowth="Seed"
				usr.Chakra+=rand(10,50)
				if(!A.ANoSenseOfGrowth)
					A.icon_state="FernsGone"
				else
					A.icon_state=""
	kamisoriha()
		src.ChakraDrain(10000)
		src.Handseals(5)
		if(src.HandsSlipped) return
		var/Execution=1+src.Razor_Leaf_Supply
		while(Execution>0)
			var/obj/Jutsu/Elemental/Mokuton/RazorLeaf/A=new();A.Owner=src;A.dir=src.dir;A.loc=src.loc
			A.icon_state=pick("RazorLeaf1","RazorLeaf2","RazorLeaf3","RazorLeaf4")
			if(Execution==2||Execution==5)
				A.dir=turn(A.dir,-45)
			if(Execution==3||Execution==6)
				A.dir=turn(A.dir,45)
			walk(A,A.dir)
			Execution--
			sleep(1)
	Seasonal_Edged_Leaf()
		src.ChakraDrain(10000)
		src.Handseals(5)
		if(src.HandsSlipped) return
		var/obj/Jutsu/Elemental/Mokuton/RazorLeaf/A=new();A.Owner=src;A.dir=src.dir;A.loc=src.loc
		A.icon_state="Season";walk(A,A.dir)
	Razor_Leaves_Rotate()
		src.ChakraDrain(10000)
		src.Handseals(5)
		if(src.HandsSlipped) return
		var/JustFour=4
		while(JustFour>0)
			var/obj/Jutsu/Elemental/Mokuton/RazorLeaf/A=new();A.Owner=src;A.dir=src.dir;A.Shield=1
			A.icon_state=pick("RazorLeaf1","RazorLeaf2","RazorLeaf3","RazorLeaf4")
			if(JustFour==1)
				A.loc=locate(src.x+1,src.y,src.z)
			if(JustFour==2)
				A.loc=locate(src.x-1,src.y,src.z)
			if(JustFour==3)
				A.loc=locate(src.x,src.y+1,src.z)
			if(JustFour==4)
				A.loc=locate(src.x,src.y-1,src.z)
			spawn() walk_towards(A,src)
			JustFour--
			sleep(1)
	Leaf_Body_Flicker()
		if(src.hyoushou||src.caught||src.knockedout||src.Stun>=1||src.Frozen||src.Status=="Asleep"||src.FrozenBind!=""||src.Kumosenkyuu||src.Shibari||src.CastingGenjutsu||src.client.eye!=src)
			return
		if(src.shunshin||!src.cantele||src.useshushin)
			return
		else
			var/ChakraCost=100;src.ChakraDrain(ChakraCost)
			if(prob(5))
				src.PPasives_Add("Basic/Shushin_Passives/Speeding")
			if(prob(5))
				src.PPasives_Add("Basic/Shushin_Passives/Quick_Movement")
			src.shunshin=2;src<<"Double click the area you wish to move quickly to!"
			spawn(50);if(src.shunshin&&!src.Speeding)
				src.shunshin=0



	KusaBushi()
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		src.ChakraDrain(25000);src.Handseals(25)
		if(src.HandsSlipped) return
		src<<"The vines begin to wrap themselves around [M]!";var/obj/Jutsu/Elemental/Mokuton/KusaHand/A=new();A.icon_state="VineStarting";A.loc=M.loc;A.Owner=src;sleep(6);A.icon_state="VineGuard"
	Grass_Knot()
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		src.ChakraDrain(25000);src.Handseals(10)
		if(src.HandsSlipped) return
		src<<"The vines surround [M]'s feet"
		M.Frozen=1
		spawn(30)
			M.Frozen=0;src<<"The vines wither."
	Kusahayashi()
		src.ChakraDrain(15000);src.Handseals(30)
		if(src.HandsSlipped) return
		for(var/turf/T in oview(10))
			if(!T.density)
				var/obj/Jutsu/Elemental/Mokuton/VineForest/A=new();A.Owner=src;A.JutsuLevel=1;A.loc=T

	MokuShouheki()
		src.ChakraDrain(10000)
		var/obj/Jutsu/Elemental/Mokuton/WoodBarrier/A=new/obj/Jutsu/Elemental/Mokuton/WoodBarrier(usr.loc)
		A.Vitality=(500+src.Solid_Wood)*3;A.Owner=usr
		sleep(1)
		step(A,src.dir)
		spawn(5) src.icon_state=""

	Wood_Barrier()
		src.ChakraDrain(45000)
		src.Handseals(10)
		if(src.HandsSlipped) return
		var/amount = 0
		for(var/turf/T in oview(6,src))
			if(T.y>=src.y)
				if(amount<=7 && T.y>=round(src.y+6)||amount>=7 && T.y==src.y)
					var/obj/Jutsu/Elemental/Mokuton/A=new/obj/Jutsu/Elemental/Mokuton/WoodBarrier(locate(T.x,T.y,T.z));A.JutsuLevel=src.Capacity
					A.Vitality=(1000+src.Solid_Wood);A.Owner=src;A.dir = SOUTH;amount++
					if(amount==7) src.loc=locate(T.x,T.y,T.z)
				else
					var/obj/Jutsu/Elemental/Mokuton/WoodBarrier/A=new/obj/Jutsu/Elemental/Mokuton/WoodBarrier(locate(T.x,T.y,T.z));A.JutsuLevel=0
					A.Vitality=(1000+src.Solid_Wood);A.Owner=src;A.dir = SOUTH

	Wood_Cage()
		src.ChakraDrain(45000)
		src.Handseals(10)
		if(src.HandsSlipped) return
		src.Wood_Cages=1
		src<<"Control where you want to place the Wooden Cage and then press A to release it. You can't hold this up forever."
		var/mob/Kusakin/WoodCage/A=new();A.Owner=src;A.loc=src.loc
		usr.controlled = A;usr.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE;usr.client.eye = A
		spawn(50)
			src.Wood_Cages=0
		while(src.Wood_Cages)
			src.icon_state="beastman";src.firing=1
			sleep(5)
		src.icon_state="";src.firing=0;src.controlled=null;src.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;src.client.eye=src
		for(var/mob/Kusakin/WoodCage/P in world) if(P.Owner == src) del(P)

	WoodSpikes()
		src.ChakraDrain(45000)
		src.Handseals(10)
		if(src.HandsSlipped) return
		src.icon_state="beastman";src.Frozen=1;src.firing=1
		spawn(9)
			src.icon_state="";src.Frozen=0;src.firing=0
		var/a=10
		var/prevloc=get_step(src,src.dir)
		while(a>0)
			var/b=rand(3,5)
			while(b>0)
				var/obj/Jutsu/Elemental/Mokuton/WoodSpikes1/O=new /obj/Jutsu/Elemental/Mokuton/WoodSpikes1/;var/obj/Jutsu/Elemental/Mokuton/WoodSpikes2/O2=new /obj/Jutsu/Elemental/Mokuton/WoodSpikes1/
				O.layer=5;O2.layer=5;O2.icon_state="3";O.loc=prevloc;O2.loc=prevloc;var/c=round(32/b);O.pixel_x=c
				if(src.dir==WEST)
					O.pixel_x=(c*-1)
				O2.pixel_x=O.pixel_x;var/d=((11-a)*(6-b))+(10-(2*a));O.pixel_y=rand(-1*d,d);O2.pixel_y=O.pixel_y;b--
					//sleep(0.001)
			prevloc=get_step(prevloc,src.dir);a--
	JukaiKoutan(Uses)
		src.ChakraDrain(45000)
		src.Handseals(10)
		if(src.HandsSlipped) return
		var/X=10
		if(Uses>100)
			X=12
		for(var/turf/T in oview(X,src))
			if(!(T in oview(7)))
				var/obj/Jutsu/Elemental/Mokuton/JukaiKoutan2/A=new/obj/Jutsu/Elemental/Mokuton/JukaiKoutan2(locate(T.x,T.y,T.z))
				A.Vitality=(500+src.Solid_Wood)*2;A.Owner=src
			else
				if(prob(20))
					var/obj/Jutsu/Elemental/Mokuton/JukaiKoutan2/A=new/obj/Jutsu/Elemental/Mokuton/JukaiKoutan(locate(T.x,T.y,T.z))
					A.Vitality=(500+src.Solid_Wood);A.Owner=src

	Wood_Clone()
		src.ChakraDrain(50000)
		src.Handseals(10)
		if(src.HandsSlipped) return
