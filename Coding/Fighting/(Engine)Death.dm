mob/var/tmp
	ImmuneToDeath=0
	StruggleDeath=0
	StruggleAgainstDeath=0
	CKOS=0
	resting=0
	KilledUchihaMember=0

mob/var/tmp/StruggledUp=0
var/tmp/ContestantSet="Normal"
mob/var
	knockedout=0
	deathcount=0
	killer=""
	Dead=0
	tmp/owned=0
	tmp/victim=list()

//	tmp/warning=0
//	tmp/CKOS=0
//	tmp/MCKOS=5

mob/proc/DeleSelf(Time)
	spawn(Time-200)
		viewers(10,src)<<"[src] is decomposing.."
		spawn(200)
			if(!src.beingdragged)
				del(src)
			else
				src.DeleSelf(200)

mob
	proc
		Death(mob/M,Nature=0)
			src.Normal()
			if(!src.client)
				if(src.CNNPC)
					return
				if(src.SpiderNPC==1)
					del(src)
				if(src.Clone)
					src:CallEffect()
				if(istype(src,/mob/Puppet/))
					var/mob/Puppet/ASCA=src
					var/mob/OSS=ASCA.Owner
					OSS.ReturnPuppet(ASCA.ControlType)
				if(istype(src,/mob/Bugs/)||istype(src,/mob/Bees/)||src.name=="Bees"||src.name=="Destruction Bugs")
					if(src.Vitality<=0||src.Stamina<=0)
						if(src.Honey_Solvent)
							src.Bee_Explosion()
						del(src)
				if(istype(src,/mob/NPC/Animals/))
					if(src.Vitality<=0)
						var/mob/NPC/Animals/A=M
						if(A.Owner=="")
							del(src)
						var/mob/O=A.Owner
						if(!O){return}
						O<<"Your pet has fainted!";O.PetOut=0

						O.Pet_Vitality=src.Vitality
						O.Pet_Stamina=src.Stamina
						O.Pet_Chakra=src.Chakra

					del(src)
				if(src.name=="Crows")
					if(src.icon=='Crows.dmi'||src.icon=='Crows2.dmi')
						var/obj/Effects/SmokeCloud/S=new()
						S.loc=locate(src.x,src.y,src.z)
						del(src)
				if(findtext(src.name,"corpse",1,0)==1&&src.Vitality<=0)
					del(src)
					return

				if(src.ASummon)
					if(src.Vitality<=0)
						if(src.Owner)
							var/mob/Or=src.Owner
							if(Or.Ride)
								Or.Ride=0
								if(Or.y>src.y)
									Or.y-=2;Or.Frozen=0;Or.layer=MOB_LAYER
						var/obj/Effects/SmokeCloud/S=new();S.loc=locate(src.x,src.y,src.z)
						src.loc=null
						spawn(100)
							del(src)
			if(src.ImmuneToDeath)
				return
			if(src.InHenge)
				if(prob(10))
					src.Exit_Henge()
			if(src.StruggleAgainstDeath>0)
				if(prob(10))
					M<<"Stop KO Attacking. They're already struggling!"
					var/hasmedalSharinganGain=world.GetMedal("Overkill",M)
					if(!hasmedalSharinganGain)
						world.SetMedal("Overkill",M)
						M<<"<font size=3><font color=yellow>You've attained the Overkill Medal!"

				return
			if(src.Vitality>0||src.Dead)
				return
			if(src.knockedout)
				if(M!=src&&Nature==0)
					src.DeathStruggle(M,Nature)
				return


