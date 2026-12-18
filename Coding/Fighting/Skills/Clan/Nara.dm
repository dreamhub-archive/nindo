mob/var/tmp
	Shibari=0
	InKageMane=0
	caught=0
	caughtby=""
	kubi=0
	inKubi=0
	StruggleAgainstShibari=0
	StruggleAgainstKubi=0
	UsingNui=0

	usingNSS = 0
	AttackNSS = 0
mob/var/tmp/list/shadowList=new//Assgins shadow techs to this list to prevent checking the world


mob/narashadow/verb/ShadowAttack()
	set category = "Attacks"
	set name="Shadow Sewing Attack"
	src.ShadowsAttackz()
mob/proc/KubiAttack(damage,mob/attacker)
	if(src.inKubi)
		src<<output("Press space rapidly to break out!","Attack")
		while(src&&src.inKubi&&attacker.Chakra>0&&src.Vitality>0&&src.Struggle<src.StruggleAgainstKubi)
			sleep(rand(50,100))
			src.overlays-='Icons/Jutsu/Nara.dmi';src.overlays+='Icons/Jutsu/Nara.dmi';var/A=src.Max_Vitality*damage;var/B=src.Max_Stamina*damage
			if(A>100)
				A=100
			if(B>1000)
				B=1000
			src.DamageProc(A,"Health",attacker);src.DamageProc(B,"Stamina",attacker);var/R=rand(1,5)
			if(R==3) viewers(src)<<output("[src] is choked by the neckbind!")
			attacker.Chakra-=round(src.Max_Chakra*(damage/4))
		viewers(src)<<"[src] broke free of the neckbind!";src.inKubi=0;attacker.kubi=0
		src.overlays-='Icons/Jutsu/Nara.dmi';src.overlays-='Icons/Jutsu/Nara.dmi'
		for(var/obj/Nara/Shibari/S in world)
			if(S.Owner==attacker)
				del(S)



obj/proc/KageNuiStrike(mob/User,Steps,mob/M)
	step(src,src.dir);var/a=25
	while(Steps>0)
		step(src,src.dir);Steps--;sleep(1)
	while(a>0&&M)
		var/newdir=angle2dir(get_real_angle(src, M))
		step(src,newdir);a--;sleep(2)
