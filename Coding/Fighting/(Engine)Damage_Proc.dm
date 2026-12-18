mob/var
	Attacker
mob/proc/Hit_Vitals(WhichOne,Damage)
	if(src.knockedout||src.Dead)
		return
	if(WhichOne=="Bones")
		src.Bone-=Damage
		src<<"Your bones have suffered Damage!"
		if(src.Bone<0)
			src.Bone=0
	if(WhichOne=="Organs")
		src.Organ-=Damage
		src<<"Your Organs have suffered Damage!"
		if(src.Organ<0)
			src.Organ=0
	if(WhichOne=="Blood")
		src.Blood-=Damage
		src<<"You have lost some Blood!"
		if(src.Blood<0)
			src.Blood=0


mob/proc/NewDamage(Damage,WhereItHits,mob/WhoDidIt)
	var/mob/A=WhoDidIt
	var/BeesWillAttack=0
	if(src.Attacker!="[A]"&&src.Hive_Protection)
		BeesWillAttack=1
	src.Attacker="[A]"
	if(src.Village=="Leaf"&&A.Village!="Leaf")
		A.Leaf_bounty+=rand(5,10)
	if(src.Village=="Rain"&&A.Village!="Rain")
		A.Rain_bounty+=rand(5,10)
	if(src.Village=="Rock"&&A.Village!="Rock")
		A.Rock_bounty+=rand(5,10)
	if(src.Village=="Sound"&&A.Village!="Sound")
		A.Sound_bounty+=rand(5,10)
	if(BeesWillAttack)
		var/RRE=rand(1,3)
		while(RRE>0)
			if(src.Bees<0)
				RRE=0
			var/mob/Bees/Bee/S=new();src.Bees-=1
			if(S)
				S.Vitality=50+(src.Bee_Health*20);S.Max_Stamina=50+(src.Bee_Health*20);S.Max_Vitality=S.Vitality
				S.Owner=src
				S.Physique=rand(20,50)+(src.Stinger*rand(20,50))
				S.loc=locate(src.x, src.y, src.z)
				S.pixel_x+=rand(-15,15);S.pixel_y+=rand(-15,15)
				walk_towards(S,A)
			RRE--
	if(src.ImmuneToDeath||src.FrozenBind=="Dead")
		return
	if(src.bcontrolled)
		var/mob/M=src.bcontrolled
		M.DamageProc(Damage,WhereItHits,src)
//	if(src.AOS||src.AWA)
//		src.target=A
	//if(src.KawaState)
	//	if(src.target!="")
	//		var/mob/C=src.target
	//		src.loc=locate(C.x,C.y,C.z)
	//	else
	//		src.loc=locate(A.x,A.y,A.z)
	//	return
	if(src.CastingGenjutsu)
		src.GenjutsuCanceling()
	if(src.InGenjutsu!="")
		src.GenjutsuCancelingForVictim()
	/*
	if(src.PaperStyleDance==1&&src.Guarding||src.PaperStyleDance==2)
		src.chakra-=Damage/2;src<<"You turn yourself to paper to avoid damage!";flick("zan",src);return

	if(src.UsingHealthPack)
		src.UsingHealthPack=0*/
	if(src.target!=A)
		if(A.Blindside)
			Damage=Damage*2
		if(A.Death_Blow)
			src.deathcount+=rand(1,10)*0.01
	if(WhereItHits=="Health"||WhereItHits=="Vitality")
	//	var/ArmorAddUpForM=0
	//	for(var/obj/Clothes/CA in src.contents)
	//		if(CA.worn)
	//			ArmorAddUpForM+=CA.ArmorAddOn
	//	Damage-=(Damage*((ArmorAddUpForM)*0.01))  //Armor decreases damage done to the body.

		if(A.Attack_First_Talk_Later&&A.QuickThingTarget)
			Damage+=(Damage*0.05);A.QuickThingTarget=0

		if(src.FlowOfBlood)
			Damage=Damage*3
		src.Vitality-=Damage
		if(!src.Give_Up_On_Making_Me_Give_Up)
			if(A&&Damage>900&&!src.knockedout&&!src.Guarding)
				src.deathcount+=0.5
			if(A&&Damage>1400&&!src.knockedout&&!src.Guarding)
				src.deathcount+=0.5


	if(src.Burning>0)
		Damage+=Damage*(src.Burning*0.01)
	if(WhereItHits=="Stamina")
