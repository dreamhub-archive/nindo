mob/var/tmp
	tempmix
	tempmix2
	tempmix3

mob/proc/ChakraSight(OnOff)
	if(OnOff==1)
		for(var/mob/M in world)
			if(M.client&&M!=src&&M.z==src.z)
				spawn()
					var/image/I
					if(M.ChakraColorR==100&&M.ChakraColorG==100&&M.ChakraColorB==255)
						if(M.Clan=="Kyomou")
							M.tempmix='Icons/Jutsu/ChakraAuraRed.dmi';M.tempmix+=rgb(M.Physique,M.Control,M.Capacity)
							var/icon/Q=icon(M.tempmix)
							I=image(Q,M,"",FLY_LAYER+999999999999999991)
						else if(M.Clan!="Basic"&&M.Clan!="Fuuma"&&M.Clan!="Yotsuki"&&M.Clan!="Satou"&&M.Clan!="Uchiha")
							M.tempmix='Icons/Jutsu/ChakraAuraBlue.dmi';M.tempmix+=rgb(M.Physique,M.Control,M.Capacity)
							var/icon/Q=icon(M.tempmix)
							I=image(Q,M,"",FLY_LAYER+999999999999999991)
						else
							M.tempmix='Icons/Jutsu/ChakraAura.dmi'
							if(M.Clan=="Uchiha")
								M.tempmix+=rgb(M.Physique*1.5,M.Control,M.Capacity*1.5)
							else
								M.tempmix+=rgb(M.Physique*6,M.Control*6,M.Capacity*6)
							var/icon/Q=icon(M.tempmix)
							I=image(Q,M,"",FLY_LAYER+999999999999999991)

					else if(M.ChakraColorR==255&&M.ChakraColorG==26&&M.ChakraColorB==198)
						I=image('Icons/Jutsu/ChakraAuraPink.dmi',M,"",FLY_LAYER+999999999999999991)
					else
						if(M.Clan=="Kyomou")
							M.tempmix='Icons/Jutsu/ChakraAuraRed.dmi'
						else
							M.tempmix='Icons/Jutsu/ChakraAura.dmi'
						M.tempmix+=rgb(M.ChakraColorR,M.ChakraColorG,M.ChakraColorB)
						var/icon/Q=icon(M.tempmix)
						I=image(Q,M,"",FLY_LAYER+999999999999999991)
					src << I
					while(I)
						if(M)
							var/Percentage=(M.Chakra+1)/M.Max_Chakra
							Percentage=Percentage*100
							if(Percentage>50)
								I.icon_state=""
							if(Percentage<=50&&Percentage>25)
								I.icon_state="medium"
							if(Percentage<=25&&Percentage>5)
								I.icon_state="low"
							if(Percentage<=5)
								I.icon_state="none"
						sleep(20)
	if(OnOff==0)
		for(var/image/x in src.client.images)
			spawn(1)
				if(x.layer==FLY_LAYER+999999999999999991||x.icon=='Icons/Jutsu/ChakraAuraBlue.dmi'||x.icon=='ChakraAuraRed.dmi'||x.icon=='ChakraAuraPink.dmi')
					del(x)

obj
	effect
		icon=null
		layer= MOB_LAYER+2
		density=0
		var/Owner
	undereffect
		icon=null
		layer= MOB_LAYER-1
		density=0
		var/Owner
		New()
			..()
			spawn(600)
				del(src)
obj/Effects
	icon='Icons/Hud/Interact.dmi'
	AMash
		icon_state="A"
		layer=MOB_LAYER+3
		screen_loc="10,11"
	SMash
		icon_state="S"
		layer=MOB_LAYER+3
		screen_loc="10,11"
	ASMash
		icon_state="AS"
		layer=MOB_LAYER+3
		screen_loc="10,11"
	DMash
		icon_state="D"
		layer=MOB_LAYER+3
		screen_loc="10,11"
	CMash
		icon_state="C"
		layer=MOB_LAYER+3
		screen_loc="10,11"
	XMash
		icon_state="X"
		layer=MOB_LAYER+3
		screen_loc="10,11"
	ZMash
		icon_state="Z"
		layer=MOB_LAYER+3
		screen_loc="10,11"



