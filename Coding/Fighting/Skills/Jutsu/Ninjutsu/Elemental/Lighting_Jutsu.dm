mob/var/tmp
	RaiArmor=0
	Touei=0
	InGarou=0
	InJibashi=0

	TatsumakiOn=0

proc/Lightning(Loc,Len=4)
	var/list/Bolt=list()
	var/obj/Jutsu/Elemental/Raiton/LightningTop/Top = new(Loc) // It'll create the clouds where u indicate it
	Bolt+=Top // we need to delete the cloud too, so lets get this in for the deletion later on
	var/turf/CurrentLoc=Top.loc // This creates the bolt of lightning
	for(var/Length = 1 to Len) // Makes it go from 1 to Len which is the length of the bolt
		CurrentLoc = get_step(CurrentLoc,SOUTH)
		if(CurrentLoc)
			var/obj/Jutsu/Elemental/Raiton/LightningBolt/NewBolt = new(CurrentLoc)
			Bolt+=NewBolt
		else break
		sleep(1) // Small delay for the bolt to take its time :)
	var/obj/TmpObj = Bolt[Bolt.len] // This is to indicate the last bolt of the chain!
	CurrentLoc=TmpObj.loc
	spawn(2) for(var/obj/CheckObj in Bolt) del(CheckObj) // Then delete the bolts.
mob/proc/Shock_Effect()
	if(src.Shocked)
		return
	src.Shocked=1
	spawn(rand(4,20))
		src.Shocked=0
	src.overlays-='Icons/Jutsu/Electrocute.dmi'
	src.overlays+='Icons/Jutsu/Electrocute.dmi'
	while(src.Shocked)
		flick("hit",src)
		if(src.client&&src.Voice)
			spawn() src.Voice("Hurt")
		sleep(10)
	src.overlays-='Icons/Jutsu/Electrocute.dmi'