//		var/ArmorAddupForM=0
//		for(var/obj/Clothes/CA in src.contents)
//			if(CA.worn)
///				ArmorAddupForM+=CA.ArmorAddOn
//		Damage-=(ArmorAddupForM*2)  //Armor decreases external damage.
									//Not the same as Vitality because Endurance is already taken into account.
//		if(Damage<0) Damage=0
		src.Stamina-=Damage
		if(!src.Give_Up_On_Making_Me_Give_Up)
			if(Damage>900&&!src.knockedout&&!src.Guarding)
				src.deathcount+=0.1
			if(Damage>1500&&!src.knockedout&&!src.Guarding)
				src.deathcount+=0.25
			if(Damage>3000&&!src.knockedout&&!src.Guarding)
				src.deathcount+=0.5

		if(Damage>500&&src.Bug_Coat)
			src.SummonKonchuu(1)

		if(prob(Damage/100))
			src.Hit_Vitals("Bones",Damage/1000)



	if(src.Status=="Asleep")
		src.StatusEffected=0

//	if(A&&src.name!=A.name&&src.Age>12)
//		A.ExpGain(src,Damage)

	if(!src.Handseal_Concentration)
		if(src.icon_state=="handseal")
			src.icon_state=""

	if(Damage>rand(100,200))
	/*
		if(src.ZankuuSphere)
			src<<"You lost concentration for your attack!"
			src.ZankuuSphere=0*/
		if(src.Chidorion||src.Raikirion)
			if(!src.Chidori_Charge_Maintain)
				src<<"You lost concentration for your attack!"
				src.overlays-='Icons/Jutsu/Chidori.dmi'
				src.ChidoriD=0
				src.Chidorion=0
				src.Raikirion=0

		if(src.Rasenganon)
			if(!src.Rasengan_Charge_Maintain)
				src<<"You lost concentration for your attack!"
				src.Rasenganon=0;src.RasenganD=0
				src.overlays-='Icons/Jutsu/Rasengan.dmi'

	if(!src.Shadow_Concentration)
		if(src.Shibari)
			for(var/obj/Nara/Shibari/K in src.shadowList)
				if(K.Owner==src)
					del(K)
			for(var/obj/Nara/KageNui/K in src.shadowList)
				if(K.Owner==src)
					del(K)
			src.Shibari=0
	if(src.Healing)
		src.Healing=0
	if(src.ChakraAbsorbing)
		src.ChakraAbsorbing=0

	if(src.client&&src.Voice)
		spawn() src.Voice("Hurt")
	var/GonnaGetHit=0
	if(!src.Stronghold_Level_One&&!src.Guarding&&src.icon_state!="dead"&&src.icon_state!="swimming"&&src.icon_state!="Katon")
		GonnaGetHit=1
	else
		if(Damage>200&&src.Stronghold_Level_One&&!src.Stronghold_Level_Two&&!src.Guarding&&src.icon_state!="dead"&&src.icon_state!="swimming"&&src.icon_state!="Katon")
			GonnaGetHit=1
		else if(Damage>400&&src.Stronghold_Level_Two&&!src.Stronghold_Level_Three&&!src.Guarding&&src.icon_state!="dead"&&src.icon_state!="swimming"&&src.icon_state!="Katon")
			GonnaGetHit=1
		else if(Damage>800&&src.Stronghold_Level_Three&&!src.Stronghold_Level_Four&&!src.Guarding&&src.icon_state!="dead"&&src.icon_state!="swimming"&&src.icon_state!="Katon")
			GonnaGetHit=1
		else if(Damage>1600&&src.Stronghold_Level_Four&&!src.Stronghold_Level_Five&&!src.Guarding&&src.icon_state!="dead"&&src.icon_state!="swimming"&&src.icon_state!="Katon")
			GonnaGetHit=1
		else if(Damage>3200&&!src.Guarding&&src.icon_state!="dead"&&src.icon_state!="swimming"&&src.icon_state!="Katon")
			GonnaGetHit=1
	if(src.Shibari&&src.Shadow_Concentration)
		GonnaGetHit=0
	if(src.Guarding||src.icon_state=="swimming"||src.icon_state=="dead"||src.icon_state=="Katon")
		GonnaGetHit=0
	if(GonnaGetHit)
		if(src.Wood_Cages) src.Wood_Cages=0
		if(src.Earth_Cages) src.Earth_Cages=0
		spawn()	src.ScreenShake()
		if(src.icon_state!="hit")
			src.icon_state="hit"
			spawn(3)
				if(src.icon_state=="hit")
					src.icon_state=""

	if(WhoDidIt.Owner!=null)
		var/mob/AAA=WhoDidIt.Owner
		if(AAA)
			src.Death(AAA)
		else
			src.Death(WhoDidIt)
	else
		src.Death(WhoDidIt)
