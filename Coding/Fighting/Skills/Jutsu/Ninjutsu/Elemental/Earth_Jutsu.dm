mob/var/tmp
	UsingDomu=0
	Mogu=0
	EarthBindedBy=""
	UsingDomuCrush=0
	DotonCrushTarget

	Earth_Cages=0
mob/proc/DoryuudanEffect(damage,Owner)
	var/mob/O=Owner
	src.DamageProc(damage,"Health",O)
	src.overlays-='Icons/Jutsu/DoryuuStand.dmi';src.overlays+='Icons/Jutsu/DoryuuStand.dmi'
	src.Stun+=15;spawn()src.Bloody()
	spawn(30)
		src.overlays-='Icons/Jutsu/DoryuuStand.dmi'
obj/Jutsu/Elemental/Doton
	icon = 'Icons/Jutsu/DotonTechniques2.dmi'
	Element="Doton"
	Vitality=100
	Del()
		if(istype(src,/obj/Jutsu/Elemental/Doton/Mud)==0)
			spawn() src.CreateRocks("Light")
			src.CreateSmoke("Light")
		..()
	DotonWall
		icon_state="Wall"
		density=1
		opacity=1
		New()
			..()
			spawn()
				while(src)
					sleep(10)
					for(var/obj/Jutsu/Elemental/Suiton/A in range(1,src))
						del(A)
			spawn(400)
				src.CreateRocks("Strong")
				del(src)
	doryuuheki
		icon_state="bottom"
		layer = TURF_LAYER+1
		density = 1
		New()
			spawn()
				while(src)
					sleep(10)
					for(var/obj/Jutsu/Elemental/Suiton/A in oview(1))
						del(A)
			spawn(400) del(src)
			..()
	doryuuhekiT
		icon_state = "top"
		Element="Doton"
		layer = TURF_LAYER+1
		density = 0
		New()
			spawn(400) del(src)
			..()
	DoryuuTaiga
		icon_state="Trail"
		density=0
		New()
			..()
			spawn()
				var/obj/Jutsu/Elemental/Doton/DoryuuTaigaWave/A=new()
				A.Owner=src.Owner;A.loc=src.loc;A.dir=src.dir
				while(src)
					sleep(10)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
					for(var/obj/Jutsu/Elemental/Suiton/C in oview(1))
						del(A)
			spawn(50)
				del(src)
		Move()
			var/obj/Jutsu/Elemental/Doton/DoryuuTaiga/L=new();L.loc=src.loc;L.dir=src.dir;L.Owner=src.Owner
			..()
	DoryuuTaigaWave
		icon_state="wave"
		density=0
		layer=MOB_LAYER+1
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					var/mob/O=src.Owner
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
					for(var/mob/M in src.loc)
						if(M==O)
							return
						if(M.Mogu)
							return
						M.HitBack(1,src.dir)
			spawn(50)
				del(src)
	DorouDomu
		density=1
		layer=MOB_LAYER+1
		New()
			spawn()
				while(src)
					sleep(45)
					for(var/obj/Jutsu/Elemental/Suiton/A in oview(1))
						del(A)
		Del()
			src.CreateSmoke("Medium")
			for(var/mob/M in src.loc)
				M.sight &= ~BLIND
			..()
		A
			icon_state="1"
		B
			icon_state="2"
		C
			icon_state="3"
		D
			icon_state="4"
		E
			icon_state="5"
		F
			icon_state="6"
		G
			icon_state="7"
		H
			icon_state="8"
		I
			icon_state="9"
	DotonDD
		icon_state = "rock"
		density=1
		layer=MOB_LAYER+1
		var
			Type=0
		New()
			..()
			spawn(400)
			del(src)
		Del()
			if(Type==2)
				var/r=8
				while(r>0)
					var/obj/Jutsu/Elemental/Doton/DotonDD/D=new();D.Owner=src.Owner;D.dir=r
					walk(D,D.dir);D.JutsuLevel=src.JutsuLevel;D.Vitality=src.Vitality;D.Type=0
					r--
			..()
		Bump(A)
			..()
			if(ismob(A))
				walk(src,0)
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.RaiArmor)
					del(src)
				var/mob/O = src.Owner
				var/damage=round(rand(O.Physique*100,O.Physique*200))
				damage=damage/(M.Endurance/2)
				M.DamageProc(damage,"Stamina",O)
				view(M)<<output("<font color=#BB0000 size=2>[M] was hit by the boulder!([damage])</font>","Attack")
				step_rand(M);sleep(1);step(M,M.dir);M.icon_state=""
				del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(T.density)
					src.CreateSmoke("Medium")
					del(src)
			if(istype(A,/obj/Jutsu/Elemental/))
				var/obj/Jutsu/Elemental/Z=A
				var/mob/O = src.Owner
				var/damage=round(O.Physique*pick(0.9,1))
				if(Z.Element=="Hyouton"||Z.Element=="Suiton")
					damage*=2
				Z.DamageProc((damage),"Stamina",O)
				if(istype(Z,/obj/Jutsu/Elemental/Suiton/))
					del(Z)
				del(src)
			else if(istype(A,/obj/))
				del(src)
	BigDoton
		icon_state = "5C"
		density = 1
		layer=MOB_LAYER+1
		var
			Type=0
		Del()
			if(Type==2)
				var/r=8
				while(r>0)
					var/obj/Jutsu/Elemental/Doton/DotonDD/D=new();D.Owner=src.Owner;D.dir=r
					walk(D,D.dir);D.JutsuLevel=src.JutsuLevel;D.Vitality=src.Vitality;D.Type=0
					r--
			..()
		proc/BumpInto(mob/M)
			walk(src,0)
			if(M.Kaiten||M.sphere)
				return
			if(M.RaiArmor)
				del(src)
			var/mob/O = src.Owner
			var/damage=round(rand(O.Physique*250,O.Physique*300))
			damage=damage/(M.Endurance/5)
			M.DamageProc(damage,"Stamina",O)
			view(M)<<output("<font color=#BB0000 size=2>[M] was hit by the large boulder!([damage])</font>","Attack")
			step_rand(M);sleep(1);step(M,M.dir);sleep(1);step(M,M.dir);sleep(1);step(M,M.dir);M.icon_state=""
			del(src)
		New()
			..()
			overlays+=/obj/Jutsu/Elemental/Doton/BigDoton/A;overlays+=/obj/Jutsu/Elemental/Doton/BigDoton/B;overlays+=/obj/Jutsu/Elemental/Doton/BigDoton/C;overlays+=/obj/Jutsu/Elemental/Doton/BigDoton/D;overlays+=/obj/Jutsu/Elemental/Doton/BigDoton/E
			spawn(400);del(src)
		Move()
			..()
			for(var/mob/M in oview(1,src))
				if(src.dir==SOUTH)
					if(M.y==(src.y-1))
						if(M.x==(src.x-1)||M.x==src.x||M.x==(src.x+1))
							src.BumpInto(M)
				if(src.dir==NORTH)
					if(M.y==(src.y+1))
						if(M.x==(src.x-1)||M.x==src.x||M.x==(src.x+1))
							src.BumpInto(M)
				if(src.dir==EAST)
					if(M.x==(src.x+1))
						if(M.y==(src.y-1)||M.y==src.y)
							src.BumpInto(M)
				if(src.dir==WEST)
					if(M.x==(src.x-1))
						if(M.y==(src.y-1)||M.y==src.y)
							src.BumpInto(M)
		Bump(A)
			..()
			if(ismob(A))
				src.BumpInto(A)
			if(istype(A,/turf/))
				var/turf/T=A
				if(T.density)
					src.CreateSmoke("Medium")
					del(src)
			if(istype(A,/obj/Jutsu/Elemental/))
				var/obj/Jutsu/Elemental/Z=A
				var/mob/O = src.Owner
				var/damage=round(O.Physique*pick(2,3))
				if(Z.Element=="Hyouton"||Z.Element=="Suiton")
					damage*=2
				Z.DamageProc((damage),"Stamina",O)
				if(istype(Z,/obj/Jutsu/Elemental/Suiton/))
					del(Z)
				del(src)
			else if(istype(A,/obj/))
				del(src)
		A
			icon_state="1C"
			pixel_x = -32
			pixel_y = 32
		B
			icon_state="2C"
			pixel_y = 32
		C
			icon_state="3C"
			pixel_x = 32
			pixel_y = 32
		D
			icon_state="4C"
			pixel_x = -32
		E
			icon_state="6C"
			pixel_x = 32
	doryuudan
		icon_state="Dragon"
		layer = MOB_LAYER+1
		density = 1
		New()
			..()
			var/obj/Jutsu/Elemental/Doton/doryuudanB/D=new()
			D.loc = locate(src.x-1,src.y,src.z)
			D.dir = src.dir
			if(D.dir==EAST)
				D.loc = locate(src.x-1,src.y,src.z)
			else if(D.dir==WEST)
				D.loc = locate(src.x+1,src.y,src.z)
			spawn(40) del(src)
	doryuudanB
		icon_state = "Dragonback"
		layer = MOB_LAYER+1
		density = 0
		New()
			..()
			spawn(40) del(src)
	Doryuudan5
		icon_state = "missle"
		density = 1
		var
			Capacity
			OnFire=0

			Sharpnel=0
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					for(var/obj/Jutsu/Elemental/Katon/Z in src.loc)
						if(src.icon_state=="missle2")
							src.icon_state="firemissle2"
						else
							src.icon_state="firemissle"
						src.OnFire=1
			spawn(50)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					del(src)
				if(src.Owner==M&&src.Sharpnel)
					return
				if(src.OnFire)
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=M.loc;K.Capacity=src.Capacity/1.5;K.Owner=src.Owner
				if(!src.OnFire)
					if(M.RaiArmor)
						del(src)
				var/damage = round(M.Max_Vitality*0.35);var/mob/O=src.Owner
				if(src.icon_state=="missle2"||src.icon_state=="firemissle2")
					damage=round(M.Max_Vitality*0.17)

				M.DoryuudanEffect(damage,O)
				view(M)<<output("<font color=#BB0000 size=2>[M] was penetrated by the spikes!([damage])</font>","Attack")
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/Jutsu/Elemental/Doton/doryuudan))
				var/obj/O=A;src.loc=O.loc
			else if(istype(A,/obj/Jutsu/Elemental/Doton/Doryuudan5))
				if(Sharpnel)
					del(src)
			else if(istype(A,/obj/Jutsu/Elemental))
				var/obj/Jutsu/Elemental/Z=A
				var/mob/O = src.Owner
				var/damage=round(src.Capacity)
				if(Z.Element=="Hyouton"||Z.Element=="Suiton")
					damage*=2
				Z.DamageProc((damage),"Stamina",O)
				if(istype(Z,/obj/Jutsu/Elemental/Suiton/))
					del(Z)
				del(src)
			else if(istype(A,/obj/))
				del(src)
	EarthB
		icon_state=""
		layer=MOB_LAYER+99999999
		density=1
		New()
			..()
			spawn()
				while(src)
					sleep(6)
					if(src.icon_state=="DoBind")
						for(var/mob/M in src.loc)
							var/mob/O=src.Owner
							if(M==O||M.Mogu)
								return
							if(M.sphere|M.intsu|M.ingat|M.Kaiten|M.RaiArmor|M.knockedout)
								del(src)
							if(M.FrozenBind=="")
								M<<"You've been binded by the Rock Bind!";M.FrozenBind="DoBind";M.EarthBindedBy="[O]"
							sleep(10)
							M.loc=src.loc
					sleep(10)
			spawn(300)
				del(src)
		Del()
			for(var/mob/M in world)
				var/mob/O=src.Owner
				if(M.EarthBindedBy=="[O]")
					M<<"You've been freed!";M.FrozenBind="";M.EarthBindedBy=""
			sleep(2)
			..()
	Yomicenter
		icon_state = "Yomi"
		density=0
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
						if(M==O)
							return
						if(!M.RaiArmor&&!M.InGarou)
							if(M.layer<5)
								var/damage=rand(src.Capacity*0.05,src.Capacity*0.2)
								M.DamageProc(damage,"Health",O)
								if(M.Mogu)
									M.DamageProc(damage,"Health",O)
								M.DamageProc(damage,"Stamina",O)
								if(prob(1))
									M.Stun+=10
									M<<"You got a little stuck."
								if(M.Mogu)
									M.Stun+=2
								M.Sprinting=0
					for(var/obj/Jutsu/Elemental/Suiton/A in range(1,src))
						del(A)
					sleep(10)
			spawn(600)
				del(src)
		Del()
			flick("YomiDelete",src)
			for(var/mob/M in src.loc)
				M.Stun=0
			sleep(8)
			..()
	Mud
		icon='Icons/Jutsu/Mud.dmi'
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
				//		if(M==O)
					//		return
						if(!M.RaiArmor&&!M.InGarou)
							if(M.layer<5)
								var/damage=rand(src.Capacity*0.05,src.Capacity*0.2)
								M.DamageProc(damage,"Health",O)
								if(M.Mogu)
									M.DamageProc(damage,"Health",O)
								M.DamageProc(damage,"Stamina",O)
								if(prob(5))
									M.Stun+=10
									M<<"You got a little stuck."
								if(M.Mogu)
									M.Stun+=2
								M.Sprinting=0
					for(var/obj/Jutsu/Elemental/Suiton/A in range(1,src))
						del(A)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						if(prob(50))
							del(src)
					sleep(rand(10,100))
			spawn(600)
				del(src)
		Del()
			flick("[src.icon_state]Delete",src)
			for(var/mob/M in src.loc)
				M.Stun=0
			sleep(8)
			..()
	MudWave
		icon='Icons/Jutsu/Mud.dmi'
		icon_state="Wave"
		density=0
		layer=TURF_LAYER
		var/Edge=0
		var/FirstTile=0
		var/TilesAccumulated=0
		var/TimeAlive=12
		New()
			..()
			spawn()
				while(TimeAlive>0)
					TimeAlive--
					sleep(1)
				del(src)
		Del()
			var/obj/Jutsu/Elemental/Doton/Mud/L=new()
			L.loc=src.loc
			if(src.dir==NORTH) L.icon_state="[src.Edge-6]"
			if(src.dir==SOUTH) L.icon_state="[src.Edge+6]"
			if(src.dir==WEST) L.icon_state="[src.Edge-2]"
			if(src.dir==EAST) L.icon_state="[src.Edge+2]"
			..()
		Move()
			TilesAccumulated++
			if(TilesAccumulated==5)
				var/obj/Jutsu/Elemental/Doton/MudWave/M=new()
				if(src.dir==NORTH)
					if(src.Edge==7||src.Edge==9)
						M.TimeAlive=src.TimeAlive+1;M.loc=src.loc;M.Edge=src.Edge;src.Edge=8
						if(M.Edge==7) M.x-=1
						if(M.Edge==9) M.x+=1
				if(src.dir==SOUTH)
					if(src.Edge==3||src.Edge==1)
						M.TimeAlive=src.TimeAlive+1;M.loc=src.loc;M.Edge=src.Edge;src.Edge=2
						if(M.Edge==1) M.x-=1
						if(M.Edge==3) M.x+=1
				if(src.dir==WEST)
					if(src.Edge==3||src.Edge==9)
						M.TimeAlive=src.TimeAlive+1;M.loc=src.loc;M.Edge=src.Edge;src.Edge=6
						if(M.Edge==9) M.y-=1
						if(M.Edge==3) M.y+=1
				if(src.dir==EAST)
					if(src.Edge==7||src.Edge==1)
						M.TimeAlive=src.TimeAlive+1;M.loc=src.loc;M.Edge=src.Edge;src.Edge=4
						if(M.Edge==7) M.y-=1
						if(M.Edge==1) M.y+=1
				walk(M,src.dir)
			var/obj/Jutsu/Elemental/Doton/Mud/L=new()
			L.loc=src.loc
			if(src.dir==NORTH)
				if(!src.FirstTile)
					src.FirstTile=1;L.icon_state="[src.Edge]"
				else
					L.icon_state="[src.Edge-3]"
			if(src.dir==SOUTH)
				if(!src.FirstTile)
					src.FirstTile=1;L.icon_state="[src.Edge]"
				else
					L.icon_state="[src.Edge+3]"
			if(src.dir==WEST)
				if(!src.FirstTile)
					src.FirstTile=1;L.icon_state="[src.Edge]"
				else
					L.icon_state="[src.Edge-1]"
			if(src.dir==EAST)
				if(!src.FirstTile)
					src.FirstTile=1;L.icon_state="[src.Edge]"
				else
					L.icon_state="[src.Edge+1]"
			..()
