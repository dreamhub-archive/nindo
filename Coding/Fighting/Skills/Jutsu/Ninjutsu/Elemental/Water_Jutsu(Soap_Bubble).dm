/*
mob/Bump(obj/A)
	if(isobj(/obj/Jutsu/Elemental/Suiton/Soap_Bubbles,A))
		if(!A:Bubble_Dome)
			del(A)
	..()
obj/Bump(obj/A)
	if(isobj(/obj/Jutsu/Elemental/Suiton/Soap_Bubbles,A))
		if(!A:Bubble_Dome)
			del(A)
	..()
*/
obj/Jutsu/Elemental/Suiton
	icon='Icons/Jutsu/SuitonTechniques.dmi'
	Element="Suiton"
	Soap_Bubbles
		density=1
		layer=MOB_LAYER+1
		icon_state="RHeavyBubble1"
		var
			Bubble_Dome=0
			Bubble_Type=""
		New()
			var/Timer=rand(30,40)
			if(src.Owner)
				var/mob/O=src.Owner
				if(O.Soap_Bubble_Longetivity)
					Timer=Timer*2
			spawn(Timer)
				del(src)
			if(src.Bubble_Dome)
				src.icon_state="Bubble_Dome"
			else
				spawn()
					if(src.icon_state!="HeavyBubble4")
						src.pixel_x+=rand(4,18)
						src.pixel_y+=rand(4,18)
			while(src.Bubble_Dome)
				src.density=1
				//var/mob/O=Owner
				var/ImFull=0
				for(var/mob/M in src.loc)
					ImFull=1
				if(!ImFull)
					del(src)
				sleep(30)
			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/T = A
				if(T.density)
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			var/range=0
			if(src.icon_state=="HeavyBubble4")
				range=1
			if(src.Bubble_Type=="Pressure")
				if(range==0)
					var/obj/Jutsu/Shockwave/A=new();A.Owner=src.Owner;A.loc=src.loc

				else
					for(var/turf/T in oview(range))
						var/obj/Jutsu/Shockwave/A=new();A.Owner=src.Owner;A.loc=T
			if(src.Bubble_Type=="Slime")
				if(range==0)
					var/obj/Jutsu/Elemental/Suiton/StickySyrup/A=new();A.Owner=src.Owner;A.loc=src.loc
				else
					for(var/turf/T in oview(range))
						var/obj/Jutsu/Elemental/Suiton/StickySyrup/A=new();A.Owner=src.Owner;A.loc=T
			..()
mob/var/tmp/Bubble_Type=""
mob/var/tmp/list/Soap_Bubble_Collection=list("")
mob/proc/Blower_Check()
	var/gotit=0
	if(src.LeftHandSheathe&&locate(/obj/Inventory/Weapons/Ect/Bubble_Blower/Bubble_Blower/ in src.WeaponInLeftHand))
		gotit=1
	if(src.RightHandSheathe&&locate(/obj/Inventory/Weapons/Ect/Bubble_Blower/Bubble_Blower/ in src.WeaponInRightHand))
		gotit=1
	if(gotit)
		return 1
	else
		return 0