obj/Jutsu/Elemental/Raiton
	icon='Icons/Jutsu/RaitonTechniques.dmi'
	Element="Raiton"
	LightningTop
		layer = MOB_LAYER+100
		icon_state="cloud"
	LightningBolt
		layer = MOB_LAYER+100
		icon_state="lightning_bolt"
	Electrocute
		icon = 'Icons/Jutsu/Electrocute.dmi'
		icon_state=""
		layer=MOB_LAYER+1
		density=0
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					sleep(1)
					spawn(1)
						for(var/obj/Jutsu/Elemental/Doton/ZZ in src.loc)
							if((ZZ.JutsuLevel/2)>=src.JutsuLevel)
								del(src)
							else
								del(ZZ)
						for(var/obj/Jutsu/Elemental/Suiton/ZZ in src.loc)
							if(!ZZ.Electrocuted)
								ZZ.Electrocuted=1
								var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x,src.y,src.z);AA.Capacity=src.Capacity/2;AA.Owner=src.Owner//;K.Owner=src.Owner;B.Owner=src.Owner;C.Owner=src.Owner;D.Owner=src.Owner
					for(var/mob/M in src.loc)
						var/mob/O = src.Owner
						if(M.Mogu||M==O)
							return
						if(M.Ghit<=0)
							var/damage=round(rand(src.Capacity/8,src.Capacity/3))*((O.Vibration_Chakra*0.01)+0.8)
							if(M.RaiArmor)
								if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
									view(M)<<"[M]'s armor absorbed the shock!";del(src)
								else
									var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
									if((damage-resistance)<0) resistance=(damage-1)
									damage-=resistance
									view(M)<<output("<font color=yellow size=2>[M] has been shocked!([damage])</font>","Attack")
									M.Vitality-=damage;M.Ghit=1;M.GHitDrain();M.Death(src.Owner)
									if(prob((O.Paralyzation)-(M.DeStatic)))
										M.Shock_Effect()
			spawn(25)
				del(src)
	Shockwave
		icon_state="Lightning Cutter"
		density=1
		layer=MOB_LAYER+1
		var
			Capacity=10
		New()
			..()
			spawn(10)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.Kaiten)
					src.CreateSmoke("Light");src.loc=M.loc;del(src);return
				var/damage=O.Capacity*0.055;damage=damage*((O.Vibration_Chakra*0.02)+0.8)
				if(damage>500) damage=500
				if(M.Chidorion&&M.Cut_Through_Lightning)
					var/ZZ=rand(1,3)
					if(ZZ==1) view(M)<<sound('SFX/AttackSwish1.wav',0)
					if(ZZ==2) view(M)<<sound('SFX/AttackSwish2.wav',0)
					if(ZZ==3) view(M)<<sound('SFX/AttackSwish3.wav',0)
					flick("Attack1",M)
					view(M)<<output("[M] cancels out the technique with Chidori!","Attack")
					if(M.I_Am_The_Lightning)
						M.ChidoriD=damage
						spawn(30)
							M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'

					else
						M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'
					src.CreateSmoke("Light");del(src);return
				if(M.RaiArmor)
					if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
						view(M)<<"[M]'s armor absorbed the shock!";del(src)
					else
						var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
						if((damage-resistance)<0) resistance=(damage-1)
						damage-=resistance
				M.DamageProc(damage,"Health",O);view(M)<<output("<font color=yellow size=2>[M] has been shocked!([damage])</font>","Attack")
				if(M)
					if(prob((O.Paralyzation)-(M.DeStatic)))
						M.Shock_Effect()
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
			var/mob/O=src.Owner
			for(var/turf/T in oview(1,src))
				var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.Capacity=O.Capacity/2;AA.loc=locate(T.x,T.y,T.z);AA.Owner=src.Owner
			..()
	Raikyuu
		icon_state = "Raikyuu1"
		density = 1
		layer=MOB_LAYER+1
		var
			Capacity=10
			ChargedDamage=0
		proc
			GoHaywire()
				if(src.ChargedDamage==0)
					del(src)
				walk(src,0)
				var/i=src.ChargedDamage
				if(i>10)
					i=10
				var/d=1
				while(i>0)

					var/obj/Jutsu/Elemental/Raiton/Raikyuu/A=new();A.icon_state="Raikyuu"
					A.Owner=src;A.JutsuLevel=src.Capacity;A.ChargedDamage=0;A.Capacity=src.Capacity*2
					A.dir=d
					d++
					if(d>8)
						d=1
					i--
					sleep(1)
				del(src)
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					var/mob/O=src.Owner
					if(!O.ChargingRaikyuu)
						spawn(25)
							del(src)
					if(src.ChargedDamage>5) src.icon_state="Raikyuu"
					if(src.ChargedDamage>15&&O.Super_Lightningball) src.icon_state="RaikyuuKai"
					src.SoundEngine('SFX/LightningSFX.wav',100)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.Kaiten)
					src.CreateSmoke("Light");del(src);return
				var/damage=O.Capacity*0.16+(src.ChargedDamage*2);damage=damage*((O.Vibration_Chakra*0.02)+0.8)
				if(damage>500) damage=500
				if(M.Chidorion&&M.Cut_Through_Lightning)
					var/ZZ=rand(1,3)
					if(ZZ==1) view(M)<<sound('SFX/AttackSwish1.wav',0)
					if(ZZ==2) view(M)<<sound('SFX/AttackSwish2.wav',0)
					if(ZZ==3) view(M)<<sound('SFX/AttackSwish3.wav',0)
					flick("Attack1",M)
					view(M)<<output("[M] cancels out the Raiton technique with Chidori!","Attack")
					if(M.I_Am_The_Lightning)
						M.ChidoriD=damage
						spawn(30)
							M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'

					else
						M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'
					src.CreateSmoke("Light");del(src);return
				if(M.RaiArmor)
					if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
						view(M)<<"[M]'s armor absorbed the shock!";del(src)
					else
						var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
						if((damage-resistance)<0) resistance=(damage-1)
						damage-=resistance
				M.DamageProc(damage,"Health",O);view(M)<<output("<font color=yellow size=2>[M] has been shocked!([damage])</font>","Attack")
				if(M)
					if(prob((O.Paralyzation)-(M.DeStatic)))
						M.Shock_Effect()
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
			var/mob/O=src.Owner
			for(var/turf/T in oview(1,src))
				var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.Capacity=O.Capacity/2;AA.loc=locate(T.x,T.y,T.z);AA.Owner=src.Owner
			if(src.icon_state=="RaikyuuKai")
				for(var/turf/T in oview(3,src))
					var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.Capacity=O.Capacity;AA.loc=locate(T.x,T.y,T.z);AA.Owner=src.Owner
			..()
	RairyuuTatsumaki
		icon_state = "Tatsumaki"
		density = 1
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					var/mob/O=src.Owner
					if(!O)
						del(src)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
					for(var/obj/Jutsu/Elemental/Doton/Z in oview(1,src))
						if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
						else del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
						if(!Z.Electrocuted)
							Z.Electrocuted=1
							var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner
		Move()
			..()
			var/prevloc=src.loc
			..()
			var/obj/Jutsu/Elemental/Raiton/TatsumakiTrail/A=new(prevloc);A.Owner=src.Owner;A.Capacity=src.Capacity;A.JutsuLevel=src.JutsuLevel
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten)
					src.CreateSmoke("Light");del(src);return
				var/mob/O=src.Owner
				var/damage=round(src.Capacity*3)
				damage=round((damage)*((O.Vibration_Chakra*0.02)+0.8))
				if(M.Chidorion&&M.Cut_Through_Lightning)
					var/ZZ=rand(1,3)
					if(ZZ==1) view(M)<<sound('SFX/AttackSwish1.wav',0)
					if(ZZ==2) view(M)<<sound('SFX/AttackSwish2.wav',0)
					if(ZZ==3) view(M)<<sound('SFX/AttackSwish3.wav',0)
					flick("Attack1",M)
					view(M)<<output("[M] cancels out the Raiton technique with Chidori!","Attack")
					if(M.I_Am_The_Lightning)
						M.ChidoriD=damage
						spawn(30)
							M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'

					else
						M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'
					src.CreateSmoke("Light");del(src);return
				if(M.RaiArmor)
					if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
						view(M)<<"[M]'s armor absorbed the shock!";del(src)
					else
						var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
						if((damage-resistance)<0) resistance=(damage-1)
						damage-=resistance
				M.DamageProc(damage,"Health",O)
				if(prob((O.Paralyzation)-(M.DeStatic)))
					M.Shock_Effect()
				view(M)<<output("<font color=yellow size=2>[M] was hit by Rairyuu No Tatsumaki!([(damage)])</font>","Attack")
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
			var/mob/O=src.Owner
			if(O)
				O.TatsumakiOn=0;O.firing=0
				O.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;O.client.eye=O;O.controlled=null
				if(O.Shibari)
					for(var/obj/Nara/Shibari/K in world)
						if(K.Owner==O)
							O.controlled=K
							O.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE
							O.client.eye=K
			..()
	TatsumakiTrail
		icon_state="Jibashi2"
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(1)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					spawn(1)
						for(var/obj/Jutsu/Elemental/Doton/Z in oview(1,src))
							if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
							else del(Z)
						for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
							if(!Z.Electrocuted)
								Z.Electrocuted=1
								var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
						if(M!=O)
							if(M.RaiArmor)
								return
							if(M.Mogu)
								return
							M.Stun+=rand(1,2)
							if(M.Stun>5)
								M.Stun=5
					sleep(3)
			spawn(100)
				del(src)
	Ikazuchi
		icon_state = "ikazuchi"
		density=1
		layer=MOB_LAYER+100
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
					for(var/obj/Jutsu/Elemental/Fuuton/Z in oview(1,src))
						if((Z.JutsuLevel*2)>src.JutsuLevel) del(src)
						else del(Z)
					for(var/obj/Jutsu/Elemental/Doton/Z in oview(1,src))
						if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
						else del(Z)
					for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
						if(!Z.Electrocuted)
							Z.Electrocuted=1
							var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner

			spawn(25)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten)
					src.CreateSmoke("Light");del(src);return
				var/damage = round(src.Capacity*2.4)
				var/mob/O = src.Owner
				damage=round((damage)*((O.Vibration_Chakra*0.02)+0.8))
				if(M.Chidorion&&M.Cut_Through_Lightning)
					var/ZZ=rand(1,3)
					if(ZZ==1) view(M)<<sound('SFX/AttackSwish1.wav',0)
					if(ZZ==2) view(M)<<sound('SFX/AttackSwish2.wav',0)
					if(ZZ==3) view(M)<<sound('SFX/AttackSwish3.wav',0)
					flick("Attack1",M)
					view(M)<<output("[M] cancels out the Raiton technique with Chidori!","Attack")
					if(M.I_Am_The_Lightning)
						M.ChidoriD=damage
						spawn(30)
							M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'

					else
						M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'
					src.CreateSmoke("Light");del(src);return
				if(M.RaiArmor)
					if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
						view(M)<<"[M]'s armor absorbed the shock!";del(src)
					else
						var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
						if((damage-resistance)<0) resistance=(damage-1)
						damage-=resistance
				M.DamageProc(damage,"Health",O)
				view(M)<<output("<font color=yellow size=2>[M] was hit by Ikazuchi No Kiba!([(damage)])</font>","Attack")

				M.Death(O)
				if(prob((O.Paralyzation)-(M.DeStatic)))
					M.Shock_Effect()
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
	Electro
		icon_state = "Jibashi"
		density = 0
		var/Lead=0
		var/Capacity=10
		animate_movement=SYNC_STEPS
		layer = FLY_LAYER+1
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					spawn(1)
						for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
							del(src)
						for(var/obj/Jutsu/Elemental/Fuuton/Z in oview(1,src))
							if((Z.JutsuLevel*2)>src.JutsuLevel) del(src)
							else del(Z)
						for(var/obj/Jutsu/Elemental/Doton/Z in oview(1,src))
							if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
							else del(Z)
						for(var/obj/Jutsu/Elemental/Suiton/Z in oview(1,src))
							if(!Z.Electrocuted)
								Z.Electrocuted=1
								var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner
					for(var/mob/M in src.loc)
						var/mob/O = src.Owner
						if(M==O||M.Mogu||M.RaiArmor)
							return
						if(M.Kaiten)
							src.CreateSmoke("Light");del(src);return
						if(M.Ghit<=0|!M==O)
							var/damage=round((src.Capacity*0.20)*((O.Capacity*0.02)+0.8))
							if(M.Chidorion&&M.Cut_Through_Lightning)
								var/ZZ=rand(1,3)
								if(ZZ==1) view(M)<<sound('SFX/AttackSwish1.wav',0)
								if(ZZ==2) view(M)<<sound('SFX/AttackSwish2.wav',0)
								if(ZZ==3) view(M)<<sound('SFX/AttackSwish3.wav',0)
								flick("Attack1",M)
								view(M)<<output("[M] cancels out the Raiton technique with Chidori!","Attack")
								if(M.I_Am_The_Lightning)
									M.ChidoriD=damage
									spawn(30)
										M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'

								else
									M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'
								src.CreateSmoke("Light");del(src);return
							view(M)<<output("<font color=yellow size=2>[M] has been shocked!([damage])</font>","Attack")

							if(prob((O.Paralyzation)-(M.DeStatic)))
								M.Shock_Effect()

							M.DamageProc(damage,"Health",O)
							M.Ghit=1;M.GHitDrain();M.Death(O)
					sleep(rand(5,10))
			spawn(100)
				del(src)
		Move()
			var/obj/Jutsu/Elemental/Raiton/Electro/L=new();L.loc=src.loc;L.dir=src.dir;L.Capacity=src.Capacity;L.Owner = src.Owner;L.JutsuLevel=src.JutsuLevel
			..()
	Cloud
		icon_state = "NGianHead"
		density=1
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					spawn(1)
						for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
							del(src)
						for(var/obj/Jutsu/Elemental/Doton/Z in src.loc)
							if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
							else del(Z)
						for(var/obj/Jutsu/Elemental/Suiton/Z in src.loc)
							if(!Z.Electrocuted)
								Z.Electrocuted=1
								var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner
			spawn(55)
				del(src)
		Move()
			var/obj/Jutsu/Elemental/Raiton/Cloudt/L=new();L.loc=src.loc;L.dir=src.dir;L.Capacity=src.Capacity;L.Owner=src.Owner;L.JutsuLevel=src.JutsuLevel
			var/obj/Jutsu/Elemental/Raiton/Electrocute/A=new();A.loc=locate(src.x+1,src.y,src.z);A.Capacity=src.Capacity;A.Owner=src.Owner
			var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x-1,src.,src.z);AA.Capacity=src.Capacity;AA.Owner=src.Owner
			var/obj/Jutsu/Elemental/Raiton/Electrocute/AAA=new();AAA.loc=locate(src.x,src.y+1,src.z);AAA.Capacity=src.Capacity;AAA.Owner=src.Owner
			var/obj/Jutsu/Elemental/Raiton/Electrocute/AAAA=new();AAAA.loc=locate(src.x,src.y-1,src.z);AAAA.Capacity=src.Capacity;AAAA.Owner=src.Owner
			var/obj/Jutsu/Elemental/Raiton/Electrocute/AAAAA=new();AAAAA.loc=locate(src.x+1,src.y+1,src.z);AAAAA.Capacity=src.Capacity;AAAAA.Owner=src.Owner
			var/obj/Jutsu/Elemental/Raiton/Electrocute/AAAAAA=new();AAAAAA.loc=locate(src.x+1,src.y-1,src.z);AAAAAA.Capacity=src.Capacity;AAAAAA.Owner=src.Owner
			var/obj/Jutsu/Elemental/Raiton/Electrocute/AAAAAAA=new();AAAAAAA.loc=locate(src.x-1,src.y+1,src.z);AAAAAAA.Capacity=src.Capacity;AAAAAAA.Owner=src.Owner
			var/obj/Jutsu/Elemental/Raiton/Electrocute/AAAAAAAA=new();AAAAAAAA.loc=locate(src.x-1,src.y-1,src.z);AAAAAAAA.Capacity=src.Capacity;AAAAAAAA.Owner=src.Owner

			..()
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.Kaiten)
					src.CreateSmoke("Light");del(src);return
				var/damage=round(rand(src.Capacity*8,src.Capacity*12))*((O.Vibration_Chakra*0.02)+0.8)
				if(M.Chidorion&&M.Cut_Through_Lightning)
					var/ZZ=rand(1,3)
					if(ZZ==1) view(M)<<sound('SFX/AttackSwish1.wav',0)
					if(ZZ==2) view(M)<<sound('SFX/AttackSwish2.wav',0)
					if(ZZ==3) view(M)<<sound('SFX/AttackSwish3.wav',0)
					flick("Attack1",M)
					view(M)<<output("[M] cancels out the Raiton technique with Chidori!","Attack")
					if(M.I_Am_The_Lightning)
						M.ChidoriD=damage
						spawn(30)
							M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'

					else
						M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'
					src.CreateSmoke("Light");del(src);return
				if(M.RaiArmor)
					if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
						view(M)<<"[M]'s armor absorbed the shock!";del(src)
					else
						var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
						if((damage-resistance)<0) resistance=(damage-1)
						damage-=resistance
				view(M)<<output("<font color=yellow size=2>[M] has been shocked!([damage])</font>","Attack")

				if(prob((O.Paralyzation)-(M.DeStatic)))
					M.Shock_Effect()

				M.DamageProc(damage,"Health",O)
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
			for(var/turf/T in oview(3,src))
				var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=T;AA.Owner=src.Owner
				AA.Capacity=src.Capacity*3
			for(var/turf/T in oview(2,src))
				var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=T;AA.Owner=src.Owner
				AA.Capacity=src.Capacity*2
			for(var/turf/T in oview(1,src))
				var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=T;AA.Owner=src.Owner
				AA.Capacity=src.Capacity*1.5
			..()
	Cloudt
		icon_state="NGianTrail"
		density=0
		var/Capacity=10
		Bump(atom/A)
			..()
			if(ismob(A))
				src.loc=A.loc
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/LightningSFX.wav',100)
					spawn(1)
					for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
						del(src)
						for(var/obj/Jutsu/Elemental/Fuuton/Z in src.loc)
							if((Z.JutsuLevel*2)>src.JutsuLevel) del(src)
							else del(Z)
						for(var/obj/Jutsu/Elemental/Doton/Z in src.loc)
							if((Z.JutsuLevel/2)>src.JutsuLevel) del(src)
							else del(Z)
						for(var/obj/Jutsu/Elemental/Suiton/Z in src.loc)
							if(!Z.Electrocuted)
								Z.Electrocuted=1
								var/obj/Jutsu/Elemental/Raiton/Electrocute/AA=new();AA.loc=locate(src.x+1,src.y,src.z);AA.Owner=src.Owner
					for(var/mob/M in src.loc)
						var/mob/O = src.Owner
						if(M==O)
							return
						if(M.Mogu)
							return
						if(M.Kaiten)
							src.CreateSmoke("Light");del(src);return
						if(M.Ghit<=0)
							var/damage=rand(80,100)
							damage=damage/100
							damage=round(src.Capacity*damage)*((O.Vibration_Chakra*0.02)+0.8)
							if(M.Chidorion&&M.Cut_Through_Lightning)
								var/ZZ=rand(1,3)
								if(ZZ==1) view(M)<<sound('SFX/AttackSwish1.wav',0)
								if(ZZ==2) view(M)<<sound('SFX/AttackSwish2.wav',0)
								if(ZZ==3) view(M)<<sound('SFX/AttackSwish3.wav',0)
								flick("Attack1",M)
								view(M)<<output("[M] cancels out the Raiton technique with Chidori!","Attack")
								if(M.I_Am_The_Lightning)
									M.ChidoriD=damage
									spawn(30)
										M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'

								else
									M.ChidoriD=0;M.Chidorion=0;M.overlays-='Icons/Jutsu/Chidori.dmi'
								src.CreateSmoke("Light");del(src);return
							if(M.RaiArmor)
								if((M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra)>damage)
									view(M)<<"[M]'s armor absorbed the shock!";del(src)
								else
									var/resistance=(M.Vibration_Chakra+M.Armor_Absorbtion-O.Vibration_Chakra);if(resistance<50) resistance=50
									if((damage-resistance)<0) resistance=(damage-1)
									damage-=resistance
							if(damage>300)
								damage=300
							view(M)<<output("<font color=yellow size=2>[M] has been shocked!([damage])</font>","Attack")
							M.DamageProc(damage,"Health",O)
							M.Ghit=10;M.GHitDrain();M.Death(src.Owner)
						if(prob((O.Paralyzation)-(M.DeStatic)))
							M.Shock_Effect()
			spawn(55)
				del(src)
		Move()
			var/obj/Jutsu/Elemental/Raiton/Cloudt/L=new();L.loc = src.loc;L.dir = src.dir;L.Capacity=src.Capacity;L.Owner = src.Owner;L.JutsuLevel=src.JutsuLevel
			..()
