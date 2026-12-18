mob/proc/Check()//Runs this proc as the player logins.
	if(src.client)
		if(!(src.name in src.namesknown))
			src.namesknown+=src.name
		if(Chuunin_Commenced==0&&src.Now_In_Chuunin||Chuunin_Commenced==0&&src.Round_Your_On)
			src.Now_In_Chuunin=0;src.Round_Your_On=0
		src.AddBasicHud()
		src.glide_size=0
		src.invisibility=0
		src.density=1
		if(src.PassiveLimit==30)
			src.PassiveLimit=40
			src.Reached50=0
		if(src.YearBorn==-10)
			src.YearBorn=2990
		if(src.DateBorn==null)
			src.DateBorn=rand(1,28)
		src.verbs+=typesof(/mob/GainedAfterLogIn/verb)
		for(var/obj/Screener/WhereTheBaseIs/A in src.client.screen)
			del(A)
		src<<"<b>To keep in track with updates, go to this link: http://s8.zetaboards.com/NarutoFinalFight/forum/3005680/"

		src.HasHiddenScroll=0//Makes sure they never have the Hidden Ninja Scroll Ever
		for(var/obj/Hidden_Ninja_Scroll/H in src.contents)
			del(H)

		src.Physique=src.Max_Physique
		src.Capacity=src.Max_Capacity
		src.Control=src.Max_Control
		src.Endurance=src.MEndurance

		if(src.mangC=="")
			src.mangC=pick("itachi","sasuke","kakashi"/*,"argon","gridlock"*/,"madara","izuna"/*,"shisui"*/)
			if(src.mangC=="kakashi")
				for(var/obj/Passives/Clans/Uchiha/Mangekyo_Sharingan/A in src.Passives)
					src.mangC="madara"

		if(src.SecondName!="")
			src.name="[src.SecondName], [src.FirstName]"
		else
			src.name=src.FirstName

		if(!src.target == null)
			src.DeleteTarget()



		src.Give_Starting_Passives()
		src.Passive_Variable_Transfer()
		src.Feral_Rage()
		src.RegenerationProc()
		src.Poisoning()
		src.DeleteMultipleCopySkillCards()

		for(var/obj/Inventory/Gear/FF in src.Clothing)
			if(FF.Equipped&&FF.VillageSpeaker)
				src.verbs+=typesof(/mob/Village/verb)
		redo
		if(src.knockedout)
			if(src.attacker)
				var/mob/M=src.attacker
				if(M)
					src.DeathStruggle(M)
				else
					src.attacker=""
					goto redo
			else
				MER
				spawn(300)
					if(!src.beingdragged&&src.StruggleAgainstDeath<=0&&!src.Dead)
						src.sight &= ~(SEE_SELF|BLIND);src.icon_state = ""
						src.Frozen = 0;src.firing = 0
						src.knockedout = 0;src.Endurance=src.MEndurance
						src.Frozen=0;src.icon_state=""
						src.Guarding=0;src.gencounter=0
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
							goto MER
		if(src.Dead)
			src.Respawn()
			src.GotoVillageHospital()


		src.UpdateQuickSlots()
		src.AutoSave()



mob/proc/HungerAd()
	if(src.hunger<100&&!src.Vampire)
		src.hunger+=1
		if(src.hunger>100)
			src.hunger=100
		if(src.hunger>=50)
			if(src.hunger>=80)
				if(prob(40)) src<<"You're really hungry! If you reach 100% hunger, you're going to start taking Organ Damage!"
			else
				if(prob(40)) src<<"You're feeling slightly hungry."
	spawn(12000)
		src.HungerAd()
mob/proc/ThirstAd()
	if(src.thirst<100)
		if(src.Vampire)
			src.thirst+=4-(src.Thirst_Hold)
		src.thirst+=1
		if(src.thirst>100&&!src.Vampire)
			src.thirst=100
		if(src.thirst>=50)
			if(src.thirst>=80)
				if(prob(40))
					src<<"You're really thirsty! If you knock out at 100% thirst, you're going to start taking Organ Damage!"
			else
				if(prob(40)) src<<"You're feeling slightly thirsty."
	spawn(9000)
		src.ThirstAd()


