mob/var/tmp
	ChidoriCharge=0
	ChargingRaikyuu=0
	Chidorion=0
	Raikirion=0
	ChidoriD=0
	InEisou=0
obj/Jutsu/Elemental/Raiton
	ChidoriNagashi
		icon_state = "Nagashi"
		layer = MOB_LAYER+1
		density=0
		var/Capacity=10
		var/Offensive=0
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					for(var/obj/Jutsu/Elemental/Doton/Z in src.loc)
						if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
						else del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in src.loc)
						if(!Z.Electrocuted)
							Z.Electrocuted=1
							var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
						if(M.Mogu)
							if(!src.Offensive)
								return
						if(M!=O)
							//M.Stun+=10
							var/Damage=src.Capacity
							if(Damage>50+O.Chidori_Stream_Potency)
								Damage=50+O.Chidori_Stream_Potency
							if(M.RaiArmor)
								if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>Damage)
									view(M)<<"[M]'s armor absorbed the shock!";del(src)
								else
									var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
									if((Damage-resistance)<0) resistance=(Damage-1)
									Damage-=resistance
							M.DamageProc(Damage,"Health",O)
							spawn() M.HitBack(1,(M.dir-4))
			spawn(25)
				del(src)
	RaikiriWolf
		icon_state="Wolf"
		layer = MOB_LAYER+1
		Move_Delay=0
		glide_size=8
		density=1
		var/Capacity=0
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					for(var/obj/Jutsu/Elemental/Doton/Z in src.loc)
						del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in src.loc)
						if(!Z.Electrocuted)
							Z.Electrocuted=1
							var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner

			spawn(50)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				var/damage=src.Capacity;damage=round((damage)*((O.Vibration_Chakra*0.02)+0.8))

				if(M.RaiArmor)
					if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
						view(M)<<"[M]'s armor absorbed the shock!";del(src)
					else
						var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
						if((damage-resistance)<0) resistance=(damage-1)
						damage-=resistance
				M.DamageProc(damage,"Health",O)
				if(prob(50))
					M.Stun+=20
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				var/obj/ZZ=A
				if(istype(ZZ,/obj/Jutsu/Elemental/Doton/))
					var/obj/Jutsu/Elemental/Doton/ZAC=ZZ
					if((ZAC.JutsuLevel/2)>=src.JutsuLevel)
						del(src)
					else
						del(ZAC)
				if(istype(ZZ,/obj/Jutsu/Elemental/Suiton/))
					var/obj/Jutsu/Elemental/Suiton/ZAC=ZZ
					if(!ZAC.Electrocuted)
						ZAC.Electrocuted=1
						var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/K=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/B=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/C=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner

		Del()
			for(var/turf/T in oview(1,src))
				var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=T;AA.Owner=src.Owner;AA.Capacity=src.Capacity
			..()
	ChidoriSenbon
		icon_state = "ChidoriSenbon"
		density = 1
		layer=MOB_LAYER+1
		var/Capacity=10
		New()
			src.pixel_x+=rand(8,16)
			src.pixel_y+=rand(8,16)
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					for(var/obj/Jutsu/Elemental/Fuuton/Z in oview(1,src))
						del(src)
					for(var/obj/Jutsu/Elemental/Doton/Z in oview(1,src))
						del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
						if(!Z.Electrocuted)
							Z.Electrocuted=1
							var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner

			spawn(50)
				del(src)
		Bump(A)
			..()
			if(istype(A,/obj/Jutsu/Elemental/Raiton/ChidoriSenbon/))
				var/obj/Jutsu/Elemental/Raiton/ChidoriSenbon/AC=A
				src.loc=AC.loc
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				var/damage=src.Capacity/2
				if(damage<10) damage=10
				if(damage>50) damage=50

				damage=round((damage)*((O.Vibration_Chakra*0.02)+0.8))


				if(M.RaiArmor)
					if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
						view(M)<<"[M]'s armor absorbed the shock!";del(src)
					else
						var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
						if((damage-resistance)<0) resistance=(damage-1)
						damage-=resistance

				M.DamageProc(damage,"Health",O)

				if(damage>25)
					spawn() M.Bloody()
					M.SoundEngine('SFX/Slice.wav',100)

				M.Stun+=round((damage/100)*2)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				var/obj/ZZ=A
				if(istype(ZZ,/obj/Jutsu/Elemental/Doton/))
					var/obj/Jutsu/Elemental/Doton/ZAC=ZZ
					if((ZAC.JutsuLevel/2)>=src.JutsuLevel)
						del(src)
					else
						del(ZAC)
				if(istype(ZZ,/obj/Jutsu/Elemental/Suiton/))
					var/obj/Jutsu/Elemental/Suiton/ZAC=ZZ
					if(!ZAC.Electrocuted)
						ZAC.Electrocuted=1
						var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/K=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/B=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/C=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner

	EisouTrail
		icon_state="GianTrail"
		density=1
		var/Capacity=100
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					for(var/obj/Jutsu/Elemental/Doton/Z in src.loc)
						if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
						else del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in src.loc)
						if(!Z.Electrocuted)
							Z.Electrocuted=1
							var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner

			spawn(100)
				del(src)
	EisouHead
		icon_state = "GianHead"
		density = 1
		layer=MOB_LAYER+1
		var/Capacity=100
		var/MainHead=0
		proc
			Execute()
				var/mob/O=src.Owner
				if(src.Capacity<200)
					O<<"Your Chidori Spear doesn't have enough energy put into it!";return
				src.MainHead=0
				walk(src,0)
				var/obj/Jutsu/Elemental/Raiton/EisouHead/A=new();A.Owner=O;A.JutsuLevel=O.Capacity;A.Capacity=O.ChidoriD/2;A.layer=MOB_LAYER+1
				var/obj/Jutsu/Elemental/Raiton/EisouHead/B=new();B.Owner=O;B.JutsuLevel=O.Capacity;B.Capacity=O.ChidoriD/2;B.layer=MOB_LAYER+1
				var/obj/Jutsu/Elemental/Raiton/EisouHead/C=new();C.Owner=O;C.JutsuLevel=O.Capacity;C.Capacity=O.ChidoriD/2;C.layer=MOB_LAYER+1
				var/obj/Jutsu/Elemental/Raiton/EisouHead/D=new();D.Owner=O;D.JutsuLevel=O.Capacity;D.Capacity=O.ChidoriD/2;D.layer=MOB_LAYER+1
				var/obj/Jutsu/Elemental/Raiton/EisouHead/E=new();E.Owner=O;E.JutsuLevel=O.Capacity;E.Capacity=O.ChidoriD/2;E.layer=MOB_LAYER+1
				var/obj/Jutsu/Elemental/Raiton/EisouHead/F=new();F.Owner=O;F.JutsuLevel=O.Capacity;F.Capacity=O.ChidoriD/2;F.layer=MOB_LAYER+1
				var/obj/Jutsu/Elemental/Raiton/EisouHead/G=new();G.Owner=O;G.JutsuLevel=O.Capacity;G.Capacity=O.ChidoriD/2;G.layer=MOB_LAYER+1
				var/obj/Jutsu/Elemental/Raiton/EisouHead/H=new();H.Owner=O;H.JutsuLevel=O.Capacity;H.Capacity=O.ChidoriD/2;H.layer=MOB_LAYER+1
				A.loc=src.loc;B.loc=src.loc;C.loc=src.loc;D.loc=src.loc;E.loc=src.loc;F.loc=src.loc;G.loc=src.loc;H.loc=src.loc;step(A,NORTH);step(A,NORTH);step(B,SOUTH);step(B,SOUTH);step(C,WEST);step(C,WEST);step(D,EAST);step(D,EAST);step(E,NORTHEAST);step(E,NORTHEAST);step(F,NORTHWEST);step(F,NORTHWEST);step(G,SOUTHEAST);step(G,SOUTHEAST);step(H,SOUTHWEST);step(H,SOUTHWEST)
				for(var/mob/M in src.loc)
					if(!M.Mogu)
						var/damage=500;M.DamageProc(damage,"Health",O)
						spawn() M.Bloody()
						spawn() M.Bloody()
						spawn() M.Bloody()
						spawn() M.Bloody()
						spawn() src.SoundEngine('Slice.wav',100)
						spawn() src.SoundEngine('Slice.wav',100)
						spawn() src.SoundEngine('Slice.wav',100)
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					for(var/obj/Jutsu/Elemental/Doton/Z in src.loc)
						if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
						else del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in src.loc)
						if(!Z.Electrocuted)
							Z.Electrocuted=1
							var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner

			spawn(100)
				del(src)
		Move()
			var/obj/Jutsu/Elemental/Raiton/EisouTrail/L=new();L.loc=src.loc;L.dir=src.dir;L.Owner=src.Owner;L.JutsuLevel=src.JutsuLevel
			if(!src.MainHead)
				L.layer=MOB_LAYER+1
			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner

				var/damage=src.Capacity

				if(damage<300)
					damage=300

				damage=round((damage)*((O.Vibration_Chakra*0.02)+0.8))

				if(M.RaiArmor)
					if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
						view(M)<<"[M]'s armor absorbed the shock!";del(src)
					else
						var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
						if((damage-resistance)<0) resistance=(damage-1)
						damage-=resistance


				M.DamageProc(damage,"Health",O)
				spawn() M.Bloody()
				spawn() M.Bloody()
				spawn() M.Bloody()
				spawn() M.Bloody()
				spawn() src.SoundEngine('SFX/Slice.wav',100)
				spawn() src.SoundEngine('SFX/Slice.wav',100)
				spawn() src.SoundEngine('SFX/Slice.wav',100)

				src.loc=M.loc
				walk(src,0)
				var/lastin=3
				while(lastin)
					M.Stun+=10;lastin--;sleep(10)
				M.Stun=0;del(src)
			if(istype(A,/obj/))
				var/obj/ZZ=A
				if(istype(ZZ,/obj/Jutsu/Elemental/Doton/))
					var/obj/Jutsu/Elemental/Doton/ZAC=ZZ
					if((ZAC.JutsuLevel/2)>=src.JutsuLevel)
						del(src)
					else
						del(ZAC)
				if(istype(ZZ,/obj/Jutsu/Elemental/Suiton/))
					var/obj/Jutsu/Elemental/Suiton/ZAC=ZZ
					if(!ZAC.Electrocuted)
						ZAC.Electrocuted=1
						var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/K=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/B=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/C=new();var/obj/Jutsu/Elemental/Raiton/Electrocute/D=new()
						AA.loc=locate(src.x+1,src.y,src.z);K.loc=src.loc;B.loc=locate(src.x-1,src.y,src.z);C.loc=locate(src.x,src.y+1,src.z);D.loc=locate(src.x,src.y-1,src.z)
						AA.Capacity=src.Capacity/2;K.Capacity=src.Capacity/2;B.Capacity=src.Capacity/2;C.Capacity=src.Capacity/2;D.Capacity=src.Capacity/2
						AA.Owner=src.Owner;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner

