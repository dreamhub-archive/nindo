mob/proc/FuumaTeleport()
	src.Handseals(15)
	if(src.FrozenBind!=""|src.Frozen|src.Stun>0)
		src<<"You can not use it right now!";return
	else if(src.Chakra<src.Max_Chakra)
		src<<"You'll need a full Chakra to perform a reverse Summoning!"
		return
	else
		src.Chakra-=src.Max_Chakra
		src.icon_state="rest";src<<"You begin to concentrate. Stay within meditation for 1 minute."
		sleep(600)
		if(src.icon_state=="rest")
			var/obj/Effects/SmokeCloud/S=new();var/obj/Effects/SmokeCloud/A=new()
			S.loc=locate(src.x,src.y,src.z);sleep(1)
			src.loc=locate(21,35,10);A.loc=locate(src.x,src.y,src.z)
			src.icon_state="";src<<"Jutsu completed!";return
		else
			src<<"The jutsu has failed."

/*
mob/proc/Ikusenhariz()
	if(src.firing|src.Kaiten|src.sphere)
		return
	else
		src.ChakraDrain(20000)
		var/Number=0;var/Number2=1;var/Number3=src.SenbonMastery/10
		//Number is Number of Senbon, Number2 is range.
		src.Handseals(10-src.HandsealSpeed)
		if(src.HandsSlipped) return
		for(var/obj/WEAPONS/Senbon/S in src.contents)
			Number=S.ammount
		if(Number<4)
			src<<"You need at least 4 senbon to preform this jutsu.";return
		if(Number>25)
			Number=25
		if(sqrt(Number)>1)
			Number2=round(sqrt(Number))
		if(Number3>10)
			Number3=10
//		if(prob(50))
//			view()<<"<font color=silver><b><font face=verdana>[src]: <FONT SIZE=+1><FONT COLOR=#1e90ff>Ikusenhari No Hageshii Tosshin</FONT>!!"
		src<<"You throw [Number] senbon into the sky..";oview(Number2,src)<<"[src] throws [Number] senbon into the sky.."
		for(var/obj/WEAPONS/Senbon/O in src.contents)
			O.ammount-=Number
			if(O.ammount<=0)
				if(src.WeaponInLeftHand==O)
					src.WeaponInLeftHand=""
				if(src.WeaponInRightHand==O)
					src.WeaponInRightHand=""
				del(O)
			else
				O.name="Senbon ([O.ammount])"
		for(var/turf/T in oview(Number2,src))
			var/obj/Jutsu/FallenNeedles/K = new()
			K.loc=T;K.dir=SOUTH;K.Percision=src.Percision;K.Move_Delay=1;K.number=Number3
			K.Owner=src

obj/Jutsu/FallenNeedles
	name = "Senbon"
	icon='Senbon Umbrella.dmi'
	icon_state="needle"
	density=1
	var/number=1
	New()
		..()
		spawn()
			while(src)
				view(src)<<sound('Throw.wav',0);for(var/mob/M in src.loc)
					if(M.sphere)
						return
					if(M.Ghit<=0)
						var/mob/O = src.Owner;var/damage=M.maxhealth*0.02;if(prob(src.Percision*3))
							damage=damage*2
							M.DamageProc(damage,"Health",O)
						else
							M.DamageProc(damage,"Health",O)
						view(M) << "[M] was hit by [O]'s Senbon for [damage] damage!!";viewers()<<sound('SFX/Slice.wav',0)
						M.DamageProc(damage,"Health",O)
						M.Bloody()
						M.StunAdd(1)
						spawn()
							M.Ghit=5;M.GHitDrain();M.Death(src.Owner)
				sleep(1)
		spawn(3)
			while(number>0)
				var/obj/Weapons/K = new /obj/Weapons
				var/random=rand(1,2)
				if(random==1)
					K.icon_state = "fallenneedle";K.pixel_x=rand(-4,36);K.pixel_y=rand(-4,36)
				else if(random==2)
					K.icon_state = "fallenneedle2"
				K.loc=src.loc
				sleep(1)
				number--
			del(src)*/