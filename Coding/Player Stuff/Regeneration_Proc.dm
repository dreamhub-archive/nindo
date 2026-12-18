/*
Use Ctrl+F to navigate.
//Stun - Stun losing speed
//Vitals Stuff - Vitals, Blood/Bone/Organs
//Breathing System - Diving/Breathing
//Death - Vitality equaling 0 and Negative Stamina.

*/
mob/proc/Feral_Rage()
	set background=1
	if(!src.client)
		return
	if(src.Feral_Rage)
		for(var/obj/Blood/A in src.view)
			if(src.Physique<src.Max_Physique*2)
				src.Physique+=rand(3,10)
			if(src.Capacity<src.Max_Capacity*1.3)
				src.Capacity+=rand(3,5)


	if(src.The_Bloodthirst)
		for(var/obj/Blood/A in src.view)
			if(src.deathcount>0)
				if(prob(15))//I Sasuna added this for balancez.
					src.deathcount-=0.1


mob/proc/RegenerationProc()
	set background = 1
//Stun
	if(src.Stun>0)
		src.Stun-=5
		if(src.Stun<0)
			src.Stun=0
//Vitals Stuff
	if(src.Bone_Regeneration)
		if(prob(25))
			src.Bone++
	src.Feral_Rage()
	if(src.Bone_Maintain&&src.Bone<20)
		src.Bone=20
	if(src.Bone_Spikes&&src.Bone>80)
		src.Bone=80
	if(!src.knockedout&&src.StruggleAgainstDeath<1&&!src.Dead)
		if(src.Bone<=0||src.Blood<=0||src.Organ<=0)
			src.deathcount=15
			src.Vitality=0
			if(src.Attacker)
				var/mob/M=src.Attacker
				src.Death(M,3)
				src.DeathStruggle(M,3)
			else
				src.Death(src,3)
				src.DeathStruggle(src,3)
	if(src.Blood>50&&src.Blood<src.Max_Blood)
		if(prob(10))
			if(src.Pressured_Depths)
				src.GainedBlood++
			else
				src.Blood++
	if(src.GainedBlood>0&&!src.Pressured_Depths)
		src<<"You begin to hemorrhage blood all over as your Blood flow returns to normal!"
		spawn()
			spawn() src.Bloody()
			spawn() src.Bloody()
			spawn() src.Bloody()
			spawn() src.Bloody()
			spawn() src.Bloody()
			spawn() src.Bloody()
			spawn() src.Bloody()
			spawn() src.Bloody()
			spawn() src.Bloody()
			spawn() src.Bloody()
		src.Blood-=src.GainedBlood
		src.GainedBlood=0
//	if(src.client)
//		for(var/obj/HUD/Blood/Daa in src.client.screen)
//			del(Daa)
//	if(src.Blood<=50&&src.client)
//		var/obj/HUD/Blood/dar=new()
//		var/Alphax=src.Blood/50
	//	Alphax=255-(255/Alphax)
	//	dar.icon-=rgb(,,,Alphax)
//		src.client.screen+=dar
//Breathing System
	for(var/obj/ScreenStuff/Diving/faer in src.client.screen)
		del(faer)
	if(src.Diving)
		if(!src.Water_Sight)
			src.client.screen+=new/obj/ScreenStuff/Diving
		if(src.Breathe>0)
			src.Breathe-=(5-src.Short_Breaths)
	else
		src.Breathe=100*(1+src.Large_Lungs/2)

	if(src.Breathe<0)
		src.Breathe=0
		src<<sound('SFX/NothingLeft.wav',0,0,0,500)

	if(src.Breathe<=0)
		src.Vitality=0
		src.Stamina=0
		src.Death(src,1)
//Death

	if(!src.knockedout)
		if(src.Vitality<=0)
			if(src.Diving)
				src.Death(src,1)
			else
				src.Death(src)
			src.Vitality+=1
	if(src.knockedout||src.Dead&&!src.resting)
		src.icon_state="dead"