//Knockout
			else if(!src.knockedout&&src.Vitality<=0&&src.StruggleAgainstDeath<1&&!src.Dead)

				for(var/mob/XXC in range(10,src))
					if(src.name in XXC.namesknown)
						XXC<<"[src] has been knocked out!"
					else
						XXC<<"[src.Village] Ninja has been knocked out!"

				var/ExpGainDeath=(src.Level/M.Level)*1000
				M.EXP+=ExpGainDeath
				if(src.Now_In_Chuunin==1)
					for(var/obj/Inventory/Items/Chuunin_Exam/Heaven_Scroll/Axto in src.Items)
						Axto.loc=src.loc;Axto.Owner=null
					for(var/obj/Inventory/Items/Chuunin_Exam/Earth_Scroll/Axto in src.Items)
						Axto.loc=src.loc;Axto.Owner=null

				src.Frozen=1;src.firing=1;src.Guarding=0
				src.knockedout=1;src.FrozenBind=""
				if(src.client)
					for(var/obj/Passives/Clans/Uchiha/Sharingan_Holder/A in src.Passives)
						src.PPasives_Add("Clans/Uchiha/Sharingan")


				if(Nature>0)
					src.DeathStruggle(M,Nature)

				src.Cancel_Jutsu()


				if(src.HasHiddenScroll)
					src.HasHiddenScroll=0
					for(var/obj/Hidden_Ninja_Scroll/H in src.contents)
						H.loc=src.loc
						H.VillageIn=""
						src.pickedup=0
					world<<"<font color=red size=2>[src] was knockedout by [M], forcing [src] to drop the scroll.</font>"



				src.deathcount+=1
				MER
				spawn(300)
					if(!src) return
					if(src.StruggleAgainstDeath<=0&&!src.Dead&&src.knockedout)
						if(src.beingdragged)
							goto MER
						src.sight &= ~(SEE_SELF|BLIND);src.icon_state = ""
						src.Frozen = 0;src.firing = 0
						src.knockedout = 0;src.Endurance=src.MEndurance
						src.Frozen=0;src.icon_state=""
						src.Guarding=0;src.gencounter=0
						/*
						if(AOS)
							if(src.Village=="Leaf")
								spawn(1) src.LeafANBU()
								return
							if(src.Village=="Rock")
								spawn(1) src.RockANBU()
								return*/
						src.SaveK()
						src<<"You begin to come to.";src.StruggleAgainstDeath=0;src.Struggle=0;src.Stun=0
						src.Stun=0
						src.Vitality+=round(src.Max_Vitality/3)
						if(src.Vitality>src.Max_Vitality)
							src.Vitality=src.Max_Vitality
						src.Stamina+=round(src.Max_Stamina/3)
						if(src.Stamina>src.Max_Stamina)
							src.Stamina=src.Max_Stamina
						src.Chakra+=round(src.Max_Chakra/3)
						if(src.Chakra>src.Max_Chakra)
							src.Chakra=src.Max_Chakra
						return