mob/var/tmp
	Suiciding=0
	CaughtUnderground=0
	StruggleAgainstGround=0
mob/proc
	Ground_Thorns()
		if(src.firing|src.caught||src.Stun||src.Shibari||src.Frozen||src.FrozenBind)
			return
		else
			src.ChakraDrain(4000)
			src.Handseals(10,"Doton")
			if(src.HandsSlipped) return
			if(src.Maxi_Ground_Thorns<1)
				for(var/turf/T in src.loc)
					if(src.icon=='Map/Turfs/Water.dmi')
						src<<"You can't raise water!";return
					T.overlays-='Icons/Jutsu/DotonTechniques.dmi';T.overlays+='Icons/Jutsu/DotonTechniques.dmi'
					T.Spiked=src.Lasting_Ground_Thorns++
					spawn(600)
						T.Spiked=0;T.overlays-='Icons/Jutsu/DotonTechniques.dmi'
			else
				for(var/turf/T in oview(src.Maxi_Ground_Thorns+1))
					if(T.icon!='Map/Turfs/Water.dmi')
						T.overlays-='Icons/Jutsu/DotonTechniques.dmi';T.overlays+='Icons/Jutsu/DotonTechniques.dmi'
						T.Spiked=src.Lasting_Ground_Thorns++
						spawn(600)
							T.Spiked=0;T.overlays-='Icons/Jutsu/DotonTechniques.dmi'
			src<<"You cause the earth underneath you to spike up! Careful not to step on it."


	Double_Suicide_Decapitation()
		if(src.firing&&!src.CaughtUnderground|src.caught||src.Stun||src.Shibari||src.Frozen||src.FrozenBind)
			return
		else
			src.Target()
			if(src.ntarget)
				return
			src.ChakraDrain(4000)
			src.Handseals(10,"Doton")
			if(src.HandsSlipped) return
			var/mob/M=src.target
			if(M.knockedout)
				return
			src<<"You sink underground!"
			for(var/mob/Ms in world)
				if(Ms.target==src)
					Ms.target=null
			var/turf/T=M.loc
			src.Suiciding=1;spawn(30)
				src.Suiciding=0
			var/Gotem=0
			src.SavedLayer=src.layer;src.layer=TURF_LAYER-1;src.density=0
			while(src.Suiciding&&M)
				step_to(src,T);src.firing=1
				if(M.loc==T)
					src.Suiciding=0
				if(M.loc==src.loc)
					Gotem=1;src.Suiciding=0
				sleep(3-src.Underground_Faster)
			src.icon_state="";src.density=1;src.firing=0;src.layer=src.SavedLayer
			if(Gotem==1&&M)
				M.icon_state="swimming";M.CaughtUnderground=1;M.firing=1;M.Frozen=1;M.Frozen2=1;M.CreateCrator()
				spawn(150)
					if(M.CaughtUnderground)
						M<<"You got out of the ground!";M.CaughtUnderground=0;M.firing=0;M.Frozen=0;M.Frozen2=0;M.icon_state=""
				M<<output("Press space rapidly to break out!","Attack")
				src.StruggleAgainstGround=rand(25,50)
				while(M&&M.CaughtUnderground&&M.Vitality>0&&M.Struggle<src.StruggleAgainstGround)
					M.icon_state="swimming";M.Frozen=1;M.firing=1;M.Frozen2=1
					sleep(50)
				M<<"You got out of the ground!";M.CaughtUnderground=0;M.firing=0;M.Frozen=0;M.Frozen2=0;M.icon_state=""




	Moguragakureno()
		if(src.firing|src.caught||src.Stun||src.Shibari)
			return
		if(src.Frozen||src.FrozenBind)
			return
		else
			src.StaminaDrain(30)
			src.ChakraDrain(1000)
			var/DomuIsHere=0
			for(var/obj/Jutsu/Elemental/Doton/DorouDomu/A in src.loc)
				DomuIsHere=1
			if(DomuIsHere)
				src.&= ~BLIND
			src.Frozen=1;src.firing=1;src.dir=NORTH;sleep(1);src.dir=EAST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=WEST;sleep(1);src.dir=NORTH;sleep(1);src.dir=EAST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=WEST;sleep(1);src.CreateCrator();src.SavedLayer=src.layer;src.layer=TURF_LAYER-1;src.density=0;src.Mogu=1;src<<"Double click an area to pop back up there. You can place objects such as tags or bombs underneath and they will be hidden."
			for(var/mob/M in world)
				if(M.target==src)
					M.target=null
			src<<"Click somewhere to reappear!"
			while(src.Mogu)
				for(var/obj/Jutsu/Elemental/Suiton/Owater/A in src.loc)
					src.DamageProc(20,"Health",src)
				if(src.knockedout)
					src.density=1;src.layer=src.SavedLayer;src.Frozen=0;src.firing=0;src.CreateCrator();src.Mogu=0;return
				sleep(rand(10,30))
	DotonDorukiGaeshi()
		if(src.firing||src.Kaiten)
			return
		if(src.inso)
			return
		else
			src.ChakraDrain(100)
			src.StaminaDrain(50);src<<"You slam the ground!"
			flick("beastman",src)
			viewers()<<sound('SFX/HitMedium.wav',0)
			src.CreateSmoke("Light")
			var/number=1+src.Multi_Wall
			while(number>0)
				var/obj/Jutsu/Elemental/Doton/DotonWall/D=new()
				D.Owner=src;D.loc=get_step(src,src.dir)
				if(number==5)
					var/d=turn(src.dir,45);D.loc=get_step(src,d)
				if(number==4)
					var/d=turn(src.dir,-45);D.loc=get_step(src,d)
				if(number==3)
					var/d=turn(src.dir,90);D.loc=get_step(src,d)
				if(number==2)
					var/d=turn(src.dir,-90);D.loc=get_step(src,d)
				D.JutsuLevel=src.Capacity;flick("rise",D)
				D.Vitality=100+src.Mountain
				number--
			if(prob(50)&&!src.Multi_Wall)
				src.PPasives_Add("Elemental/Earth_Style_Passives/Mud_Overturn_Passives/Multi_Wall")
	Earth_Protective_Wall()
		if(src.firing||src.Kaiten)
			return
		if(src.inso)
			return
		else
			src.ChakraDrain(100)
			src.StaminaDrain(50);src<<"You slam the ground!"
			flick("beastman",src)
			viewers()<<sound('SFX/HitMedium.wav',0)
			src.CreateSmoke("Light")
			for(var/turf/T in oview(2,src))
				var/obj/Jutsu/Elemental/Doton/DotonWall/D=new()
				D.Owner=src;D.loc=T
				D.JutsuLevel=src.Capacity;flick("rise",D)
				D.Vitality=100+src.Mountain
	DotonDoryoDangoz(Type=0)
		if(src.buyou||src.Stun>=1|src.DoingHandseals|src.doingG|src.inso|src.Kaiten|src.sphere|src.ingat|src.firing|src.FrozenBind!=""|src.doingG||src.Frozen)
			return
		else
			src.StaminaDrain(75)
			src.icon_state="beastman";viewers()<<sound('SFX/HitMedium.wav',0);src.CreateSmoke("Light")
			flick("beastman",src)
			src.Frozen=1;sleep(2);src<<"[src] pulls a boulder from the ground!"
			src.icon_state="Power"
			if(src.Easy_Lifting)
				var/obj/Jutsu/Elemental/Doton/BigDoton/K=new();K.name="[src]";K.Type=Type;K.dir=src.dir;K.Owner=src;K.JutsuLevel=src.Capacity
				K.Vitality=50+src.Mountain;K.loc=src.loc;sleep(2);src.icon_state="Attack1"
				spawn(3)
					walk(K,src.dir);src.icon_state=""
				src.Frozen=0
			else
				var/obj/Jutsu/Elemental/Doton/DotonDD/K=new();K.dir=src.dir;K.Type=Type;K.Owner=src;K.JutsuLevel=src.Capacity
				K.Vitality=50+src.Mountain;K.loc=src.loc;sleep(2);src.icon_state="Attack1"
				spawn(3)
					walk(K,src.dir);src.icon_state=""
				src.Frozen=0
			if(prob(50)&&!src.Easy_Lifting)
				src.PPasives_Add("Elemental/Earth_Style_Passives/Earth_Dumpling_Passives/Easy_Lifting")


	DotonWall()
		src.ChakraDrain(5000)
		src.Handseals(30,"Doton")
		if(src.HandsSlipped) return
		var/amount = 0
		if(src.Earth_Wall_Extension)
			for(var/turf/T in oview(6,src))
				if(T.y>=src.y)
					if(amount<=7 && T.y>=round(src.y+6)||amount>=7 && T.y==src.y)
						var/obj/Jutsu/Elemental/Doton/A=new/obj/Jutsu/Elemental/Doton/doryuuhekiT(locate(T.x,T.y,T.z));A.JutsuLevel=src.Capacity
						A.Vitality=1000+src.Mountain;A.Owner=src;A.dir = SOUTH;amount++
						if(amount==7) src.loc=locate(T.x,T.y,T.z)
					else
						var/obj/Jutsu/Elemental/Doton/doryuuheki/A=new/obj/Jutsu/Elemental/Doton/doryuuheki(locate(T.x,T.y,T.z));A.JutsuLevel=0
						A.Vitality=1000+src.Mountain;A.Owner=src;A.dir = SOUTH

		else
			for(var/turf/T in oview(4,src))
				if(T.y>=src.y)
					if(amount<=5 && T.y>=round(src.y+4)||amount>=5 && T.y==src.y)
						var/obj/Jutsu/Elemental/Doton/A=new/obj/Jutsu/Elemental/Doton/doryuuhekiT(locate(T.x,T.y,T.z));A.JutsuLevel=src.Capacity
						A.Vitality=1000+src.Mountain;A.Owner=src;A.dir = SOUTH;amount++
						if(amount==5) src.loc=locate(T.x,T.y,T.z)
					else
						var/obj/Jutsu/Elemental/Doton/doryuuheki/A=new/obj/Jutsu/Elemental/Doton/doryuuheki(locate(T.x,T.y,T.z));A.JutsuLevel=0
						A.Vitality=1000+src.Mountain;A.Owner=src;A.dir = SOUTH

	MoveStopper()
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		src.ChakraDrain(20000)
		if(M in oview(6))
			src.Handseals(30,"Doton")
			if(src.HandsSlipped) return
			var/obj/Jutsu/Elemental/Doton/DotonWall/A=new();A.loc = locate(M.x+1,M.y,M.z);A.Owner=src;A.Vitality=10+src.Mountain;A.JutsuLevel=1
			var/obj/Jutsu/Elemental/Doton/DotonWall/B=new();B.loc = locate(M.x-1,M.y,M.z);B.Owner=src;B.Vitality=10+src.Mountain;B.JutsuLevel=1
			var/obj/Jutsu/Elemental/Doton/DotonWall/C=new();C.loc = locate(M.x,M.y+1,M.z);C.Owner=src;C.Vitality=10+src.Mountain;C.JutsuLevel=1
			var/obj/Jutsu/Elemental/Doton/DotonWall/D=new();D.loc = locate(M.x,M.y-1,M.z);D.Owner=src;D.Vitality=10+src.Mountain;D.JutsuLevel=1
			var/obj/Jutsu/Elemental/Doton/DotonWall/E=new();E.loc = locate(M.x+1,M.y+1,M.z);E.Owner=src;E.Vitality=10+src.Mountain;E.JutsuLevel=1
			var/obj/Jutsu/Elemental/Doton/DotonWall/F=new();F.loc = locate(M.x+1,M.y-1,M.z);F.Owner=src;F.Vitality=10+src.Mountain;F.JutsuLevel=1
			var/obj/Jutsu/Elemental/Doton/DotonWall/G=new();G.loc = locate(M.x-1,M.y+1,M.z);G.Owner=src;G.Vitality=10+src.Mountain;G.JutsuLevel=1
			var/obj/Jutsu/Elemental/Doton/DotonWall/H=new();H.loc = locate(M.x-1,M.y-1,M.z);H.Owner=src;H.Vitality=10+src.Mountain;H.JutsuLevel=1

	DoryuuTaiga()
		src.ChakraDrain(5000)
		src.Handseals(25,"Doton")
		if(src.HandsSlipped) return
		var/obj/Jutsu/Elemental/Doton/DoryuuTaiga/A=new()
		A.loc=src.loc
		A.dir=usr.dir;A.Owner=src;A.JutsuLevel=1
		src.icon_state="handseal"
		walk(A,src.dir)
		spawn(50)
			src.icon_state=""
			for(var/obj/Jutsu/Elemental/Doton/DoryuuTaiga/C in world)
				if(C.Owner==src)
					del(C)
			for(var/obj/Jutsu/Elemental/Doton/DoryuuTaigaWave/C in world)
				if(C.Owner==src)
					del(C)

	DotonDoryuudanTechnique(Type)
		src.ChakraDrain(20000)
		src.Handseals(15,"Doton")
		if(src.HandsSlipped) return
		src.icon_state="handseal";src.Frozen=1
		var/b=1+src.Dragon_Spears_Gattling
		var/obj/Jutsu/Elemental/Doton/doryuudan/A=new();A.loc=get_step(src,src.dir)
		while(b>0)
			var/obj/Jutsu/Elemental/Doton/Doryuudan5/D=new()
			D.name="[src]";D.loc=src.loc
			if(Type=="Mud")
				D.icon_state="missle"
			if(Type=="Spikes")
				D.icon_state="missle2"
			D.pixel_x=rand(-10,10);D.pixel_y=rand(-10,10)
			D.Capacity=src.Capacity*(rand(8,9)*0.1);D.dir=src.dir;A.dir=src.dir;A.Owner=src;D.Owner=src;walk(D,src.dir);A.JutsuLevel=src.Capacity
			sleep(1)
			b--
		src.icon_state="";src.Frozen=0

	DotonDorouDomu()
		if(src.UsingDomu)
			src.sight &= ~BLIND
			for(var/obj/Jutsu/Elemental/Doton/DorouDomu/Objects in view(1,src))
				if(Objects.Owner==src)
					del(Objects)
			src<<"You stop using DorouDomu and release the Earth."
			src.UsingDomu=0
			return
		src.ChakraDrain(15000)
		src.Handseals(30,"Doton")
		if(src.HandsSlipped) return
		if(!src.UsingDomu)
			src.UsingDomu=1
			var/obj/Jutsu/Elemental/Doton/DorouDomu/A/A=new()
			A.Owner=src;A.loc=locate(src.x-1,src.y+1,src.z)
			var/obj/Jutsu/Elemental/Doton/DorouDomu/B/B=new()
			B.Owner=src;B.loc=locate(src.x,src.y+1,src.z)
			var/obj/Jutsu/Elemental/Doton/DorouDomu/C/C=new()
			C.Owner=src;C.loc=locate(src.x+1,src.y+1,src.z)
			var/obj/Jutsu/Elemental/Doton/DorouDomu/D/D=new()
			D.Owner=src;D.loc=locate(src.x-1,src.y,src.z)
			var/obj/Jutsu/Elemental/Doton/DorouDomu/E/E=new()
			E.Owner=src;E.loc=locate(src.x,src.y,src.z)
			var/obj/Jutsu/Elemental/Doton/DorouDomu/F/F=new()
			F.Owner=src;F.loc=locate(src.x+1,src.y,src.z)
			var/obj/Jutsu/Elemental/Doton/DorouDomu/G/G=new()
			G.Owner=src;G.loc=locate(src.x-1,src.y-1,src.z)
			var/obj/Jutsu/Elemental/Doton/DorouDomu/H/H=new()
			H.Owner=src;H.loc=locate(src.x,src.y-1,src.z)
			var/obj/Jutsu/Elemental/Doton/DorouDomu/I/I=new()
			I.Owner=src;I.loc=locate(src.x+1,src.y-1,src.z)
			src.sight |= BLIND
			while(src.UsingDomu)
				src.icon_state="handseal"
				src.Chakra-=50
				sleep(10)
				if(prob(2))
					src<<"The chakra seeps from your hands as you hold up the earth."
				if(usr.Chakra<1)
					src.sight &= ~BLIND
					for(var/obj/Jutsu/Elemental/Doton/DorouDomu/Objects in view(1,src))
						if(Objects.Owner==src)
							del(Objects)
					src<<"You stop using DorouDomu and release the Earth.";src.icon_state=""
					src.UsingDomu=0
					return

	TsuchiWana()
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		src.ChakraDrain(20000)
		if(M in oview(6))
			src.Handseals(35,"Doton")
			if(src.HandsSlipped) return
			var/obj/Jutsu/Elemental/Doton/EarthB/A=new();A.loc = locate(M.x,M.y,M.z);A.Owner=src;A.Vitality=500;A.JutsuLevel=1
			src<<"The rocks form around [M]!";src.icon_state="bind";sleep(5);A.icon_state = "DoBind"
			sleep(310);M.FrozenBind="";M.Death(src);M.EarthBindedBy=""

	DotonCrush()
		if(src.UsingDomuCrush)
			if(src.DotonCrushTarget!=null)
				var/mob/P=src.DotonCrushTarget;P.sight &= ~BLIND
				for(var/obj/Jutsu/Elemental/Doton/DorouDomu/Objects in range(1,P))
					if(Objects.Owner==src)
						del(Objects)
			else
				for(var/obj/Jutsu/Elemental/Doton/DorouDomu/Objects in range(10,src))
					if(Objects.Owner==src)
						del(Objects)
			src<<"You stop using Iwakazushi and release the Earth.";src.UsingDomuCrush=0;src.DotonCrushTarget=null;return
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		if(M.Mogu)
			src<<"[M] is underground so this jutsu will have no effect.";return
		src.ChakraDrain(15000);src.Handseals(50,"Doton")
		if(src.HandsSlipped) return
		if(!src.UsingDomuCrush)
			src<<"Press X to crush the target or press the skillcard again to release them.";src.UsingDomuCrush=1;var/a=M.loc;sleep(35)
			if(M.loc==a)
				src.DotonCrushTarget=M;M.target=null;var/obj/Jutsu/Elemental/Doton/DorouDomu/A/A=new();A.Owner=src;A.loc=locate(M.x-1,M.y+1,M.z);var/obj/Jutsu/Elemental/Doton/DorouDomu/B/B=new();B.Owner=src;B.loc=locate(M.x,M.y+1,M.z);var/obj/Jutsu/Elemental/Doton/DorouDomu/C/C=new();C.Owner=src;C.loc=locate(M.x+1,M.y+1,M.z);var/obj/Jutsu/Elemental/Doton/DorouDomu/D/D=new()
				D.Owner=src;D.loc=locate(M.x-1,M.y,M.z);var/obj/Jutsu/Elemental/Doton/DorouDomu/E/E=new();E.Owner=src;E.loc=locate(M.x,M.y,M.z);var/obj/Jutsu/Elemental/Doton/DorouDomu/F/F=new();F.Owner=src;F.loc=locate(M.x+1,M.y,M.z);var/obj/Jutsu/Elemental/Doton/DorouDomu/G/G=new();G.Owner=src;G.loc=locate(M.x-1,M.y-1,M.z);var/obj/Jutsu/Elemental/Doton/DorouDomu/H/H=new();H.Owner=src;H.loc=locate(M.x,M.y-1,M.z);var/obj/Jutsu/Elemental/Doton/DorouDomu/I/I=new()
				I.Owner=src;I.loc=locate(M.x+1,M.y-1,M.z);M.sight |= BLIND
				while(src.UsingDomuCrush)
					src.icon_state="handseal";src.Chakra-=50;sleep(10)
					if(prob(2))
						src<<"The chakra seeps from your hands as you hold up the earth.."
					if(usr.Chakra<1)
						M.sight &= ~BLIND
						for(var/obj/Jutsu/Elemental/Doton/DorouDomu/Objects in view(1,M))
							if(Objects.Owner==src)
								del(Objects)
						src<<"You stop using Earth Crush and release the Earth.";src.icon_state="";src.UsingDomuCrush=0;src.DotonCrushTarget=null;return
			else
				src<<"[M] is moving too rapidly to catch them in the earth..";src.DotonCrushTarget=null;src.UsingDomuCrush=0;return

	DotonYomuNuma(Uses)
		src.ChakraDrain(75000)
		src.Handseals(70,"Doton")
		if(src.HandsSlipped) return
		src.icon_state="handseal";src.Frozen=1
		var/HowFarItGoes=src.Swamp_Range
		var/AZ=2
		if(HowFarItGoes>9)
			AZ=9
		else
			AZ=HowFarItGoes
		if(HowFarItGoes>=10)
			src.AwardMedal("Swamp'd")
		var/Blah=1
		var/TilesForward=AZ
		sleep(1)
		var/turf/T=get_step(src,src.dir)
		while(TilesForward>0)
			T=get_step(T,src.dir)
			TilesForward--
		src<<"Release Z to end it prematurely."
		if(T)
			while(Blah<AZ&&src.icon_state=="handseal")
				for(var/obj/M in view(Blah,T))
					if(get_dist(T,M)<Blah)
						M.icon_state="5"
				for(var/turf/O in view(Blah,T))
					var/obj/Jutsu/Elemental/Doton/Mud/M = new();M.Owner=src;M.Capacity=src.Capacity;M.JutsuLevel=src.Capacity;M.loc=O
					FindDirectionalIconState(M,T,Blah)
				sleep(30)
				Blah++
		src.icon_state="";src.Frozen=0

	SwampBrambles()
		src.ChakraDrain(15000)
		src.Handseals(1,"Doton")
		if(src.HandsSlipped) return
		src.icon_state="handseal";src.Frozen=1
		spawn(8)
			src.icon_state="";src.Frozen=0
		var/Time=8
		var/obj/Jutsu/Elemental/Doton/MudWave/A=new();A.TimeAlive=Time
		var/obj/Jutsu/Elemental/Doton/MudWave/B=new();B.TimeAlive=Time
		var/obj/Jutsu/Elemental/Doton/MudWave/C=new();C.TimeAlive=Time
		var/obj/Jutsu/Elemental/Doton/MudWave/D=new();D.TimeAlive=Time
		var/obj/Jutsu/Elemental/Doton/MudWave/E=new();E.TimeAlive=Time
		if(src.dir==NORTH)
			A.loc=locate(src.x,src.y+1,src.z);A.dir=NORTH;A.Edge=8
			B.loc=locate(src.x-1,src.y+1,src.z);B.dir=NORTH;B.Edge=8
			C.loc=locate(src.x+1,src.y+1,src.z);C.dir=NORTH;C.Edge=8
			D.loc=locate(src.x-2,src.y+1,src.z);D.dir=NORTH;D.Edge=7
			E.loc=locate(src.x+2,src.y+1,src.z);E.dir=NORTH;E.Edge=9
		if(src.dir==SOUTH)
			A.loc=locate(src.x,src.y-1,src.z);A.dir=SOUTH;A.Edge=2
			B.loc=locate(src.x-1,src.y-1,src.z);B.dir=SOUTH;B.Edge=2
			C.loc=locate(src.x+1,src.y-1,src.z);C.dir=SOUTH;C.Edge=2
			D.loc=locate(src.x-2,src.y-1,src.z);D.dir=SOUTH;D.Edge=1
			E.loc=locate(src.x+2,src.y-1,src.z);E.dir=SOUTH;E.Edge=3
		if(src.dir==WEST)
			A.loc=locate(src.x-1,src.y,src.z);A.dir=WEST;A.Edge=6
			B.loc=locate(src.x-1,src.y-2,src.z);B.dir=WEST;B.Edge=9
			C.loc=locate(src.x-1,src.y-1,src.z);C.dir=WEST;C.Edge=6
			D.loc=locate(src.x-1,src.y+1,src.z);D.dir=WEST;D.Edge=6
			E.loc=locate(src.x-1,src.y+2,src.z);E.dir=WEST;E.Edge=3
		if(src.dir==EAST)
			A.loc=locate(src.x+1,src.y,src.z);A.dir=EAST;A.Edge=4
			B.loc=locate(src.x+1,src.y-2,src.z);B.dir=EAST;B.Edge=7
			C.loc=locate(src.x+1,src.y-1,src.z);C.dir=EAST;C.Edge=4
			D.loc=locate(src.x+1,src.y+1,src.z);D.dir=EAST;D.Edge=4
			E.loc=locate(src.x+1,src.y+2,src.z);E.dir=EAST;E.Edge=1
		walk(A,A.dir);walk(B,B.dir);walk(C,C.dir);walk(D,D.dir);walk(E,E.dir)
	Earth_Cage()
		src.ChakraDrain(45000)
		src.Handseals(10,"Doton")
		if(src.HandsSlipped) return
		src.Earth_Cages=1
		src<<"Control where you want to place the Earth Cage and then press A to release it. You can't hold this up forever."
		var/mob/Earth/EarthCage/A=new();A.Owner=src;A.loc=src.loc
		usr.controlled = A;usr.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE;usr.client.eye = A
		spawn(50)
			src.Earth_Cages=0
		while(src.Earth_Cages)
			src.icon_state="beastman";src.firing=1
			sleep(5)
		src.icon_state="";src.firing=0;src.controlled=null;src.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;src.client.eye=src
		for(var/mob/Earth/EarthCage/P in world) if(P.Owner == src) del(P)
mob/Earth/EarthCage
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
				var/obj/Jutsu/Elemental/Doton/DotonWall/A=new/obj/Jutsu/Elemental/Doton/DotonWall(locate(T.x,T.y,T.z))
				A.Vitality=(500+O.Mountain)*2;A.Owner=O
		..()