///Actual regeneration shit
	if(src.Vitality<src.Max_Vitality)
		if(src.Stamina>=src.Max_Stamina)
			if(!src.knockedout&&src.Stun<=0&&!src.Frozen&&src.FrozenBind=="")
				if(prob(50))
					var/increase=rand(5,10)
					src.Vitality+=round(increase)
					src.EXP+=5*src.Level
	if(src.Vitality==src.Max_Vitality)
		if(src.Burning>0&&src.Burning<50)
			src.Burning--
	if(src.Vitality<1)
		src.Vitality=0
	else if(src.Vitality>=src.Max_Vitality)
		if(prob(5))
			src.deathcount-=1
			if(src.deathcount<0) src.deathcount=0
		if(prob(5)&&src.ChakraResevoir<src.MaxChakraResevoir)
			src.ChakraResevoir+=50
			src.EXP+=5*src.Level
	if(src.Stamina<src.Max_Stamina&&src.hunger<100&&src.thirst<100&&!src.knockedout&&src.GateIn==""&&src.Pill=="")
		var/increase=rand(5,10)
		if(src.calories==0)
			increase=increase*0.5
		if(!src.knockedout&&src.Stun<=0&&!src.Frozen&&src.FrozenBind=="")
			if(prob(50))
				src.Stamina+=round(increase)
				src.EXP+=5*src.Level

	if(src.icon_state=="swimming"&&!src.Swimmer&&!src.CaughtUnderground)
		src.Stamina-=rand(10,50)

	if(src.Stamina<1)
		var/AGA=src.Stamina*-1
		src.Vitality-=AGA
		src.Stamina=10
	if(src.Chakra<0)
		var/AGAC=src.Chakra*-1
		src.Stamina-=AGAC*rand(2,3)
		src.Chakra=0
		src<<output("You overstress your chakra!","Attack")
	if(src.Mystical_Chakra)
		if(src.Chakra<src.Max_Chakra)
			src.Chakra+=rand(4,10)
			src.EXP+=5*src.Level
		if(src.Infinity_Drive)
			if(src.ChakraResevoir<src.MaxChakraResevoir)
				src.ChakraResevoir+=50
				src.EXP+=5*src.Level
//Hunger/Thirst
	if(src.hunger>=100&&!src.Dead)
		src.Hit_Vitals("Organs",1)
	if(src.thirst>=100&&!src.Dead)
		src.Hit_Vitals("Organs",1)
//Sight_Seeing
	if(src.Eye_Of_Kami)
		src.see_invisible=99
	src.infra_luminosity=src.Max_Chakra
//
//Status Sleep

	if(src.StatusEffected>=1)
		src.StatusEffected-=1
		if(src.knockedout)
			src.StatusEffected=0
	if(src.Status!=""&&src.StatusEffected<1)
		src<<"You are cured of [src.Status]!"
		src.Status=""
		if(src.icon_state=="dead"&&!src.knockedout)
			src.icon_state=""
//


	if(src.client)
		if(src.sandeye)
			src.sight &= ~(SEE_SELF|BLIND)
		if(src.Pet_Owner)
			if(src.Pet_Age_EXP>=34455)
				src.Pet_Age++;src.Pet_Age_EXP=0
			src.Pet_Age_EXP++

		src.AgeEXP++
		if(src.AgeEXP>=34455)
			src.Age++;src.AgeEXP=0
			if(src.Age==18)
				src.Max_Chakra+=1000
				src.Max_Stamina+=rand(400,1200)
			if(src.Age==26)
				src.Max_Chakra+=2000
				src.Max_Stamina+=rand(600,2500)
			if(src.Age==35)
				src.Max_Chakra+=500
				src.Max_Stamina+=rand(400,1200)
			if(src.Age==50)
				src.Max_Chakra-=rand(1500,2000)
				src.Max_Stamina-=rand(500,2000)
			if(src.Age==75)
				src.Max_Chakra+=rand(3500,5000)
				src.Max_Stamina=(src.Max_Stamina/2)
			if(src.Vitality<=src.Max_Vitality*0.1)
				src<<sound('SFX/Heartbeat.wav',0,0,0,500)
//Mission
	if(src.CurrentMission==""&&src.TimeLimit>1)
		src.TimeLimit=0
	if(src.CurrentMission!=""&&src.TimeLimit>0)
		src.TimeLimit-=1
	if(src.CurrentMission!=""&&src.TimeLimit<=0)
		src<<"You ran out of time to perform the mission and return back! You have failed the mission!";src.FailedMissions+=1
		if(src.CurrentMission=="Gauntlet")
			src.GotoVillageHospital()
		src.CurrentMission="";src.TimeLimit=0