mob/proc
	Chidoriz(Type)
		if(src.Raikirion)
			src<<"You're already using Raikiri!";return
		if(src.Chidorion)
			src<<"You're already using Chidori!";return
		if(src.intank|src.Kaiten|src.sphere|src.inso|src.firing)
			return
		else
			if(Type==0)
				src<<"Hold down Z to charge your Chidori!"
			else
				src<<"Hold down Z to charge your Raikiri!"
			src.ChidoriCharge=1
			if(Type==0)
				src.Chidorion=1
			else
				src.Raikirion=1
			var/A='Icons/Jutsu/Chidori.dmi';src.overlays-=A;src.overlays+=A
			while(src.Chidorion||src.Raikirion)
				src.SoundEngine('SFX/LightningSFX.wav',100)
				if(!src.ChidoriCharge)
					src.ChidoriD-=(10-src.Chidori_Charge_Control)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						src.ChidoriD=0
					if(src.ChidoriD<=0)
						src.overlays-='Icons/Jutsu/Chidori.dmi'
						if(Type==1)
							src<<"Your Raikiri ran out of energy!"
						else
							src<<"Your Chidori ran out of energy!"
						src.Chidorion=0;src.Raikirion=0
				sleep(8)
	ChidoriNagashi()
		if(src.knockedout||src.Frozen||src.Frozen2||src.FrozenBind!=""||src.Stun>0)
			return
		src.ChakraDrain(15000);src.icon_state="hands out";src.Stun=999;src.firing=1
		spawn(30)
			src.icon_state="";src.Stun=0;src.firing=0
		sleep(5)
		if(src.Floor_Stream&&src.Chidorion&&src.dir!=NORTHEAST&&src.dir!=SOUTHEAST&&src.dir!=SOUTHWEST&&src.dir!=NORTHWEST)
			src.icon_state="beastman"
			var/Number=5+src.Chidori_Stream_Range
			if(Number>11) Number=11
			for(var/turf/T in getcircle(src,Number))
				var/N;var/M
				if(src.dir==EAST||src.dir==WEST)
					N=locate(src.x,src.y-(Number+1),src.z)
					M=locate(src.x,src.y+(Number+1),src.z)
					if(src.dir==EAST&&T.x>=src.x&&!(T in getcircle(N,Number))&&!(T in getcircle(M,Number)))
						var/obj/Jutsu/Elemental/Raiton/ChidoriNagashi/A=new();A.Capacity=10;A.Offensive=1;A.loc=T;A.Owner=src;A.Capacity=src.Capacity+src.Chidori_Stream_Potency;A.JutsuLevel=src.Capacity
					if(src.dir==WEST&&T.x<=src.x&&!(T in getcircle(N,Number))&&!(T in getcircle(M,Number)))
						var/obj/Jutsu/Elemental/Raiton/ChidoriNagashi/A=new();A.Offensive=1;A.loc=T;A.Owner=src;A.Capacity=src.Capacity+src.Chidori_Stream_Potency;A.JutsuLevel=src.Capacity
				else if(src.dir==NORTH||src.dir==SOUTH)
					N=locate(src.x-(Number+1),src.y,src.z)
					M=locate(src.x+(Number+1),src.y,src.z)
					if(src.dir==NORTH&&T.y>=src.y&&!(T in getcircle(N,Number))&&!(T in getcircle(M,Number)))
						var/obj/Jutsu/Elemental/Raiton/ChidoriNagashi/A=new();A.Offensive=1;A.loc=T;A.Owner=src;A.Capacity=src.Capacity+src.Chidori_Stream_Potency;A.JutsuLevel=src.Capacity
					if(src.dir==SOUTH&&T.y<=src.y&&!(T in getcircle(N,Number))&&!(T in getcircle(M,Number)))
						var/obj/Jutsu/Elemental/Raiton/ChidoriNagashi/A=new();A.Offensive=1;A.loc=T;A.Owner=src;A.Capacity=src.Capacity+src.Chidori_Stream_Potency;A.JutsuLevel=src.Capacity
		else
			var/Ranges=(src.Chidori_Stream_Range)+1
			for(var/turf/T in oview(Ranges,src))
				var/obj/Jutsu/Elemental/Raiton/ChidoriNagashi/A=new();A.loc=T;A.Owner=src;A.JutsuLevel=src.Capacity
	ChidoriSenbon()
		if(src.firing||src.knockedout)
			return
		else
			flick("throwL",src)
			src.overlays-='Icons/Jutsu/Chidori.dmi';src.overlays+='Icons/Jutsu/Chidori.dmi'
			spawn(3)
				src.overlays-='Icons/Jutsu/Chidori.dmi'
			var/I=rand(18,24)
			while(I>0)
				var/obj/Jutsu/Elemental/Raiton/ChidoriSenbon/A=new();A.loc=src.loc;A.Owner=src;A.JutsuLevel=src.Capacity;A.Capacity=src.ChidoriD;walk(A,src.dir)
				A.pixel_x=rand(-6,28);A.pixel_y=rand(4,24)
				if(prob(25))
					A.pixel_x-=rand(2,4);A.pixel_y-=rand(2,4)
					if(prob(50))
						A.dir=turn(A.dir,45);step(A,A.dir)
					else
						A.dir=turn(A.dir,-45);step(A,A.dir)
					if(A)
						A.dir=src.dir
				I--
			src.Chidorion=0
	ChidoriEisou()
		if(src.firing)
			return
		else
			src.overlays+='Icons/Jutsu/Chidori.dmi';src.Chidorion=0;flick("Attack2",src);src<<"You're frozen while this is on. Press Z to end the jutsu early. Click X to cause the jutsu to execute!"
			var/obj/Jutsu/Elemental/Raiton/EisouHead/A=new();A.Owner=src;A.dir=src.dir;A.JutsuLevel=src.Capacity;A.Capacity=src.ChidoriD/2;A.MainHead=1
			if(src.dir==NORTH) A.loc=locate(src.x,src.y+1,src.z)
			if(src.dir==SOUTH) A.loc=locate(src.x,src.y-1,src.z)
			if(src.dir==EAST) A.loc=locate(src.x+1,src.y,src.z)
			if(src.dir==WEST) A.loc=locate(src.x-1,src.y,src.z)
			if(src.dir==NORTHEAST) A.loc=locate(src.x+1,src.y+1,src.z)
			if(src.dir==NORTHWEST) A.loc=locate(src.x-1,src.y+1,src.z)
			if(src.dir==SOUTHEAST) A.loc=locate(src.x+1,src.y-1,src.z)
			if(src.dir==SOUTHWEST) A.loc=locate(src.x-1,src.y-1,src.z)
			walk(A,src.dir);src.InEisou=1
			while(A)
				src.Frozen=1;src.icon_state="throw";sleep(1)
			src.Frozen=0;src.icon_state="running";src.InEisou=0;src.overlays-='Icons/Jutsu/Chidori.dmi'
	RaikiriWolf()
		if(!src.Raikirion)
			src<<"You need to be using Raikiri!";return
		else
			src.overlays-='Icons/Jutsu/Chidori.dmi';src.Raikirion=0;var/X=src.ChidoriD;src.ChidoriD=0;flick("Attack2",src)
			var/obj/Jutsu/Elemental/Raiton/RaikiriWolf/A=new();A.loc=src.loc;A.Owner=src;A.dir=src.dir;A.Capacity=X+rand(5,25)
			if(src.target)
				var/mob/M=src.target;var/turf/T=M.loc;walk_towards(A,T)
			else
				walk(A,src.dir)