/*
					else if(src.StruggleAgainstDeath<=0&&!src.Dead)
						var/random = rand(1,10)
						if(random==1&&src.knockedout)
							src.sight&=~(SEE_SELF|BLIND)
							src.icon_state=""
							var/a=round(src.Max_Vitality/25)
							src.Vitality+=a;src.Frozen=0;src.firing=0
							src.knockedout=0;src.Endurance=src.MEndurance
							src.icon_state="";src.Guarding=0;src.gencounter=0
							if(src.CKOS>=4)
								for(var/mob/XXZ in view)
									if(src.name in XXZ.namesknown)
										XXZ<<"[src] struggles off the ground and slowly gets back up."
									else
										XXZ<<"[src.Village] Ninja struggles off the ground and slowly gets back up!"
								viewers(src)<<"[src] "
								src.Stamina=0
								src.Vitality+=round(src.Max_Vitality/src.CKOS)
							src.SaveK()
							src<<"You begin to come to.";src.StruggleAgainstDeath=0;src.Struggle=0;src.Stun=0
							src.Stun=0
							src.Vitality+=round(src.Max_Vitality/3);if(src.Vitality>src.Max_Vitality) src.Vitality=src.Max_Vitality
							src.awokefromdrag=1
							return

						else
							goto MER*/

				src.sight |= (SEE_SELF|BLIND)
				src.icon_state = "dead"
				src.SaveK()
				return

		DeathStruggle(mob/M,Nature=0)
			if(!src.client)
				if(istype(src,/mob/Bugs)|istype(src,/mob/Bees))
					del(src)
					return
			if(!src.knockedout||src.Dead)
				return
			if(src.knockedout&&M&&!src.ImmuneToDeath&&src.StruggleAgainstDeath<1)
				if(src.InHenge)
					src.Exit_Henge()
			if(Nature==1||Nature==2||Nature==3)
				if(Nature==1)
					src<<output("You've drowned!","Attack")
					src.Diving=0
				if(Nature==2)
					src<<output("You've burnt in the Lava!","Attack")
				if(Nature==3)
					src<<output("You've succumbed to your body's vitals!","Attack")
				src.StruggleAgainstDeath=0;src.Struggle=0
				src.deathcount+=1;src.CBleeding=0
				src.Struggle=0;src.icon_state = ""
				src.Frozen=0;src.firing=0;src.density=1
				src.knockedout=0;src.Endurance=src.MEndurance;src.Guarding=0;src.gencounter=0
				src.Frozen=0;src.Control=src.Max_Control;src.Physique=src.Max_Physique;src.Capacity=src.Max_Capacity
				src.Dead=1;src.FrozenBind="Dead";src.icon_state="dead";src.firing=1;src.Diving=0

				for(var/mob/XXC in range(10,src))
					if(src.name in XXC.namesknown)
						XXC<<"<font size = 2>[src] is dead!</font>"
					else
						XXC<<"<font size = 2>[src.Village] is dead!</font>"
				if(src.client) src.SaveK()
				src<<"You feel like the light around you is slipping away as a shivering coldness begins to consume you."
				spawn(1000)
					if(src.NPC||!src.client)
						del(src)
					if(src.Dead)
						for(var/mob/XXC in range(10,src))
							if(src.name in XXC.namesknown)
								XXC<<"<font size = 2>[src] was not able to be saved.</font>"
							else
								XXC<<"<font size = 2>[src.Village] [src] was not able to be saved.</font>"
						src.deathcount=0

						var/mob/P=new/mob//player
						P.Vitality=5000;P.icon=src.icon;P.overlays=src.overlays;P.name="[src]'s corpse"
						P.icon_state="dead";P.loc=src.loc;P.knockedout=1;P.Dead=1;P.FrozenBind="Dead"
						spawn()
							P.DeleSelf(6000)

						src.beingdragged=0
						for(var/mob/Mx in world)
							if(Mx.DragPerson=="[src.name]")
								Mx.DragPerson="None"
						src.VariablesTakeAway()
						spawn()
							src.GotoVillageHospital()
							src.Respawn()
						src.layer=4

					else
						return
					return
			else
				src<<output("You are dieing, quickly tap Space rapidly to save yourself. You have 30 seconds!","Attack")
				for(var/mob/XXC in range(10,src))
					var/pronoun="his"
					if(Gender=="Female")
						pronoun="her"
					if(src.name in XXC.namesknown)
						XXC<<"[src] is struggling for [pronoun] life!"
					else
						XXC<<"[src.Village] is struggling for [pronoun] life!"

				var/CurrentDC=src.deathcount
				src.StruggleAgainstDeath=((rand(45,65))+src.deathcount*rand(20,27))
				src.Struggle=0
				spawn(300)
					if(CurrentDC!=src.deathcount)
						return
					if(src.Struggle>=src.StruggleAgainstDeath)
						src.WakeUp();return
					if(prob(src.Survivability*3))
						src.WakeUp();return
					if(src.StruggleAgainstDeath>0&&src.knockedout)
					//	src.SDelAllJutsu()
						src.Dead=1
						src.Control=src.Max_Control;src.Physique=src.Max_Physique;src.Capacity=src.Max_Capacity
						src.Dead=1;src.FrozenBind="Dead";src.icon_state="dead"
						orange(12,src)<<"<font size = 2>[src] is dead!</font>"
						if(src.Clan=="Uchiha"&&M.Clan=="Uchiha"&&M.Sharingan_Activated)
							M.KilledUchihaMember=1
						src.StruggleAgainstDeath=0;src.Struggle=0;src.deathcount+=1;src.CBleeding=0
						src.Struggle=0;src.icon_state=""
						src.Frozen=0;src.firing=0
						src.density=1;src.knockedout=0
						src.Endurance=src.MEndurance;src.Frozen=0
						src.icon_state="";src.Guarding=0;src.gencounter=0
						if(src.Village=="Leaf")
							M.Leaf_bounty+=((src.bounty*0.5)+10)
						if(src.Village=="Rain")
							M.Rain_bounty+=((src.bounty*0.5)+10)
						if(src.Village=="Rock")
							M.Rock_bounty+=((src.bounty*0.5)+10)
						if(src.Village=="Sound")
							M.Sound_bounty+=((src.bounty*0.5)+10)
						if(M.Village==src.Village&&M.Village!="Missing")
							M<<output("Your bounty has increased with your own village!","Attack")
							M.VMorale--
						else if(M!=src)
							if(src.bounty>0)
								if(M.Village==ScrollIsIn)
									M.Ryo+=(src.bounty*2)
									M<<output("The bounty payout double from [src]'s bounty. ([src.bounty*2])","Attack")
								else
									M<<output("You gained [src.bounty] Ryo from [src]'s bounty.","Attack")
									M.Ryo+=src.bounty
								M.bounty+=((src.bounty*0.5)+10)
								M.GivePassivePoints(1)
								src.bounty=0
							else
								M.bounty+=5000

							M.victim="[src]"
							src.killer="[M]"
							var/KilLGainAmount=1
							if(src.blevel=="E")
								KilLGainAmount=0.5
							if(src.blevel=="D")
								KilLGainAmount=1
							if(src.blevel=="C")
								KilLGainAmount=1.5
							if(src.blevel=="B")
								KilLGainAmount=2
							if(src.blevel=="A")
								KilLGainAmount=2.5
							if(src.blevel=="S")
								KilLGainAmount=3
							if(M.client&&src.client&&src.client.address==M.client.address)
								KilLGainAmount=0
							M.kills+=KilLGainAmount
							src.deaths+=1
							if(M.Village==src.Village)
								M.VMorale-=KilLGainAmount
							if(M.Village!="Missing")
								if(M.Village!=src.Village)
									M.VMorale++
							if(M!=src)
								if(src.Ryo>1000)
									var/GainedYen=src.Ryo*0.75;M<<"You pick [GainedYen] Ryo off of [src]!";src.Ryo-=GainedYen;M.Ryo+=GainedYen
							var/ExpGainDeath=(src.Level/M.Level)*1000
							M.EXP+=ExpGainDeath
							if(src.client) src.SaveK()
							src<<"You feel like the light around is slipping away as a shivering coldness begins to consume you."
							if(src.Yonkami&&!M.Yonkami&&M.client)
								src.Yonkami=0
								src<<"You've lost your title as Yonkami."
								M<<"You've taken [src]'s title as Yonkami!"
								world<<"<font color=red size=2>[src] was killed by [M]! [M] is now a Yonkami!</font>"
								M.Yonkami=1
								M.kills+=10
								M.amission++
								M.GivePassivePoints(10)
							spawn(1000)
								if(src.NPC)
									del(src)
								if(src.Dead)
									orange(12,src)<<"<font size = 2>[src] was not able to be saved.</font>"
									src.deathcount=0
									var/mob/P=new/mob//player
									P.Vitality=5000;P.icon=src.icon;P.overlays=src.overlays;P.name="[src]'s corpse"
									P.icon_state="dead";P.loc=src.loc;P.knockedout=1;P.Dead=1;P.FrozenBind="Dead"
									spawn()
										P.DeleSelf(6000)
									src.beingdragged=0
									for(var/mob/Mx in world)
										if(Mx.DragPerson=="[src.name]")
											Mx.DragPerson="None"

									src.VariablesTakeAway()
									spawn()
										src.Respawn()
									src.GotoVillageHospital()
								else
									return
								return
				while(src.StruggleAgainstDeath>0)
					if(src.Struggle>=src.StruggleAgainstDeath)
						src.WakeUp()
					sleep(5)
