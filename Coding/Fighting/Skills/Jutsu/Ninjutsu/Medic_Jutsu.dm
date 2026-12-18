mob/var/tmp
	scalpel=0
	ChargedChakraForPunch=0
	ChargedChakraForKick=0
	UserChargingForChakraPunch
	UserChargingForChakraKick

	Healing=0
	Diagnosis=0
	screwed=0
obj/Ninjutsu/HealingAura
	icon='Icons/Jutsu/NarutoStuff.dmi'
	icon_state="HealingThing"
	layer=MOB_LAYER+1
	mouse_opacity = 0
	var/Owner
	New()
		..()
		spawn(200)
			del(src)
mob/proc/Diagnosis()
	var/mob/M=src.target
	src<<"You begin to analyze [M]."
	var/turf/T=M.loc
	var/turf/D=src.loc
	var/Timer=0
	src.Diagnosis=1
	while(M.loc==T&&src.loc==D&&src.target==M&&src.Diagnosis)
		Timer++
		if(Timer==1)
			var/Stam=round((M.Vitality/M.Max_Vitality)*100,1.5)
			src<<"The patient's Vitality is at [Stam]%."
		if(Timer==2&&src.Spiritual_Medic)
			var/Stam=round((M.Stamina/M.Max_Stamina)*100,1.5)
			src<<"The patient's Stamina is at [Stam]%."
			sleep(1)
			src<<"Their Will Power also seems to be at [8-round((M.deathcount/2)*12.5)]%."
		if(Timer==3)
			for(var/obj/Passives/Ninjutsu/Medical_Passives/Digestive_System/x in src.Passives)
				src<<"If given a number, you'd say the Patient's calories are at [M.calories]"

		if(Timer==4)
			for(var/obj/Passives/Ninjutsu/Medical_Passives/Skeletal_System/x in src.Passives)
				var/Stam=round((M.Bone/M.Max_Bone)*100)
				Stam=M.Max_Bone-Stam
				src<<"The patient's Bones are [Stam]% broken."
			for(var/obj/Passives/Ninjutsu/Medical_Passives/Circulatory_System/x in src.Passives)
				var/Stam=round((M.Blood/M.Max_Blood)*100)
				Stam=M.Max_Blood-Stam
				src<<"The patient's has lost [Stam]% blood."
			for(var/obj/Passives/Ninjutsu/Medical_Passives/Circulatory_System/x in src.Passives)
				var/Stam=round((M.Organ/M.Max_Organ)*100)
				Stam=M.Max_Organ-Stam
				src<<"The patient's Organs are [Stam]% damaged."
			if(src.Burn_Care)
				src<<"The patient's Skin is [M.Burning]% burnt."
		if(Timer==5)
			for(var/obj/Passives/Ninjutsu/Medical_Passives/Nervous_System/x in src.Passives)
				if(M.screwed)
					src<<"The patient's nerves are messed up by an electrical signal!"

		sleep(50-src.Speed_Diagnosis)
	src.Diagnosis=0
	if(Timer<10)
		if(src.loc!=D||src.target!=M)
			src<<"You have lost concentration!";return
		if(M.loc!=T)
			src<<"Your patient has moved."
	src<<"You've completed the Diagnosis!"