//Just creates a Crator.
mob/proc/CreateCrator()
	var/obj/Crator/H = new();H.loc=locate(src.x,src.y,src.z)
obj/proc/CreateCrator()
	var/obj/Crator/H = new();H.loc=locate(src.x,src.y,src.z)
obj/Crator
	icon = 'Icons/Crater.dmi'
	icon_state="1"
	layer = TURF_LAYER+1
	New()
		src.overlays+=/obj/Crator/Part1;src.overlays+=/obj/Crator/Part2
		..()
		spawn(1200) del(src)
	Part1
		icon_state="2"
		pixel_x=-32
	Part2
		icon_state="3"
		pixel_x=32




proc/AttackEfx(dx,dy,dz)
	spawn()
		var/obj/o=new/obj/effect(locate(dx,dy,dz))
		o.icon='AttackEfx.dmi'
		var/r=rand(1,3)
		flick("[r]",o)
		spawn(9)
			del(o)
proc/AttackEfx2(dx,dy,dz)
	spawn()
		var/obj/o=new/obj/effect(locate(dx,dy,dz))
		o.icon='AttackEfx.dmi'
		flick("bang",o)
		spawn(9)
			del(o)
proc/AttackEfx3(dx,dy,dz,D)
	spawn()
		var/obj/o=new/obj/effect(locate(dx,dy,dz))
		o.icon='AttackEfx.dmi'
		o.dir=D
		o.pixel_x=rand(-6,6)
		o.pixel_y=rand(-6,6)
		var/r=rand(7,10)
		flick("[r]",o)
		spawn(4)
			del(o)
proc/AttackEfx4(dx,dy,dz,D)
	spawn()
		var/obj/o=new/obj/effect(locate(dx,dy,dz))
		o.icon='AttackEfx.dmi'
		o.dir=D
		o.pixel_x=rand(-6,6)
		o.pixel_y=rand(-6,6)
		var/r=rand(11,13)
		flick("[r]",o)
		spawn(4)
			del(o)
proc/JyuukenEfx(dx,dy,dz)
	spawn()
		var/obj/o=new/obj/effect(locate(dx,dy,dz))
		o.icon='AttackEfx.dmi'
		var/r=rand(4,6)
		flick("[r]",o)
		spawn(9)
			del(o)
proc/BangAttackEfx(dx,dy,dz)
	spawn()
		var/obj/o=new/obj/effect(locate(dx,dy,dz))
		o.icon='AttackEfx.dmi'
		flick("bang",o)
		spawn(9)
			del(o)




obj/summoneffect
	icon='summoningeffect.dmi'
	density=0
obj/summoncircle
	icon='summoncircle.dmi'
	icon_state=""
	density=0
	layer=TURF_LAYER+1



//new procs you'll need.
proc
	getlineatoms(atom/M,atom/N)//Ultra-Fast Bresenham Line-Drawing Algorithm
		var/px=M.x		//starting x
		var/py=M.y
		var/line[] = list(locate(px,py,M.z))
		var/dx=N.x-px	//x distance
		var/dy=N.y-py
		var/dxabs=abs(dx)//Absolute value of x distance
		var/dyabs=abs(dy)
		var/sdx=sign(dx)	//Sign of x distance (+ or -)
		var/sdy=sign(dy)
		var/x=dxabs>>1	//Counters for steps taken, setting to distance/2
		var/y=dyabs>>1	//Bit-shifting makes me l33t.  It also makes getline() unnessecarrily fast.
		var/j			//Generic integer for counting
		if(dxabs>=dyabs)	//x distance is greater than y
			for(j=0;j<dxabs;j++)//It'll take dxabs steps to get there
				y+=dyabs
				if(y>=dxabs)	//Every dyabs steps, step once in y direction
					y-=dxabs
					py+=sdy
				px+=sdx		//Step on in x direction
				line+=locate(px,py,M.z)//Add the turf to the list
		else
			for(j=0;j<dyabs;j++)
				x+=dxabs
				if(x>=dyabs)
					x-=dyabs
					px+=sdx
				py+=sdy
				var/turf/T=locate(px,py,M.z)
				for(var/atom/A in T)
					line+=A
		return line