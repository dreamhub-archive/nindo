mob/var/tmp
	KujakuMyouhouon=0


mob/KujakuMyouhou
	icon='Icons/Jutsu/Star.dmi'
	KujakuHead
		icon='Icons/Jutsu/KujakuHead.dmi'
		density=1
		Vitality=10000000000000000000000000000
		layer=MOB_LAYER+999
		Sprinting=0
		Move()
			var/mob/O=src.Owner
			if(O)
				var/ChakraLoss=(O.Max_Chakra*0.001);O.Chakra-=ChakraLoss
			..()
		Bump(A)
			if(ismob(A))
				var/mob/M=A
				var/mob/O = src.Owner
				if(!src.firing)
					var/damage=src.Physique
					M.DamageProc(damage,"Stamina",O)
					view(M)<<output("[M] took [damage] damage from the chakra beast!!!","Attack")
					if(O.Predatation_Chakra)
						M.Chakra-=rand(50,200)
					src.loc=M.loc
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					return 0
			if(istype(A,/obj/))
				return 0
obj/Jutsu/KujakuMyohou
	icon='Icons/Jutsu/Star.dmi'
	Star
		icon_state="Mastered"
		density=1
		New()
			..()
			spawn(10)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/mob/O=src.Owner;var/damage=O.Max_Chakra*0.1
				spawn()	view(M)<<sound('SFX/Slice.wav',0);M.Bloody();M.Bloody();M.Bloody()
				M.DamageProc(damage,"Health",O)
				if(O.Predatation_Chakra)
					M.Chakra-=rand(50,200)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	Feathers
		icon_state="Feather"
		density=1
		New()
			src.pixel_x+=rand(10,14)
			src.pixel_y+=rand(10,14)
			..()
			spawn(5)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/mob/O=src.Owner;var/damage=O.Max_Chakra*0.01
				M.DamageProc(damage,"Stamina",O);M.HitBack(1,src.dir)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	Bind
		icon_state="Small"
		density=0
		layer=MOB_LAYER+1
		New()
			..()
			spawn()
				while(src)
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
						if(M==O)
							return
						if(M.Stun>20)
							M.Stun=20
						M.Stun+=20
					sleep(5)
			spawn(65)
				del(src)
	Wall
		icon_state="Block"
		density=1
		layer=MOB_LAYER+1
		New()
			..()
			spawn(450)
				del(src)