mob/proc/Mystical_Hand_Technique()
	if(src.firing||src.knockedout)
		return
	if(src.target)
		src.dir=get_dir(src,src.target)
	if(src.scalpel)
		src<<"You can't heal with your Chakra in a dangerous setting.";return
	src<<"You place your hands out and begin to heal whomever is infront of you. Press the Skillcard again to end it."
	src.firing=1;src.Frozen=1;src.Healing=1
	while(src.Healing)
		src.icon_state="Controlling"
		src.ChakraDrain(1000)
		if(src.Heal_Myself)
			spawn()
				src.ChakraDrain(1000)
				if(src.Vitality<src.Max_Vitality)
					src.Vitality+=(10+src.Mystical_Palm_Strength)
				if(src.Stamina<src.Max_Stamina)
					src.Stamina+=(20+(src.Mystical_Palm_Energy*5))

				if(src.Vitality>(src.Max_Vitality*1.5))
					src.Vitality=src.Max_Vitality*1.5
				if(src.Stamina>(src.Max_Stamina*1.5))
					src.Stamina=src.Max_Stamina*1.5

				if(src.Bone_Healing)
					if(src.Bone<src.Max_Bone)
						src.Bone++
				if(src.Blood_Healing)
					if(src.Blood<src.Max_Blood)
						src.Blood++
				if(src.Organ_Healing)
					if(src.Organ<src.Max_Organ)
						src.Organ++

				if(src.Burn_Care)
					if(src.Burning>0)
						src.Burning--

				if(src.Light_Of_Hope)
					if(src.deathcount>0)
						src.deathcount-=0.1

		spawn()
			for(var/mob/M in get_step(src,src.dir))
				src.ChakraDrain(1000)
				M<<"[src] uses their chakra to speeden up your Cell's Regeneration Rate, healing you!"
				if(M.Vitality<M.Max_Vitality)
					M.Vitality+=(10+src.Mystical_Palm_Strength)
				if(M.Stamina<M.Max_Stamina)
					M.Stamina+=(20+(src.Mystical_Palm_Energy*5))

				if(M.Vitality>(M.Max_Vitality*1.5))
					M.Vitality=M.Max_Vitality*1.5
				if(M.Stamina>(M.Max_Stamina*1.5))
					M.Stamina=M.Max_Stamina*1.5

				if(src.Bone_Healing)
					if(M.Bone<M.Max_Bone)
						M.Bone++
				if(src.Blood_Healing)
					if(M.Blood<M.Max_Blood)
						M.Blood++
				if(src.Organ_Healing)
					if(M.Organ<M.Max_Organ)
						M.Organ++

				if(src.Burn_Care)
					if(M.Burning>0)
						M.Burning--

				if(src.Light_Of_Hope)
					if(M.deathcount>0)
						M.deathcount-=0.1

				if(M.client&&M.Dead&&M.Vitality>=M.Max_Vitality/2)
					M.Dead=0;M.icon_state="";M.FrozenBind="";M.sight&=~(SEE_SELF|BLIND)
					M.Vitality=0;M.Stamina=0;M.Death(M)
					orange(12,M)<<"<font size = 2>[M] was revived from the brink of death!</font>"

		sleep(rand(50,100))
	src.firing=0;src.Healing=0;src.Frozen=0;src.icon_state=""

mob/proc/Chaotic_Mental_Collision()
	if(src.firing)
		return
	else
		src.ChakraDrain(5000)
		flick("Attack1",src)
		for(var/mob/M in oview(1))
			spawn()
				if(!M.knockedout)
					M.screwed=1;src<<"You send your chakra into [M]'s nervous system, screwing up their movement!"
					spawn(300)
						if(M&&M.screwed)
							M.screwed=0

mob/proc/Chakra_Scalpel()
	src.ChakraDrain(10000)
	src.Handseals(5)
	if(src.HandsSlipped) return
	src<<"You concentrate the chakra to your hands to develop chakra scalpels."
	src<<"You now are capable of causing slicing damage using A-S based attacks."
	src.scalpel=1
	while(src.scalpel)
		src.ChakraDrain(500)
		if(src.knockedout)
			src.scalpel=0
		sleep(10)
	src<<"You stop using Chakra Scalpels."


mob/proc
	ChakraPunch()
		if(src.UserChargingForChakraPunch)
			return
		else
			src.UserChargingForChakraPunch=1
			src<<"Hold down Z to charge chakra for the immediate attack!"
	ChakraKick()
		if(src.UserChargingForChakraKick)
			return
		else
			src.UserChargingForChakraKick=1
			src<<"Hold down Z to charge chakra for the immediate attack!"
	HitTheGround()
		if(src.firing||src.knockedout)
			return
		src.icon_state="Attack1"
		sleep(2)
		src.icon_state="beastman"
		spawn(5)
			src.icon_state=""
		var/Damage=src.ChargedChakraForPunch
		src.ChargedChakraForPunch=0
		var/Range=Damage/50
		if(Range>10)
			Range=10
		src.CreateCrator()
	//	for(var/turf/T in oview(Range,src))
	//		spawn()
	//			if(prob(25))
	//				T.CreateSmoke("Light")
		for(var/mob/M in oview(Range,src))
			spawn()
				spawn()	src.ScreenShake();src.ScreenShake();src.ScreenShake();src.ScreenShake();src.ScreenShake()
				AttackEfx2(M.x,M.y,M.z)
				M.DamageProc(Damage,"Stamina",src)
				var/layernum=0
				for(var/turf/T in M.loc)
					layernum=T.layer
				if(M.layer<layernum)
					M.DamageProc(Damage*2,"Stamina",src)