obj/Nara
	icon='Icons/Jutsu/Nara.dmi'
	var/Owner
	var/list/CaptureList=list()
	var/list/TrailList=list()
	ShibariTrail
		density=0
		layer=2
	Shibari
		icon_state="head"
		layer=TURF_LAYER
		density=1
		var
			reach=0
			shadowreach=0
			firststep=0
		Bump(A)
			if(ismob(A))
				var/mob/O=src.Owner;var/mob/M=A
				if(M.Kaiten||M.sphere||M==O||M.knockedout)
					return
				if(M.knockedout)
					return
				src.loc=M.loc;view(M)<<output("[M] was caught by Shadow Possession!)","Attack")
				src.CaptureList+=M;M.FrozenBind="Shibari";M.caughtby="[O]"
				M.FrozenBind="Shibari";M.caughtby="[O]"

				O<<"You've captured [M], quickly tap the space bar to reduce your chakra drain and hold them in it!"
				M<<"You've been captured by [O]! Quickly tap the space bar to raise their chakra drain and struggle out!"
				M.StruggleAgainstShibari=(O.Shadow_Strength+1)*O.Control
				M.Struggle=0
				if(M.client)
					O.AwardMedal("Shadow'd")

				while(M&&M.FrozenBind=="Shibari")
					if(!O)
						del(src)
					var/ChakraDrain=(M.Physique*(M.Impenetrable+1))-(O.Control*(O.Shadow_Strength+1))
					ChakraDrain+=M.Struggle*(M.Physique/20)
					ChakraDrain-=O.Struggle*(O.Control/20)
					if(prob(O.Struggle-M.Struggle))
						M.Struggle-=O.Shadow_Strength
						if(M.Struggle<0)
							M.Struggle=0
					if(ChakraDrain<10)
						ChakraDrain=10
					if(M.Struggle>M.StruggleAgainstShibari)
						viewers(10,M)<<output("[M] broke free from Kage Shibari!","Attack")
						if(M.inKubi)
							M.inKubi=0
							M<<output("<font color=blue>You have been freed from the Neckbind!</font>","Attack")
							O<<output("[M] has been released from the neckbind!","Attack")
						M.Struggle=0;M.StruggleAgainstShibari=0;M.FrozenBind=""
						src.CaptureList.Remove(M)
						return
					if(O.Chakra<ChakraDrain&&O.Shibari)
						del(src)
					else
						O.Chakra-=ChakraDrain
						sleep(11)
		Move()
			if(src.dir==NORTH)
				src.pixel_y=-13;src.pixel_x=0
			if(src.dir==WEST)
				src.pixel_y=0;src.pixel_x=13
			if(src.dir==EAST)
				src.pixel_y=0;src.pixel_x=-13
			if(src.dir==SOUTH)
				src.pixel_y=13;src.pixel_x=0
			src.reach+=1;var/mob/O=src.Owner
			if(!O.Shadow_Limit)
				var/ChakraLoss=50;O.Chakra-=abs(ChakraLoss)
			var/LALA=src.shadowreach
			if(src.reach>LALA)
				O<<"Your shadow can't reach any further!";del(src)

			var/prevloc=src.loc;var/prevdir=src.dir
			..()
			if(src.dir==NORTH)
				src.pixel_y=-13;src.pixel_x=0
			if(src.dir==WEST)
				src.pixel_y=0;src.pixel_x=13
			if(src.dir==EAST)
				src.pixel_y=0;src.pixel_x=-13
			if(src.dir==SOUTH)
				src.pixel_y=13;src.pixel_x=0
			var/obj/Nara/ShibariTrail/A=new(prevloc);A.icon='Icons/Jutsu/Nara.dmi';A.icon_state="trail"

			src.TrailList.Add(A)
			if(!src.firststep)
				src.firststep=1;A.icon_state="start";var/obj/Nara/ShibariTrail/B=new(prevloc);B.icon='Icons/Jutsu/Nara.dmi';B.icon_state="head";B.dir=src.dir;B.Owner=src.Owner

				src.TrailList.Add(B)
				if(B.dir==NORTH)
					B.pixel_y=11;B.pixel_x=0
				if(B.dir==WEST)
					B.pixel_y=0;B.pixel_x=-11
				if(B.dir==EAST)
					B.pixel_y=0;B.pixel_x=11
				if(B.dir==SOUTH)
					B.pixel_y=-11;B.pixel_x=0
			else
				if(prevdir==src.dir)
					A.dir=prevdir
				else if(prevdir==(turn(src.dir,180)))
					A.dir=prevdir
				else
					if(prevdir==NORTH&&src.dir==EAST)
						A.dir=NORTHEAST
					if(prevdir==EAST&&src.dir==NORTH)
						A.dir=SOUTHWEST
					if(prevdir==SOUTH&&src.dir==EAST)
						A.dir=SOUTHEAST
					if(prevdir==EAST&&src.dir==SOUTH)
						A.dir=NORTHWEST
					if(prevdir==WEST&&src.dir==NORTH)
						A.dir=SOUTHEAST
					if(prevdir==NORTH&&src.dir==WEST)
						A.dir=NORTHWEST
					if(prevdir==SOUTH&&src.dir==WEST)
						A.dir=SOUTHWEST
					if(prevdir==WEST&&src.dir==SOUTH)
						A.dir=NORTHEAST
			A.Owner=src.Owner
		Del()
			var/mob/O=src.Owner
			for(var/mob/M in src.CaptureList)
				if(M)
					M.caughtby=null
					if(M.FrozenBind=="Shibari")
						M.FrozenBind=""
					M.StruggleAgainstKubi=0
					M.StruggleAgainstShibari=0
					M<<output("<font color=white>You have been freed from the Binding technique!</font>","Attack");O<<output("[M] has been freed from the Shadow technique!","Attack")
					if(M.inKubi)
						M.inKubi=0;M<<output("<font color=white>You have been freed from the Neckbind!</font>","Attack");O<<output("[M] has been released from the neckbind!","Attack")
					src.CaptureList-=M
			if(O)
				O.Shibari=0;O.firing=0;O.client.perspective=MOB_PERSPECTIVE;O.client.eye=O;O.controlled=null;O.kubi=0
			for(var/obj/A in src.TrailList)
				del(A)
			if(O.kubi)
				for(var/mob/M in src.CaptureList)
					if(M&&M.inKubi)
						M.inKubi=0;M<<output("<font color=blue>You have been freed from the Neckbind!</font>","Attack");O<<output("[M] has been released from the neckbind!","Attack")
				O.kubi=0
			if(O.UsingNui)
				for(var/obj/Nara/KageNui/A in O.shadowList)
					if(A.Owner==O)
						del(A)
			..()
	KageNui
		icon='Icons/Jutsu/Nara.dmi'
		icon_state="nuihead"
		density=1
		var
			shadowreach=0
		New()
			..()
			spawn(150)
				del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M=A
				if(M.Kaiten||M.sphere)
					return
				if(src.Owner==M)
					src.loc=M.loc;return
				var/mob/O=src.Owner;var/damage=rand(M.Max_Vitality*0.02,M.Max_Vitality*0.05)
				M.DamageProc(damage,"Health",O);src.loc=M.loc;view(M)<<output("[M] was hit by Kage Nui!([damage])","Attack");src.loc=M.loc
				spawn() M.Bloody();viewers()<<sound('SFX/Slice.wav',0,0,1)

				spawn(50) del(src)
				if(M) M.Stun+=rand(1,2)
			if(istype(A,/turf/))
				var/turf/T=A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				var/obj/O=A
				if(O.name=="Nui"&&O.icon=='Icons/Jutsu/Nara.dmi'&&O.icon_state=="nuihead")
					src.loc=O.loc
				else
					step_away(src,O)
				/*
		Move()
			var/mob/O=src.Owner
			..()
			var/prevloc=src.loc
			..()
			var/prevdir=src.dir;var/obj/Nara/Nuitrail/A=new(prevloc)
			if(prevdir==NORTH)
				A.pixel_y-=11
			if(prevdir==SOUTH)
				A.pixel_y+=11
			if(prevdir==EAST)
				A.pixel_x-=11
			if(prevdir==WEST)
				A.pixel_x+=11
			if(prevdir==NORTHEAST)
				A.pixel_y-=11;A.pixel_x-=11
			if(prevdir==NORTHWEST)
				A.pixel_y-=11;A.pixel_x+=11
			if(prevdir==SOUTHEAST)
				A.pixel_y+=11;A.pixel_x-=11
			if(prevdir==SOUTHWEST)
				A.pixel_y+=11;A.pixel_x+=11
			A.dir=prevdir;A.Owner=O*/
		Move()
			var/prevdir=src.dir
			var/obj/Nara/Nuitrail/A = new()
			A.loc=src.loc
			A.pixel_x=src.pixel_x;A.pixel_y=src.pixel_y
			A.Owner=src.Owner
			src.TrailList.Add(A)
			..()
			if(prevdir==src.dir)
				A.dir=prevdir
				if(src.dir==NORTHEAST||src.dir==NORTHWEST||src.dir==SOUTHWEST||src.dir==SOUTHEAST)
					var/obj/Nara/Nuitrail/B = new()
					src.TrailList.Add(B)
					B.loc=A.loc;B.dir=A.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					if(B.dir==NORTHEAST){B.pixel_x+=16;B.pixel_y+=16}
					if(B.dir==NORTHWEST){B.pixel_x+=(-16);B.pixel_y+=16}
					if(B.dir==SOUTHEAST){B.pixel_x+=16;B.pixel_y+=(-16)}
					if(B.dir==SOUTHWEST){B.pixel_x+=(-16);B.pixel_y+=(-16)}
			else if(prevdir==(turn(src.dir,180)))
				A.dir=prevdir
			else
				//Cardinal to Cardinal
				if(prevdir==NORTH&&src.dir==EAST)
					A.dir=EAST;A.icon_state="turn"
				if(prevdir==EAST&&src.dir==NORTH)
					A.dir=NORTH;A.icon_state="turn"
				if(prevdir==SOUTH&&src.dir==EAST)
					A.dir=SOUTH;A.icon_state="turn"
				if(prevdir==EAST&&src.dir==SOUTH)
					A.dir=WEST;A.icon_state="turn"
				if(prevdir==WEST&&src.dir==NORTH)
					A.dir=SOUTH;A.icon_state="turn"
				if(prevdir==NORTH&&src.dir==WEST)
					A.dir=WEST;A.icon_state="turn"
				if(prevdir==SOUTH&&src.dir==WEST)
					A.dir=NORTH;A.icon_state="turn"
				if(prevdir==WEST&&src.dir==SOUTH)
					A.dir=EAST;A.icon_state="turn"

				//Diagonal to Cardinal
				if(prevdir==NORTHEAST&&src.dir==NORTH)
					A.dir=SOUTHWEST;A.icon_state="turn"
				if(prevdir==NORTHWEST&&src.dir==NORTH)
					A.dir=SOUTHEAST;A.icon_state="turn"
				if(prevdir==SOUTHEAST&&src.dir==SOUTH)
					A.dir=NORTHWEST;A.icon_state="turn"
				if(prevdir==SOUTHWEST&&src.dir==SOUTH)
					A.dir=NORTHEAST;A.icon_state="turn"
				if(prevdir==NORTHEAST&&src.dir==EAST)
					A.dir=NORTHEAST;A.icon_state="turn 2"
				if(prevdir==NORTHWEST&&src.dir==WEST)
					A.dir=NORTHWEST;A.icon_state="turn 2"
				if(prevdir==SOUTHEAST&&src.dir==EAST)
					A.dir=SOUTHEAST;A.icon_state="turn 2"
				if(prevdir==SOUTHWEST&&src.dir==WEST)
					A.dir=SOUTHWEST;A.icon_state="turn 2"

				//Cardinal to Diagonal
				if(prevdir==NORTH&&src.dir==NORTHEAST)
					A.dir=NORTHEAST;A.icon_state="turn"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=16;B.pixel_y+=16
				if(prevdir==NORTH&&src.dir==NORTHWEST)
					A.dir=NORTHWEST;A.icon_state="turn"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=-16;B.pixel_y+=16
				if(prevdir==SOUTH&&src.dir==SOUTHEAST)
					A.dir=SOUTHEAST;A.icon_state="turn"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=16;B.pixel_y+=-16
				if(prevdir==SOUTH&&src.dir==SOUTHWEST)
					A.dir=SOUTHWEST;A.icon_state="turn"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=-16;B.pixel_y+=-16
				if(prevdir==EAST&&src.dir==NORTHEAST)
					A.dir=SOUTHWEST;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=16;B.pixel_y+=16
				if(prevdir==WEST&&src.dir==NORTHWEST)
					A.dir=SOUTHEAST;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=-16;B.pixel_y+=16
				if(prevdir==EAST&&src.dir==SOUTHEAST)
					A.dir=NORTHWEST;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=16;B.pixel_y+=-16
				if(prevdir==WEST&&src.dir==SOUTHWEST)
					A.dir=NORTHEAST;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=-16;B.pixel_y+=-16

				//Diagonal to Diagonal
				if(prevdir==NORTHWEST&&src.dir==NORTHEAST)
					A.dir=SOUTH;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=16;B.pixel_y+=16
				if(prevdir==NORTHEAST&&src.dir==NORTHWEST)
					A.dir=NORTH;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=-16;B.pixel_y+=16
				if(prevdir==SOUTHEAST&&src.dir==SOUTHWEST)
					A.dir=NORTH;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=-16;B.pixel_y+=-16
				if(prevdir==SOUTHWEST&&src.dir==SOUTHEAST)
					A.dir=SOUTH;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=16;B.pixel_y+=-16
				if(prevdir==NORTHEAST&&src.dir==SOUTHEAST)
					A.dir=WEST;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x+=16;B.pixel_y+=-16
				if(prevdir==NORTHWEST&&src.dir==SOUTHWEST)
					A.dir=WEST;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=-16;B.pixel_y+=-16
				if(prevdir==SOUTHEAST&&src.dir==NORTHEAST)
					A.dir=EAST;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=16;B.pixel_y+=16
				if(prevdir==SOUTHWEST&&src.dir==NORTHWEST)
					A.dir=EAST;A.icon_state="turn 2"
					var/obj/Nara/Nuitrail/B = new()
					B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					B.pixel_x+=-16;B.pixel_y+=16

				//Extra Sharp Turns
				if(prevdir==SOUTH&&src.dir==NORTHEAST)
					A.dir=SOUTH;A.icon_state="turn 3"
					//var/obj/Nara/Nuitrail/B = new()
					//B.loc=A.loc;B.dir=src.dir;B.icon_state="fillin"
					//B.pixel_x=src.pixel_x;B.pixel_y=src.pixel_y
					//B.pixel_x+=-16;B.pixel_y+=16
				if(prevdir==SOUTH&&src.dir==NORTHWEST)
					A.dir=NORTH;A.icon_state="turn 3"
				if(prevdir==NORTH&&src.dir==SOUTHEAST)
					A.dir=SOUTHEAST;A.icon_state="turn 3"
				if(prevdir==NORTH&&src.dir==SOUTHWEST)
					A.dir=SOUTHWEST;A.icon_state="turn 3"
				if(prevdir==WEST&&src.dir==NORTHEAST)
					A.dir=NORTHEAST;A.icon_state="turn 3"
				if(prevdir==WEST&&src.dir==SOUTHEAST)
					A.dir=EAST;A.icon_state="turn 3"
				if(prevdir==EAST&&src.dir==NORTHWEST)
					A.dir=NORTHWEST;A.icon_state="turn 3"
				if(prevdir==EAST&&src.dir==SOUTHWEST)
					A.dir=WEST;A.icon_state="turn 3"
		Del()
			for(var/obj/Nara/Nuitrail/A in src.TrailList)
				del(A)
			..()