//Ranking
	var/ClassLevel=src.kills-src.deaths
	if(src.Village!="Missing")
		ClassLevel+=(src.dmission*0.25)+(src.cmission*0.5)+(src.bmission)+(src.amission*2)+(src.smission*4)
	if(ClassLevel<0)
		ClassLevel=0
	if((ClassLevel)<=5)
		src.blevel="E"
	if((ClassLevel)>=6||src.rank=="Genin")
		src.blevel="D"
	if((ClassLevel)>=20||src.rank=="Chuunin"||src.rank=="Special Jounin")
		src.blevel="C"
	if((ClassLevel)>=75||src.rank=="Jounin")
		src.blevel="B"
	if((ClassLevel)>=150)
		src.blevel="A"
	if((ClassLevel)>=300&&src.bounty>=500000||src.rank=="Hokage"||src.rank=="Tsuchikage"||src.rank=="Otokami"||src.rank=="Amekoutei"||src.Yonkami)
		src.blevel="S"

	src.mouse_over_pointer=null
	if(src.VillageGPS&&!src.InHenge)
		if(src.Village=="Leaf")
			src.mouse_over_pointer='SymbolLeaf.dmi'
		if(src.Village=="Rain")
			src.mouse_over_pointer='SymbolRain.dmi'
		if(src.Village=="Rock")
			src.mouse_over_pointer='SymbolRock.dmi'
		if(src.Village=="Sound")
			src.mouse_over_pointer='SymbolSound.dmi'
//Weather Start
	for(var/obj/ScreenStuff/TimeOfDay/A in src.client.screen)
		del(A)
	for(var/obj/ScreenStuff/Weather/A in src.client.screen)
		del(A)
	if(src.z>4&&src.z<48)
		if(TimeOfDay=="Morning")
			src.client.screen+=new/obj/ScreenStuff/TimeOfDay/Morning
		if(TimeOfDay=="Afternoon")
			src.client.screen+=new/obj/ScreenStuff/TimeOfDay/Afternoon
		if(TimeOfDay=="Evening")
			src.client.screen+=new/obj/ScreenStuff/TimeOfDay/Evening
		if(TimeOfDay=="Night")
			src.client.screen+=new/obj/ScreenStuff/TimeOfDay/Night

		if(Rain==src.z||Rain2==src.z||Rain3==src.z||Rain4==src.z)
			var/obj/ScreenStuff/Weather/Rain/Loldynamite=new()
			if(Season=="Winter")
				Loldynamite.icon_state="Snow"
			src.client.screen+=Loldynamite
		if(Lightning==src.z)
			src.client.screen+=new/obj/ScreenStuff/Weather/Lightning
		if(Mist==src.z)
			if(src.Water_Sight)
				src.client.screen+=new/obj/ScreenStuff/Weather/Mist2
			else
				src.client.screen+=new/obj/ScreenStuff/Weather/Mist
		if(SecondMist==src.z)
			if(src.Water_Sight)
				src.client.screen+=new/obj/ScreenStuff/Weather/Mist2
			else
				src.client.screen+=new/obj/ScreenStuff/Weather/Mist
//Bug Regeneration
	if(src.To_The_Queen)
		var/Limit=(1000+((src.Bug_Capacity*25)*(src.Insectopia+1)))
		if(src.Konchuu<Limit)
			if(prob(50))
				var/Aburame=2+src.Bug_Love
				if(src.Chakra<=0&&!src.Bug_Preservation)
					Aburame=Aburame*-1
				if(src.Bug_Preservation&&!src.Bug_Relive&&src.Chakra<=0)
					Aburame=0
				src.Konchuu+=Aburame
		if(src.Konchuu>Limit)
			src.Konchuu=Limit
		if(src.Konchuu<0)
			src.Konchuu=0

	if(src.Clan=="Kamizuru")
		var/Limit=(5000+(src.Bee_Hive*25))
		if(src.Bees<Limit)
			if(prob(25))
				var/Aburame=15
				src.Bees+=Aburame
		if(src.Bees>Limit)
			src.Bees=Limit
		if(src.Bees<0)
			src.Bees=0

//Target
	var/targetrange=11
	if(src.Sharingan_On_You&&src.Sharingan_Activated||src.Sharingan_On_You&&src.Mangekyo_Activated)
		targetrange=targetrange+11
	if(get_dist(src,src.target)>=targetrange&&!src.ButterflyDance)
		src.DeleteTarget()
	spawn(10)
		src.RegenerationProc()