mob/proc
	Morning_Peacock()
		if(!src.KujakuMyouhouon)
			src.Frozen=1;src.KujakuMyouhouon=1;src.icon_state="handseal"
			view()<<"[src] releases a pink aura from their body!"
			src.underlays += 'Icons/Jutsu/Kujaku.dmi'
			var/mob/KujakuMyouhou/KujakuHead/P=new();P.loc=locate(src.x,src.y+1,src.z)
			P.dir=src.dir;P.Owner=src
			src.controlled=P
			P.Physique=25
			var/Text="First"
			if(src.Form_Two_Peacock_Beast)
				Text="Second";P.Physique=75
			if(src.Form_Three_Peacock_Beast)
				Text="Three";P.Physique=188
			if(src.Form_Four_Peacock_Beast)
				Text="Fourth and Final";P.Physique=250
			src<<"You release the [Text] Stage of the Mysterious Peacock technique."
		else
			src.Frozen=0;src.firing=0;src.KujakuMyouhouon=0;src.icon_state=""
			src.controlled = null
			src.client.perspective=MOB_PERSPECTIVE
			src.client.eye = usr
			for(var/mob/KujakuMyouhou/KujakuHead/P in world) if(P.Owner == usr) del(P)
			src<<"You turn off the Mysterious Peacock Method.";src.underlays -= 'Icons/Jutsu/Kujaku.dmi'
			return
	Morning_Star()
		if(src.firing||src.knockedout)
			return
		src.Chakra-=100
		var/obj/Jutsu/KujakuMyohou/Star/K=new();K.loc=src.loc;K.dir=src.dir;K.name="[src]";K.Owner=src;walk(K,src.dir)
		if(src.target)
			var/mob/M=src.target
			walk_to(K,M)
	Peacock_Feathers()
		if(src.firing||src.knockedout)
			return
		var/X=15
		if(X<10)
			X=10
		if(X>20)
			X=20
		src.Chakra-=200
		while(X)
			var/obj/Jutsu/KujakuMyohou/Feathers/F=new();F.loc=src.loc;F.dir=src.dir;F.name="[src]";F.Owner=src;walk(F,src.dir)
			if(X==5||X==10||X==15||X==20) F.dir=turn(F.dir,45);step(F,F.dir);F.dir=src.dir
			if(X==4||X==9||X==14||X==19) F.dir=turn(F.dir,-45);step(F,F.dir);F.dir=src.dir
			if(X==3||X==8||X==13||X==18) F.dir=turn(F.dir,45)
			if(X==2||X==7||X==12||X==17) F.dir = turn(F.dir,-45)
			walk(F,F.dir);X--;sleep(1)
	Star_Wall()
		if(src.firing||src.knockedout)
			return
		var/obj/Jutsu/KujakuMyohou/Wall/A=new();A.loc=locate(src.x+1,src.y,src.z);A.Owner=src
		var/obj/Jutsu/KujakuMyohou/Wall/AA=new();AA.loc=locate(src.x+1,src.y+1,src.z);AA.Owner=src
		var/obj/Jutsu/KujakuMyohou/Wall/BB=new();BB.loc=locate(src.x+1,src.y-1,src.z);BB.Owner=src
		var/obj/Jutsu/KujakuMyohou/Wall/AAA=new();AAA.loc=locate(src.x-1,src.y,src.z);AAA.Owner=src
		var/obj/Jutsu/KujakuMyohou/Wall/AAAA=new();AAAA.loc=locate(src.x-1,src.y+1,src.z);AAAA.Owner=src
		var/obj/Jutsu/KujakuMyohou/Wall/AAAAA=new();AAAAA.loc=locate(src.x-1,src.y-1,src.z);AAAAA.Owner=src
		var/obj/Jutsu/KujakuMyohou/Wall/AAAAAA=new();AAAAAA.loc=locate(src.x,src.y-1,src.z);AAAAAA.Owner=src
		var/obj/Jutsu/KujakuMyohou/Wall/AAAAAAA=new();AAAAAAA.loc=locate(src.x,src.y+1,src.z);AAAAAAA.Owner=src
	Peacock_Capture()
		if(src.firing||src.knockedout)
			return
		var/mob/M=src.target
		src.ChakraDrain(20000)
		if(M in oview(6))
			var/obj/Jutsu/KujakuMyohou/Wall/A=new();A.loc=locate(M.x+1,M.y,M.z);A.Owner=src
			var/obj/Jutsu/KujakuMyohou/Wall/AA=new();AA.loc=locate(M.x+1,M.y+1,M.z);AA.Owner=src
			var/obj/Jutsu/KujakuMyohou/Wall/BB=new();BB.loc=locate(M.x+1,M.y-1,M.z);BB.Owner=src
			var/obj/Jutsu/KujakuMyohou/Wall/AAA=new();AAA.loc=locate(M.x-1,M.y,M.z);AAA.Owner=src
			var/obj/Jutsu/KujakuMyohou/Wall/AAAA=new();AAAA.loc=locate(M.x-1,M.y+1,M.z);AAAA.Owner=src
			var/obj/Jutsu/KujakuMyohou/Wall/AAAAA=new();AAAAA.loc=locate(M.x-1,M.y-1,M.z);AAAAA.Owner=src
			var/obj/Jutsu/KujakuMyohou/Wall/AAAAAA=new();AAAAAA.loc=locate(M.x,M.y-1,M.z);AAAAAA.Owner=src
			var/obj/Jutsu/KujakuMyohou/Wall/AAAAAAA=new();AAAAAAA.loc=locate(M.x,M.y+1,M.z);AAAAAAA.Owner=src

	Star_Bind(Uses)
		if(src.firing||src.knockedout)
			return
		src.ChakraDrain(20000)
		var/obj/Jutsu/KujakuMyohou/Bind/K=new();K.loc=src.loc;K.dir=src.dir;K.name="[src]";K.Owner=src;walk(K,src.dir)
		if(src.target)
			var/mob/M=src.target
			walk_to(K,M)
