mob/var
	Bees



obj/Jutsu/Bees
	icon='Icons/Jutsu/Kamizuri.dmi'
	Honeyshot
		icon_state="Shot"
		density=1
		layer = 4
		New()
			..()
			spawn(8)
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
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			var/obj/Jutsu/Bees/beeweb/K=new();K.loc=src.loc;K.Owner=src.Owner
			..()
	beeweb
		icon_state="5"
		layer=TURF_LAYER+1
		density=0
		New()
			..()
			overlays+=/obj/Jutsu/Bees/beeweb/A;overlays+=/obj/Jutsu/Bees/beeweb/B;overlays+=/obj/Jutsu/Bees/beeweb/C;overlays+=/obj/Jutsu/Bees/beeweb/D
			overlays+=/obj/Jutsu/Bees/beeweb/E;overlays+=/obj/Jutsu/Bees/beeweb/F;overlays+=/obj/Jutsu/Bees/beeweb/G;overlays+=/obj/Jutsu/Bees/beeweb/H
			spawn()
				while(src)
					sleep(1)
					for(var/mob/M in oview(1,src))
						var/mob/O=src.Owner
						if(M==O)
							return
						if(M.FrozenBind=="")
							M.FrozenBind="Honey"
							M.FrozenBindedBy="[O]"
						if(M.FrozenBind=="Honey")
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
					M.FrozenBind="Honey"
					M.FrozenBindedBy="[O]"
					M.loc=src.loc
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					src.density=0
					walk(src,0)
					src.loc=T.loc
			if(istype(A,/obj/))
				var/obj/M=A
				src.loc=M.loc;walk(src,0)
				src.density=0
		Del()
			var/mob/O=src.Owner
			for(var/mob/M in world)
				if(M&&M.FrozenBindedBy=="[O]"&&M!=O)
					M.FrozenBindedBy=null
					if(M.FrozenBind=="Honey")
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

mob/var/tmp/list/BeesInWorld=list()
mob
	Bees
		Bee
			name="Bees"
			icon='Icons/Jutsu/Kamizuri.dmi'
			icon_state=""
			density=1
			Max_Vitality=25
			Vitality=25
			Stamina=0
			Konchuu=2
			NPC=1
			New()
				.=..()
				spawn()
					while(src)
						view(src)<<sound('SFX/Bugs.wav',0,0,rand(1,3))
						sleep(1)
						if(src.Stamina<0||src.Vitality<0)
							src.Death(src)
						for(var/mob/M in oview(0,src))
							if(M==Owner||M.name==src.name)
								..()
							else
								var/mob/P=M
								if(!P.knockedout)
									if(!src.firing)
										if(M.name!=src.name)
											src.firing=1;var/Damage=src.Physique
											if(P.Kaiten)
												del(src)
											P.Stamina-=Damage
											spawn() P.Death(src.Owner)
											if(!src.Wasp)
												src.Vitality=0;src.Stamina=0;src.Death(src)
									else
										walk(src,0)
									sleep(50);src.firing=0
			Bump(A)
				if(ismob(A))
					var/mob/M = A
					if(M.Kaiten||M.sphere)
						return
					else
						src.loc=M.loc

mob/proc/Bee_Explosion()
	var/rr=8
	while(rr>0)
		var/obj/Jutsu/Bees/Honeyshot/A=new();A.dir=rr;A.loc=src.loc
		A.Owner=src.Owner;walk(A,A.dir)
		rr--
	del(src)
mob/proc/DelBees()
	for(var/mob/Bees/Bee/A in src.BugsInWorld)
		if(A.Owner)
			A.loc=src.loc;sleep(1);src.Bees+=3*5;del(A)

mob/proc
////////
	SummonBees(Defense=0)
		if(src.Bees<10)
			if(Defense==0)
				src<<"You don't have enough Bees."
			return
		else
			var/Count=0
			for(var/mob/Bees/Bee/D in src.BugsInWorld)
				Count++
			if(Count>=1+src.Bee_Summon_Limit)
				if(Defense<=0)
					src<<"You can't have any more Out!"
				return
			if(src.Bee_Summon_Speed)
				var/A=1+src.Bee_Summon_Limit
				while(A>0)
					var/mob/Bees/Bee/S=new();src.Bees-=1
					if(S)
						src.BugsInWorld.Add(S)
						S.Vitality=10+(src.Bee_Health*20);S.Max_Stamina=10+(src.Bee_Health*20);S.Max_Vitality=S.Vitality
						S.Owner=src;S.Wasp=src.Wasp
						S.Physique=rand(1,5)+(src.Stinger*rand(5,10))
						S.loc=locate(src.x, src.y, src.z)
						S.pixel_x+=rand(-15,15);S.pixel_y+=rand(-15,15)
					A--
					sleep(2)
			else
				var/mob/Bees/Bee/S=new();src.Bees-=10
				src.icon_state="hands out";spawn(10)
					src.icon_state=""
				if(S)
					src.BugsInWorld.Add(S)
					S.Vitality=10+(src.Bee_Health*20);S.Max_Stamina=10+(src.Bee_Health*20);S.Max_Vitality=S.Vitality
					S.Owner=src;S.Honey_Solvent=src.Honey_Solvent;S.Wasp=src.Wasp
					S.Physique=rand(1,5)+(src.Stinger*rand(5,10))
					S.loc=locate(src.x, src.y, src.z)
					S.pixel_x+=rand(-15,15);S.pixel_y+=rand(-15,15)
	unsummonBees()
		src.DelBees()