mob/proc
	WakeUp()
		if(src.StruggleAgainstDeath>0)
			src.ImmuneToDeath=0;src.StruggleAgainstDeath=0;src.Struggle=0
			src<<output("You get back to your feet miraculously!","Attack")
			src.sight&=~(SEE_SELF|BLIND);src.icon_state=""
			src.Frozen=0;src.firing=0;src.knockedout=0;src.Stun=0
			src.Endurance=src.MEndurance;src.Guarding=0;src.gencounter=0
			src.Vitality+=round(src.Max_Vitality/3);src.Stamina+=round(src.Max_Stamina/3);src.Chakra+=round(src.Max_Chakra/3)
			if(src.deathcount>5)
				src.Sprinting=0;src<<"You're getting tired and forced to walk.."
			for(var/mob/XXC in range(10,src))
				if(src.name in XXC.namesknown)
					XXC<<"[src] struggles back to their feet."
				else
					XXC<<"[src.Village] Ninja struggles back to their feet."
			src.ImmuneToDeath=1
			spawn(70)
				src.ImmuneToDeath=0
			src.SaveK()

mob/proc/Respawn()
	var/GiveDialogue=1
	if(src.Sound_bounty>0&&src.z==5)
		GiveDialogue=0
		src<<"You awoke in the Sound Village prison. You can either pay off your Prison dues to go back home, or stay in here until someone saves you... Or of course, you can die in here. Your bounty is [Sound_bounty] ryo."
	if(src.Leaf_bounty>0&&src.z>42&&src.z<46)
		GiveDialogue=0
		src<<"You awoke in the Leaf Village prison. You can either pay off your Prison dues to go back home, or stay in here until someone saves you... Or of course, you can die in here. Your bounty is [Leaf_bounty] ryo."
	if(src.Rain_bounty>0&&src.z==56||src.Rain_bounty>0&&src.z>=9&&src.z<=10)
		GiveDialogue=0
		src<<"You awoke in the Rain Village prison. You can either pay off your Prison dues to go back home, or stay in here until someone saves you... Your bounty is [Rain_bounty] ryo."
	if(src.Rock_bounty>0&&src.z==41)
		GiveDialogue=0
		src<<"You awoke in the Rock Village prison. You can either pay off your Prison dues to go back home, or stay in here until someone saves you... Or of course, you can die in here. Your bounty is [Rock_bounty] ryo."

	if(GiveDialogue)
		src<<"You wake up in the hospital after being badly wounded. Wait in here for 2 minutes before leaving, if you try to relog you have to wait again."


	src.RemoveAllPoisonVars()
	src.Frozen=1;src.FrozenBind="Dead"
	src.sight &= ~(SEE_SELF|BLIND)
	src.icon_state = ""
	src.firing = 0
	src.knockedout = 0
	src.Endurance=src.MEndurance
	src.icon_state=""
	src.Guarding=0
	src.gencounter=0;src.ChakraToFeet=0
	src<<"You begin to come to.";src.SaveK();src.StruggleAgainstDeath=0;src.Struggle=0;src.Stun=0
	src.Vitality+=round(src.Max_Vitality/3);if(src.Vitality>src.Max_Vitality) src.Vitality=src.Max_Vitality
	src.Stamina+=round(src.Max_Stamina/3);if(src.Stamina>src.Max_Stamina) src.Stamina=src.Max_Stamina
	src.Chakra+=round(src.Max_Chakra/3);if(src.Chakra>src.Max_Chakra) src.Chakra=src.Max_Chakra
	src.Bone=src.Max_Bone;src.Blood=src.Max_Blood;src.Organ=src.Max_Organ;src.Burning=0
	src.hunger=0;src.thirst=0
	for(var/obj/HUD/Air/Addd in src.client.screen)
		del(Addd)
	src.Diving=0;src.icon_state=""
	src.underlays=null
	for(var/obj/A in src.underlays)
		if(A.icon=='ShadowX3.dmi')
			del(A)
	var/obj/A=new();A.icon='ShadowX3.dmi';A.pixel_y-=1
	src.underlays+=A
	spawn(1200)
		alert(src,"Do you wish to get out of bed now?","Wake Up")
		src.Frozen=0;src.FrozenBind="";src.Dead=0;src.resting=0;src.icon_state=""
	src.resting=1
	src<<"You rest in the bed."
	src.Frozen=1
	while(src.resting)
		if(src.Vitality<src.Max_Vitality)
			src.Vitality+=(src.Max_Vitality/50)
		if(src.Stamina<src.Max_Stamina)
			src.Stamina+=(src.Max_Stamina/75)
		if(src.ChakraResevoir<src.MaxChakraResevoir)
			src.ChakraResevoir+=(src.MaxChakraResevoir/210)
		sleep(10)