obj/Nara/Nuitrail
	icon='Icons/Jutsu/Nara.dmi'
	density=0
	icon_state="straight"
	New()
		..()
		spawn(150)
			del(src)
mob/proc
	kageshibari()
		if(src&&usr.Shibari)
			src<<"You retract your shadows."
			for(var/obj/Nara/Shibari/K in src.shadowList)
				if(K.Owner==src)
					del(K)
			for(var/obj/Nara/KageNui/A in src.shadowList)
				if(A.Owner==src)
					del(A)
			src.Shibari=0;
		else
			src.Handseals(1)
			if(src.HandsSlipped) return
			var/obj/Nara/Shibari/K=new();K.Owner=src;K.loc=src.loc;src.Shibari=1;src.controlled=K;src.firing=1;src.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE;src.client.eye=K
			src.shadowList.Add(K)
			if(src.Shadow_Extension)
				K.shadowreach=10+(src.Shadow_Reach*2)
			else
				K.shadowreach=10+src.Shadow_Reach
			src.icon_state="handseal"
			while(src.Shibari)
				if(src.icon_state!="handseal")
					del(K)
				if(src.Status=="Asleep"||src.knockedout)
					del(K)
				sleep(10)
			if(src.icon_state=="handseal")
				src.icon_state=""
	KageKubiShibaru()
		if(src.kubi)
			for(var/mob/M in world)
				if(M.inKubi&&M.caughtby=="[src]")
					M.inKubi=0;M<<output("<font color=blue>You have been freed from the Neckbind!</font>","Attack");src<<output("[M] has been released from the neckbind!","Attack")
			for(var/obj/Nara/Shibari/S in src.shadowList)
				if(S.Owner==usr)
					del(S)
			src.kubi=0;return
		if(!src.Shibari)
			src<<"You need to be in Shadow Possession to use this!";return
		else
			src.kubi=1
			for(var/mob/M in range(10,usr))
				spawn(1)
					if(!M.knockedout&&M.FrozenBind=="Shibari"&&M.caughtby=="[src]")
						M.inKubi=1;M.StruggleAgainstKubi=rand(25,50)+rand(src.Shadow_Strength*3,src.Shadow_Strength*4);M.Struggle=0;M<<output("<font color=blue>You are being choked by [src]'s shadow bind!</font>","Attack");src<<output("[M] has been caught in the neckbind!","Attack");var/D=(src.Shadow_Strength+1)*0.01;M.KubiAttack(D,src)
	KageNuiI()
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		if(!src.Shibari)
			src<<"You need to be in Kage Shibari to use this!";return
		else
			if(prob(10)&&!src.Rapid_Shadows)
				src.PPasives_Add("Clans/Nara/Rapid_Shadows")
			src.Frozen=1;var/Shadows=1+src.Rapid_Shadows
			var/obj/Shib
			for(var/obj/Nara/Shibari/Q in src.shadowList)
				if(Q.Owner==usr)
					Shib=Q;break
			var/SDir = usr.dir
			while(Shadows>0)
				src.icon_state="handseal";src.Frozen=1;src.UsingNui=1;src.ChakraDrain(45000);var/obj/Nara/KageNui/A=new();A.Owner=src;A.shadowreach=10+src.Shadow_Reach;A.loc=Shib.loc
				src.shadowList.Add(A)
				if(Shadows==1)
					A.dir=SDir;var/s = get_dist(A,M);s-=3
					if(s<=0) s=1
					spawn(1) A.KageNuiStrike(usr,s,M)
				if(Shadows==2)
					var/c = (45);A.dir = turn(SDir,c);var/s = get_dist(A,M);s-=3
					if(s<=0) s=1
					spawn(1) A.KageNuiStrike(usr,s,M)
				if(Shadows==3)
					var/c = (-45);A.dir = turn(SDir,c);var/s = get_dist(A,M);s-=3
					if(s<=0) s=1
					spawn(1) A.KageNuiStrike(usr,s,M)
				if(Shadows==4)
					var/c = (90);A.dir = turn(SDir,c);var/s = get_dist(A,M);s-=3
					if(s<=0) s=1
					spawn(1) A.KageNuiStrike(usr,s,M)
				if(Shadows==5)
					var/c = (-90);A.dir = turn(SDir,c);var/s = get_dist(A,M);s-=3
					if(s<=0) s=1
					spawn(1) A.KageNuiStrike(usr,s,M)
				Shadows--
			spawn(90)
				Shadows=0;src.Frozen=0;src.icon_state="";src.UsingNui=0
				for(var/obj/Nara/KageNui/A in src.shadowList)
					if(A.Owner==src)
						del(A)
	KageHara()
		if(src.usingNSS)
			if(!src.Shibari)
				src.firing=0;src.Frozen2=0
			src.underlays-='Icons/Jutsu/ShadowS.dmi';src.usingNSS=0;src.AttackNSS=0;src<<"You release your shadow control.";src.icon_state=""
			for(var/obj/narashadow/N in oview(1))
				del(N)
			src.verbs-=new/mob/narashadow/verb/ShadowAttack()
			return
		if(src.firing&&!src.Shibari)
			return
		if(!src.usingNSS)
			src.Frozen2=1;src.firing=1;src.icon_state="handseal";src.underlays+='Icons/Jutsu/ShadowS.dmi';src.verbs+=new /mob/narashadow/verb/ShadowAttack;src.usingNSS=1;var/ChakraDrain=rand(5,10)
			while(src.usingNSS)
				src.Chakra-=ChakraDrain
				if(src.Chakra<ChakraDrain)
					src.Frozen2=0;src.firing=0;src.underlays-='Icons/Jutsu/ShadowS.dmi';src.usingNSS=0;src.AttackNSS=0;src.verbs-=new /mob/narashadow/verb/ShadowAttack;return
				else
					sleep(10)
	ShadowsAttackz()
		if(src.AttackNSS==0)
			var/obj/narashadow/North/N=new();var/obj/narashadow/South/S=new();var/obj/narashadow/West/W=new();var/obj/narashadow/East/E=new();var/obj/narashadow/NorthWest/NW=new();var/obj/narashadow/NorthEast/NE=new();var/obj/narashadow/SouthWest/SW=new();var/obj/narashadow/SouthEast/SE=new();N.loc=locate(src.x,src.y+1,src.z);N.dir=NORTH;S.loc=locate(src.x,src.y-1,src.z);S.dir=SOUTH;W.loc=locate(src.x-1,src.y,src.z);W.dir=WEST;E.loc=locate(src.x+1,src.y,src.z);E.dir=EAST;NW.loc=locate(src.x-1,src.y+1,src.z);NW.dir=NORTHWEST;NE.loc=locate(src.x+1,src.y+1,src.z);NE.dir=NORTHEAST;SW.loc=locate(src.x-1,src.y-1,src.z);SW.dir=SOUTHWEST;SE.loc=locate(src.x+1,src.y-1,src.z);SE.dir=SOUTHEAST;N.Owner=src;S.Owner=src;W.Owner=src;E.Owner=src;NE.Owner=src;NW.Owner=src;SE.Owner=src;SW.Owner=src;src.usingS=1;src.Chakra-=50;sleep(10);del(N);del(S);del(W);del(E);del(NW);del(SE);del(SW);del(NE);sleep(80);src.usingS=0
		else
			for(var/obj/narashadow/N in oview(3))
				if(N.Owner==src)
					del(N)
			sleep(35);src.usingS=0
obj/narashadow
	icon='Icons/Jutsu/ShadowS.dmi'
	icon_state="attack"
	var
		Owner
	New()
		..()
		spawn()
			for(var/mob/M in src.loc)
				var/mob/O=src.Owner
				if(M==O||M.ingat|M.intank|M.Kaiten|M.sphere)
					return
				var/damage=rand(M.Max_Vitality*0.04,M.Max_Vitality*0.07);M.SoundEngine('SFX/Slice.wav',10);M.DamageProc(damage,"Health",O)
				spawn()
					M.Bloody();M.Bloody();M.Bloody()
		spawn(30)
			del(src)
	North icon_state="n"
	South icon_state="s"
	West icon_state="w"
	East icon_state="e"
	SouthWest icon_state="sw"
	SouthEast icon_state="se"
	NorthWest icon_state="nw"
	NorthEast icon_state="ne"