mob/proc
	Electric_Wave()
		src.ChakraDrain(10000)
		src.Handseals(25)
		if(src.HandsSlipped) return
		flick("Power",src)
		var/i=8
		while(i>0)
			spawn()
				var/obj/Jutsu/Elemental/Raiton/Shockwave/A=new();A.Owner=src;A.JutsuLevel=src.Capacity;A.Capacity=src.Capacity*4;A.loc=src.loc
				A.dir=i;walk(A,A.dir)
			i--
			sleep(1)
	IkazuchiKiba()
		src.ChakraDrain(25000)
		src.Handseals(15)
		if(src.HandsSlipped) return
		src.firing=1;src.Frozen=1;src.icon_state="Power";src.CreateCrator();src.overlays+='Icons/Jutsu/Sparks.dmi'
		spawn(5)
			src.overlays-='Icons/Jutsu/Sparks.dmi'
			src.firing=0;src.Frozen=0
			spawn(2)
				src.icon_state=""
			var/obj/Jutsu/Elemental/Raiton/Ikazuchi/A=new();A.loc=src.loc;A.Capacity=src.Capacity*rand(3,4);A.name="[src]";A.Owner=src;A.Move_Delay=0;walk(A,EAST,0);A.JutsuLevel=src.Capacity
			var/obj/Jutsu/Elemental/Raiton/Ikazuchi/B=new();B.loc=src.loc;B.Capacity=src.Capacity*rand(3,4);B.name="[src]";B.Owner=src;B.Move_Delay=0;walk(B,WEST,0);B.JutsuLevel=src.Capacity
			var/obj/Jutsu/Elemental/Raiton/Ikazuchi/C=new();C.loc=src.loc;C.Capacity=src.Capacity*rand(3,4);C.name="[src]";C.Owner=src;C.Move_Delay=0;walk(C,NORTH,0);C.JutsuLevel=src.Capacity
			var/obj/Jutsu/Elemental/Raiton/Ikazuchi/D=new();D.loc=src.loc;D.Capacity=src.Capacity*rand(3,4);D.name="[src]";D.Owner=src;D.Move_Delay=0;walk(D,SOUTH,0);D.JutsuLevel=src.Capacity
			var/obj/Jutsu/Elemental/Raiton/Ikazuchi/E=new();E.loc=src.loc;E.Capacity=src.Capacity*rand(3,4);E.name="[src]";E.Owner=src;E.Move_Delay=0;walk(E,SOUTHEAST,0);E.JutsuLevel=src.Capacity
			var/obj/Jutsu/Elemental/Raiton/Ikazuchi/F=new();F.loc=src.loc;F.Capacity=src.Capacity*rand(3,4);F.name="[src]";F.Owner=src;F.Move_Delay=0;walk(F,NORTHWEST,0);F.JutsuLevel=src.Capacity
			var/obj/Jutsu/Elemental/Raiton/Ikazuchi/G=new();G.loc=src.loc;G.Capacity=src.Capacity*rand(3,4);G.name="[src]";G.Owner=src;G.Move_Delay=0;walk(G,NORTHEAST,0);G.JutsuLevel=src.Capacity
			var/obj/Jutsu/Elemental/Raiton/Ikazuchi/H=new();H.loc=src.loc;H.Capacity=src.Capacity*rand(3,4);H.name="[src]";H.Owner=src;H.Move_Delay=0;walk(H,SOUTHWEST,0);H.JutsuLevel=src.Capacity
	Raiton_Armor(Uses)
		if(src.sphere) return
		src.ChakraDrain(5000)
		src.Handseals(25)
		if(src.HandsSlipped) return
		src.overlays-='Icons/Jutsu/RaiArmor.dmi';src.overlays+='Icons/Jutsu/RaiArmor.dmi';src.tempmix='Icons/Jutsu/ChakraAura.dmi';src.tempmix+=rgb(224,197,2)
		var/icon/Q=icon(src.tempmix);src.overlays+=Q;src.RaiArmor=2
		view()<<"[src] wraps an armor of eletricity around their body!"
		spawn()
			while(src.RaiArmor&&!src.sphere)
				src.Chakra-=60
				if(src.FrozenBind=="Sand")
					for(var/obj/Jutsu/Sand/kyuu/A in src.loc)
						del(A)
				sleep(10)


	RaigekiYoroiz(Uses)
		if(src.sphere) return
		src.ChakraDrain(5000)
		src.Handseals(25)
		if(src.HandsSlipped) return
		view()<<"[src] wraps an armor of eletricity around their body!";src.overlays-='Icons/Jutsu/RaiArmor.dmi';src.overlays+='Icons/Jutsu/RaiArmor.dmi';src.RaiArmor=1
		spawn()
			while(src.RaiArmor&&!src.sphere)
				src.Chakra-=50
				if(src.FrozenBind=="Sand")
					for(var/obj/Jutsu/Sand/kyuu/A in src.loc)
						del(A)
					for(var/obj/Jutsu/Elemental/Doton/DorouDomu/A in src.loc)
						del(A)
				sleep(10)
	Touei()
		if(src.RaiArmor)
			view()<<"[src]'s body sparkles with an electric current!";src.Touei=1
			var/obj/O=new();O.icon='Icons/Jutsu/RaitonTechniques.dmi';O.icon_state="Sparks";src.overlays+=O
			var/Time=round(20+(src.Vibration_Chakra+(src.Capacity/20)))
			if(Time>150) Time=150
			spawn(Time)
				src.Touei=0;src.overlays-=O
	Raikyuuz()
		if(src.firing||src.Kaiten||src.FrozenBind=="Shibari")
			return
		else
			src<<"You are charging up Raikyuu, keep on charging with Z and release it when you want to shoot!";src.icon_state="Power";src.ChargingRaikyuu=1
			var/obj/Jutsu/Elemental/Raiton/Raikyuu/A=new();A.loc=src.loc;A.Owner=src;A.JutsuLevel=src.Capacity
			while(src.ChargingRaikyuu)
				sleep(10)
	Pulse_Orb()
		src.ChakraDrain(25000)
		src.Handseals(10)
		if(src.HandsSlipped) return
		for(var/obj/Jutsu/Elemental/Raiton/Raikyuu/A in world)
			if(A.Owner==src&&A.icon_state=="RaikyuuKai")
				A.GoHaywire()


	Gian()
		src.ChakraDrain(75000)
		src.Handseals(15)
		if(src.HandsSlipped) return
		src.overlays-='Icons/Jutsu/RaitonTechniques.dmi';src.overlays+='Icons/Jutsu/RaitonTechniques.dmi'
		src.Frozen2=1;src.icon_state="katon"
		spawn(60)
			src.Frozen2=0;src.overlays-='Icons/Jutsu/RaitonTechniques.dmi';src.icon_state=""
		var/obj/Jutsu/Elemental/Raiton/Cloud/L=new();L.Owner=src;L.loc=src.loc;L.Capacity=src.Capacity*rand(3,4);L.dir=src.dir;step(L,L.dir);L.Move_Delay=0;walk(L,src.dir,0);L.JutsuLevel=src.Capacity



	Tatsumaki()
		src.ChakraDrain(25000)
		src.Handseals(25)
		if(src.HandsSlipped) return
		var/obj/Jutsu/Elemental/Raiton/RairyuuTatsumaki/K=new();src.TatsumakiOn=1;src.controlled=K;K.JutsuLevel=src.Capacity;K.Owner=src;K.loc=src.loc;K.Capacity=src.Capacity*rand(3,4)
	RairyuuGarou()
		if(src.InGarou)
			return
		else
			src.ChakraDrain(1000)
			src.Handseals(5)
			if(src.HandsSlipped) return
			src.Frozen=1;src.firing=1;src.icon_state="Power";src.overlays-='Icons/Jutsu/Sparks.dmi';src.overlays+='Icons/Jutsu/Sparks.dmi'
			spawn(4)
				src.overlays-='Icons/Jutsu/Sparks.dmi'
				src<<"You begin to spin!";src.InGarou=1
				src.dir=NORTH;sleep(2);src.dir=EAST;sleep(2);src.dir=SOUTH;sleep(2);src.dir=WEST;sleep(2);src.overlays-='Icons/Jutsu/Sparks.dmi';src.overlays+='Icons/Jutsu/Sparks.dmi'
				src.dir=NORTH;sleep(1);src.dir=EAST;sleep(1);src.dir=SOUTH;sleep(1);src.dir=WEST;sleep(1);src.overlays-='Icons/Jutsu/Sparks.dmi';src.Frozen=0;
				src.overlays-='Icons/Jutsu/Garou.dmi';src.overlays+='Icons/Jutsu/Garou.dmi';src.overlays-='Icons/Jutsu/Sparks.dmi';src.overlays+='Icons/Jutsu/Sparks.dmi'
				spawn(100)
					src.InGarou=0;src.firing=0;src.overlays-='Icons/Jutsu/Garou.dmi';src.overlays-='Icons/Jutsu/Sparks.dmi'
				while(src.InGarou)
					for(var/mob/M in oview(1))
						if(prob((src.Paralyzation)-(M.DeStatic)))
							M.Shock_Effect()
					sleep(10)
	Jibashi()
		src.ChakraDrain(25000)
		src.Handseals(35)
		if(src.HandsSlipped) return
		src.InJibashi=1;src.firing=1
		spawn(100)
			src.InJibashi=0;src.firing=0
		sleep(1);var/a = 3
		while(a>0)
			var/obj/Jutsu/Elemental/Raiton/Electro/K=new();K.loc=src.loc;K.JutsuLevel=src.Capacity;K.dir=src.dir
			if(a==2)
				var/d=turn(src.dir,45);K.loc=get_step(K,d)
			if(a==3)
				var/d=turn(src.dir,-45);K.loc=get_step(K,d)
			K.Capacity=src.Capacity*rand(3,4);K.Lead=1;K.Move_Delay=1;K.dir = src.dir;K.name="[src]";K.Owner=usr;a --
		var/s = 10
		while(s>0)
			for(var/obj/Jutsu/Elemental/Raiton/Electro/Q in oview(10,src))
				if(Q.Owner==usr&&Q.Lead)
					step(Q,Q.dir)
			sleep(2)
			s --


	InspirationalWave()
		src.ChakraDrain(25000)
		src.Handseals(35)
		if(src.HandsSlipped) return
	ThorsArmor()
		src.ChakraDrain(75000)
		src.Handseals(1)
		if(src.HandsSlipped) return