mob/proc/GotoVillageHospital()
	src.Now_In_Chuunin=0;src.Round_Your_On=0
	if(src.Sound_bounty>0&&src.z==5)
		src.Sound_Village_Prison_Tele();return
	if(src.Leaf_bounty>0&&src.z>42&&src.z<46)
		src.Leaf_Village_Prison_Tele();return
	if(src.Rain_bounty>0&&src.z==56||src.Rain_bounty>0&&src.z>=9&&src.z<=10)
		src.Rain_Village_Prison_Tele();return
	if(src.Rock_bounty>0&&src.z==41)
		src.Rock_Village_Prison_Tele();return

	if(src.Village=="Leaf")
		src.LeafVillageHospitalTele()
	if(src.Village=="Rock")
		src.RockVillageHospitalTele()
	if(src.Village=="Rain")
		src.RainVillageHospitalTele()
	if(src.Village=="Sound")
		src.SoundVillateHospitalTele()
	if(src.Village=="Cloud")
		src.CloudVillageHospitalTele()
	if(src.Village=="Missing"||src.Village=="None")
		src.MissingHospitalTele()
mob/proc/Rain_Village_Prison_Tele()
	var/randbed=rand(1,4)
	if(randbed==1)
		src.loc=locate(96,4,56)
	if(randbed==2)
		src.loc=locate(98,4,56)
	if(randbed==3)
		src.loc=locate(96,42,56)
	if(randbed==4)
		src.loc=locate(98,2,56)
mob/proc/Leaf_Village_Prison_Tele()
	var/randbed=rand(1,4)
	if(randbed==1)
		src.loc=locate(8,55,49)
	if(randbed==2)
		src.loc=locate(10,55,49)
	if(randbed==3)
		src.loc=locate(8,52,49)
	if(randbed==4)
		src.loc=locate(10,52,49)