mob/proc
	Soap_Bubble_Jutsu(BubbleForm="")
		var/CanDoIt=0
		if(src.LeftHandSheathe)
			var/obj/Inventory/Weapons/A=src.WeaponInLeftHand
			if(A.HowItAttacks=="Bubble Blows")
				CanDoIt=1
		if(src.RightHandSheathe)
			var/obj/Inventory/Weapons/A=src.WeaponInRightHand
			if(A.HowItAttacks=="Bubble Blows")
				CanDoIt=1
		if(!CanDoIt)
			src<<"You need to equip and unsheathe a Bubble Blower!";return
		if(src.PlayMusicMode!=""||src.icon_state=="Katon"||src.icon_state=="swimming"||src.icon_state=="Controlling"||src.SoundSpinningKick||src.knockedout||src.buyou||src.Mogu||src.FuuinjutsuHandseal||src.CastingGenjutsu||src.Status=="Asleep"||src.intank||src.Guarding||src.DoingHandseals||src.doingG||src.inso||src.Kaiten||src.sphere||src.ingat||src.firing||src.FrozenBind!=""&&src.FrozenBind!="Spider Web"&&src.FrozenBind!="Syrup"||src.doingG||src.Chidorion||src.Rasenganon)
			return
		src.ChakraDrain(5000)
		src.icon_state="Katon"
		var/A=rand(2,3)+src.Bubble_Count
		if(BubbleForm=="Range")
			spawn(30)
				src.icon_state=""
			var/turf/Ts=get_step(src,src.dir)
			var/TilesForward=6
			while(TilesForward>0)
				Ts=get_step(Ts,src.dir)
				TilesForward--
			if(Ts)
				for(var/turf/O in view(2,Ts))
					var/obj/Jutsu/Elemental/Suiton/Soap_Bubbles/T=new();T.Owner=src;T.Bubble_Type=src.Bubble_Type
					src.Soap_Bubble_Collection+=T
					T.loc=O

		if(BubbleForm=="Super")
			spawn(30)
				src.icon_state=""
			var/obj/Jutsu/Elemental/Suiton/Soap_Bubbles/T=new();T.Owner=src;T.Bubble_Type=src.Bubble_Type
			src.Soap_Bubble_Collection+=T;T.icon_state="HeavyBubble4"
			T.loc=src.loc;walk(T,src.dir)
		if(BubbleForm=="Line")
			spawn(30)
				src.icon_state=""
			for(var/turf/Ts in oview(4,src))
				if(Ts.x==src.x+1&&src.dir==EAST||Ts.x==src.x+1&&src.dir==SOUTHEAST||Ts.x==src.x+1&&src.dir==NORTHEAST||Ts.x==src.x-1&&src.dir==WEST||Ts.x==src.x-1&&src.dir==NORTHWEST||Ts.x==src.x-1&&src.dir==SOUTHWEST||Ts.y==src.y-1&&src.dir==SOUTH||Ts.y==src.y+1&&src.dir==NORTH)
					var/obj/Jutsu/Elemental/Suiton/Soap_Bubbles/T=new();T.Owner=src;T.Bubble_Type=src.Bubble_Type
					src.Soap_Bubble_Collection+=T
					T.loc=Ts;walk(T,src.dir)
		else if(BubbleForm=="")
			while(A>0)
				for(var/turf/Ts in oview(1,src))
					if(Ts.x==src.x+1&&src.dir==EAST||Ts.x==src.x+1&&src.dir==SOUTHEAST||Ts.x==src.x+1&&src.dir==NORTHEAST||Ts.x==src.x-1&&src.dir==WEST||Ts.x==src.x-1&&src.dir==NORTHWEST||Ts.x==src.x-1&&src.dir==SOUTHWEST||Ts.y==src.y-1&&src.dir==SOUTH||Ts.y==src.y+1&&src.dir==NORTH)
						var/obj/Jutsu/Elemental/Suiton/Soap_Bubbles/T=new();T.Owner=src;T.Bubble_Type=src.Bubble_Type
						src.Soap_Bubble_Collection+=T
						T.loc=Ts
						A--
				sleep(4)
			src.icon_state=""

	Bubble_Dome()
		var/CanDoIt=0
		if(src.LeftHandSheathe)
			var/obj/Inventory/Weapons/A=src.WeaponInLeftHand
			if(A.HowItAttacks=="Bubble Blows")
				CanDoIt=1
		if(src.RightHandSheathe)
			var/obj/Inventory/Weapons/A=src.WeaponInRightHand
			if(A.HowItAttacks=="Bubble Blows")
				CanDoIt=1
		if(!CanDoIt)
			src<<"You need to equip and unsheathe a Bubble Blower!";return
		if(src.PlayMusicMode!=""||src.icon_state=="Katon"||src.icon_state=="swimming"||src.icon_state=="Controlling"||src.SoundSpinningKick||src.knockedout||src.buyou||src.Mogu||src.FuuinjutsuHandseal||src.CastingGenjutsu||src.Status=="Asleep"||src.intank||src.Guarding||src.DoingHandseals||src.doingG||src.inso||src.Kaiten||src.sphere||src.ingat||src.firing||src.FrozenBind!=""&&src.FrozenBind!="Spider Web"&&src.FrozenBind!="Syrup"||src.doingG||src.Chidorion||src.Rasenganon)
			return
		src.ChakraDrain(5000)
		src.icon_state="Katon"
		spawn(30)
			src.icon_state=""
		for(var/obj/Jutsu/Elemental/Suiton/Soap_Bubbles/Da in src.loc)
			if(Da.Bubble_Dome&&Da.Owner==src)
				del(Da)

		var/obj/Jutsu/Elemental/Suiton/Soap_Bubbles/A=new();A.Bubble_Dome=1;A.loc=src.loc;A.Owner=src;A.Bubble_Type=src.Bubble_Type

	Soap_Bubble_Release()
		src.ChakraDrain(5000)
		if(src.PlayMusicMode!=""||src.icon_state=="Katon"||src.icon_state=="swimming"||src.icon_state=="Controlling"||src.SoundSpinningKick||src.knockedout||src.buyou||src.Mogu||src.FuuinjutsuHandseal||src.CastingGenjutsu||src.Status=="Asleep"||src.intank||src.Guarding||src.DoingHandseals||src.doingG||src.inso||src.Kaiten||src.sphere||src.ingat||src.firing||src.FrozenBind!=""&&src.FrozenBind!="Spider Web"&&src.FrozenBind!="Syrup"||src.doingG||src.Chidorion||src.Rasenganon)
			return
		for(var/obj/Jutsu/Elemental/Suiton/Soap_Bubbles/A in src.Soap_Bubble_Collection)
			if(src.target)
				var/mob/M=src.target
				walk_towards(A,M.loc)
			else
				walk(A,src.dir)