obj
	var
		Vitality
obj/proc/DamageIt(Damage)
	src.Vitality-=Damage
	if(src.Vitality<=0)
		del(src)
atom/movable/proc/DamageProc(Damage,WhereItHits,WhoDidIt)
	if(isobj(src))
		src:DamageIt(Damage)
	if(ismob(src))
		src:NewDamage(Damage,WhereItHits,WhoDidIt)
mob/var/tmp/BeingHitBack=0
mob/proc/HitBack(Number,Direction)
	if(src.BeingHitBack>0)
		return
	var/I=Number
	src.Strafe()
	src.BeingHitBack=0
	while(I)
		src.BeingHitBack++
		if(src.WindStop)
			src.BeingHitBack=0;I=0
		step(src,Direction)
		I--
		sleep(1)
	src.Normal()
	src.BeingHitBack=0
mob/Bump(turf/src)
	if(istype(src,/turf))//if it's obj...
		if(usr.BeingHitBack)
			if(src.density)
				var/Damage=rand(25,100)
				Damage=Damage*BeingHitBack
				if(Damage>150)
					Damage=150
				usr.DamageProc(Damage,"Stamina",usr)
				if(usr.BeingHitBack<4)
					viewers()<<sound('SFX/HitMedium.wav',0)
				if(usr.BeingHitBack>=4)
					if(prob(50))
						usr.CreateSmoke("Light")
					viewers()<<sound('SFX/HitStrong.wav',0)
					usr.AwardMedal("You Sure Took A Hit!")
				usr.BeingHitBack=0
	if(istype(src,/obj))//if it's obj...
		if(usr.BeingHitBack)
			if(src.density)
				var/Damage=rand(25,100)
				Damage=Damage*BeingHitBack
				if(isobj(src,/obj/Jutsu/Elemental/Doton/))
					var/obj/Jutsu/Elemental/Doton/C=src
					viewers()<<sound('SFX/Guard.wav',0)
					C.DamageIt(Damage+usr.Physique)
				if(isobj(src,/obj/Jutsu/Elemental/Mokuton/))
					var/obj/Jutsu/Elemental/Mokuton/C=src
					viewers()<<sound('SFX/Guard.wav',0)
					C.DamageIt(Damage+usr.Physique)
				if(isobj(src,/obj/Jutsu/Elemental/Hyouton/))
					var/obj/Jutsu/Elemental/Hyouton/C=src
					viewers()<<sound('SFX/Guard.wav',0)
					C.DamageIt(Damage+usr.Physique)
				usr.DamageProc(Damage,"Stamina",usr)
				if(usr.BeingHitBack<4)
					viewers()<<sound('SFX/HitMedium.wav',0)
				if(usr.BeingHitBack>=4)
					usr.CreateSmoke("Light")
					viewers()<<sound('SFX/HitStrong.wav',0)
					usr.AwardMedal("You Sure Took A Hit!")
				if(prob(50))
					usr.BeingHitBack=0