mob/proc/Rock_Village_Prison_Tele()
	var/randbed=rand(1,8)
	if(randbed==1)
		src.loc=locate(71,67,51)
	if(randbed==2)
		src.loc=locate(73,67,51)
	if(randbed==3)
		src.loc=locate(71,64,51)
	if(randbed==4)
		src.loc=locate(73,64,51)

	if(randbed==5)
		src.loc=locate(83,67,51)
	if(randbed==6)
		src.loc=locate(85,67,51)
	if(randbed==7)
		src.loc=locate(83,64,51)
	if(randbed==8)
		src.loc=locate(85,64,51)
mob/proc/Sound_Village_Prison_Tele()
	var/randbed=rand(1,8)
	if(randbed==1)
		src.loc=locate(66,95,3)
	if(randbed==2)
		src.loc=locate(69,95,3)
	if(randbed==3)
		src.loc=locate(66,93,3)
	if(randbed==4)
		src.loc=locate(69,93,3)

	if(randbed==5)
		src.loc=locate(80,95,3)
	if(randbed==6)
		src.loc=locate(82,95,3)
	if(randbed==7)
		src.loc=locate(80,93,3)
	if(randbed==8)
		src.loc=locate(82,93,3)


mob/proc/CloudVillageHospitalTele()
	var/randbed=rand(1,6)
	if(randbed==1)
		src.loc=locate(96,143,17)
	if(randbed==2)
		src.loc=locate(99,143,17)
	if(randbed==3)
		src.loc=locate(102,143,17)
	if(randbed==4)
		src.loc=locate(96,140,17)
	if(randbed==5)
		src.loc=locate(99,140,17)
	if(randbed==6)
		src.loc=locate(102,140,17)
mob/proc/MissingHospitalTele()
	src.loc=locate(50,50,7)
mob/proc/LeafVillageHospitalTele()
	var/randbed=rand(1,14)
	if(randbed==1)
		src.loc=locate(61,12,49)
	if(randbed==2)
		src.loc=locate(66,12,49)


	if(randbed==3)
		src.loc=locate(61,23,49)
	if(randbed==4)
		src.loc=locate(66,23,49)
	if(randbed==5)
		src.loc=locate(74,23,49)
	if(randbed==6)
		src.loc=locate(79,23,49)

	if(randbed==7)
		src.loc=locate(61,34,49)
	if(randbed==8)
		src.loc=locate(66,34,49)
	if(randbed==9)
		src.loc=locate(74,34,49)
	if(randbed==10)
		src.loc=locate(79,34,49)

	if(randbed==11)
		src.loc=locate(61,45,49)
	if(randbed==12)
		src.loc=locate(66,45,49)
	if(randbed==13)
		src.loc=locate(74,45,49)
	if(randbed==14)
		src.loc=locate(79,45,49)


mob/proc/RockVillageHospitalTele()
	var/randbed=rand(1,24)
	if(randbed==1)
		src.loc=locate(3,30,50)
	if(randbed==2)
		src.loc=locate(5,30,50)
	if(randbed==3)
		src.loc=locate(8,30,50)
	if(randbed==4)
		src.loc=locate(10,30,50)
	if(randbed==5)
		src.loc=locate(19,30,50)
	if(randbed==6)
		src.loc=locate(21,30,50)
	if(randbed==7)
		src.loc=locate(24,30,50)
	if(randbed==8)
		src.loc=locate(26,30,50)

	if(randbed==9)
		src.loc=locate(3,43,50)
	if(randbed==10)
		src.loc=locate(5,43,50)
	if(randbed==11)
		src.loc=locate(8,43,50)
	if(randbed==12)
		src.loc=locate(10,43,50)
	if(randbed==13)
		src.loc=locate(19,43,50)
	if(randbed==14)
		src.loc=locate(21,43,50)
	if(randbed==15)
		src.loc=locate(24,43,50)
	if(randbed==16)
		src.loc=locate(26,43,50)

	if(randbed==17)
		src.loc=locate(3,56,50)
	if(randbed==18)
		src.loc=locate(5,56,50)
	if(randbed==19)
		src.loc=locate(8,56,50)
	if(randbed==20)
		src.loc=locate(10,56,50)
	if(randbed==21)
		src.loc=locate(19,56,50)
	if(randbed==22)
		src.loc=locate(21,56,50)
	if(randbed==23)
		src.loc=locate(24,56,50)
	if(randbed==24)
		src.loc=locate(26,56,50)


mob/proc/RainVillageHospitalTele()
	var/randbed=rand(1,16)
	if(randbed==1)
		src.loc=locate(9,96,56)
	if(randbed==2)
		src.loc=locate(11,96,56)
	if(randbed==3)
		src.loc=locate(9,94,56)
	if(randbed==4)
		src.loc=locate(11,94,56)

	if(randbed==5)
		src.loc=locate(20,96,56)
	if(randbed==6)
		src.loc=locate(22,96,56)
	if(randbed==7)
		src.loc=locate(20,94,56)
	if(randbed==8)
		src.loc=locate(22,94,56)

	if(randbed==9)
		src.loc=locate(31,96,56)
	if(randbed==10)
		src.loc=locate(33,96,56)
	if(randbed==11)
		src.loc=locate(31,94,56)
	if(randbed==12)
		src.loc=locate(33,94,56)

	if(randbed==13)
		src.loc=locate(42,96,56)
	if(randbed==14)
		src.loc=locate(44,96,56)
	if(randbed==15)
		src.loc=locate(42,94,56)
	if(randbed==16)
		src.loc=locate(44,94,56)
		/*
	src.resting=1
	src<<"You rest in the bed."
	src.Frozen=1
	while(src.resting)
		if(src.health<src.Max_Vitality)
			src.health+=(src.Max_Vitality/50)
		if(src.stamina<src.Max_Stamina)
			src.stamina+=(src.Max_Stamina/75)
		if(src.ChakraPool<src.MaxChakraPool)
			src.ChakraPool+=(src.MaxChakraPool/210)
		sleep(10)*/
mob/proc/SoundVillateHospitalTele()
	var/randbed=rand(1,14)
	if(randbed==1)
		src.loc=locate(61,12,4)
	if(randbed==2)
		src.loc=locate(66,12,4)


	if(randbed==3)
		src.loc=locate(61,23,4)
	if(randbed==4)
		src.loc=locate(66,23,4)
	if(randbed==5)
		src.loc=locate(74,23,4)
	if(randbed==6)
		src.loc=locate(79,23,4)

	if(randbed==7)
		src.loc=locate(61,34,4)
	if(randbed==8)
		src.loc=locate(66,34,4)
	if(randbed==9)
		src.loc=locate(74,34,4)
	if(randbed==10)
		src.loc=locate(79,34,4)

	if(randbed==11)
		src.loc=locate(61,45,4)
	if(randbed==12)
		src.loc=locate(66,45,4)
	if(randbed==13)
		src.loc=locate(74,45,4)
	if(randbed==14)
		src.loc=locate(79,45,4)
mob/proc
	VariablesTakeAway()
		src.FrozenBind="";src.Frozen=0;src.firing=0
//		src.points=0;src.screwed=0;src.resting=0
//		src.caught=0;src.Shibari=0;src.kubi=0;return
mob/proc//Temporary
	SDelAllJutsu()
//		for(var/obj/Nara/Shibari/K in world)
//			if(K.Owner==src)
//				del(K)
/*		for(var/obj/Jutsu/Elemental/Hyouton/DemonMirror/S in world)
			if(S.Owner==src)
				src.hyoushou=0
				del(S)*/
		return
mob/proc
	FindLoc()
		if(!src)
			return
		FindLoc
		if(src.Village=="Leaf")
			var/ranx=rand(20,140)
			var/rany=rand(20,140)
			src.loc=locate(ranx,rany,2) //For the Leaf Village
			for(var/turf/T in range(0,src))
				if(T.density)
					goto FindLoc
				else
					src<<"good"
		if(src.Village=="Rock")
			var/ranx=rand(40,140)
			var/rany=rand(90,180)
			src.loc=locate(ranx,rany,14) //For the Leaf Village
			for(var/turf/T in range(0,src))
				if(T.density)
					goto FindLoc
				else
					src<<"good"
mob/var/beingdragged = 0
mob/var/tmp
	DragPerson = "None"
	awokefromdrag=0
proc/Dragging(mob/M,mob/A)
	while(A.DragPerson!="None"&&A.Stamina>0&&A.Chakra>0&&!M.awokefromdrag&&M.knockedout||A.DragPerson!="None"&&A.Stamina>0&&A.Chakra>0&&M.Dead)
		if(A.dir==NORTH)
			M.loc = locate(A.x,A.y-1,A.z)
		if(A.dir==SOUTH)
			M.loc = locate(A.x,A.y+1,A.z)
		if(A.dir==WEST)
			M.loc = locate(A.x+1,A.y,A.z)
		if(A.dir==EAST)
			M.loc = locate(A.x-1,A.y,A.z)
		if(A.dir==NORTHWEST)
			M.loc = locate(A.x+1,A.y-1,A.z)
		if(A.dir==NORTHEAST)
			M.loc = locate(A.x-1,A.y-1,A.z)
		if(A.dir==SOUTHWEST)
			M.loc = locate(A.x+1,A.y+1,A.z)
		if(A.dir==SOUTHEAST)
			M.loc = locate(A.x-1,A.y+1,A.z)
		sleep(1)
	A<<"You drop [M]."
	oviewers(A)<<"[A] drops [M]."
	A.DragPerson="None"
	M.beingdragged=0
	M.awokefromdrag=0
	return

mob/GainedAfterLogIn/verb/Drag()
	if(usr.KBunshinOn)
		var/A=usr.controlled
		usr=A
	else
		usr=usr
	if(usr.DragPerson!="None")
		usr.DragPerson="None"
		return
	for(var/mob/M in get_step(src,src.dir))
		if(!M.knockedout&&!M.Dead)
			src<<"You can't drag an awake person!"
			return
		else
			viewers(usr)<<"[src] grabs ahold of [M] and begins dragging him."
			usr.DragPerson = "[M.name]"
			spawn() Dragging(M,usr)
			M.beingdragged=1
			break
mob/proc/Dragz()
	if(src.DragPerson!="None")
		src.DragPerson="None"
		return
	for(var/mob/M in get_step(src,src.dir))
		if(!M.knockedout)
			src<<"You can't drag an awake person!"
			return
		else
			viewers(src)<<"[src] grabs ahold of [M] and begins dragging him."
			src.DragPerson = "[M.name]"
			spawn() Dragging(M,src)
			M.beingdragged=1
			break

mob/proc/Cancel_Jutsu()
/*
	src.RasenganCharge=0
	src.RasenganD=0
	src.Rasenganon=0
	src.Chidorion=0
	src.Raikirion=0
	src.ChidoriCharge=0
	src.ChidoriD=0
	src.ChargedChakraForPunch=0
	src.UserChargingForChakraPunch=0
	src.ChargedChakraForPunch=0
	src.overlays-='Chidori.dmi'
	src.overlays-='Rasengan.dmi'
*/
	if(src.TakenOverBody!="")
		src<<"You release your hold on [src.TakenOverBody]."
		for(var/mob/M in world)
			if(src.TakenOverBody==M)
				M.bcontrolled=null
				M.InYamanaka=0;M.StruggleAgainstYamanaka=0
		src.TakenOverBody="";src.firing=0;src.icon_state="";src.controlled=null
	if(src.GateIn!="")
		src<<"You release the gates."
		src.GateIn=""
		src.icon=null;var/Base='Icons/Player/Base2.dmi'
		Base+=rgb(src.BaseR,src.BaseG,src.BaseB);src.icon=Base
//		src.icon=src.Oicon
		src.overlays-='BEyes.dmi'
		src.Physique=src.Max_Physique
		src.glide_size=0
//		for(var/obj/ReleaseThingy/AXX in src.client.screen)
//			del(AXX)
/*
	if(src.SusanooIn)
		for(var/obj/Jutsu/Uchiha/Susanoo/A in world)
			if(A.Owner==src)
				del(A)
		src.SusanooIn=0
	if(src.Pill!="")
		src<<"You release the pill's effects!"
		src.Pill=""
		src.tai=src.Mtai;src.chakra=src.Mchakra
		for(var/obj/ReleaseThingy/AXX in src.client.screen)
			del(AXX)
	if(src.SunaNoTate)
		for(var/mob/Sand/SunaNoTate/S in world)
			if(S.Owner==src)
				del(S)
*/

/*
	if(src.RaiArmor)
		src.overlays-='Icons/Jutsus/RaiArmor.dmi';src.tempmix='ChakraAura.dmi';src.tempmix+=rgb(224,197,2);var/icon/Q=icon(M.tempmix);src.overlays-=Q;src.RaiArmor=0;src.Touei=0
	src.UsingAmaterasu=0
	for(var/obj/Jutsu/Elemental/Raiton/RairyuuTatsumaki/K in world)
		if(K.Owner==src)
			del(K)
	for(var/mob/Clones/Clone/A in world)
		if(A.Owner==src)
			A.Death(src)
	for(var/obj/Jutsu/Kiro/ShurikenStar/A in world)
		if(A.Owner==src)
			del(A)
*/