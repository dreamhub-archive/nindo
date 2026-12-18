
mob
	Village
		Prisons
			Stamina=5000
			Max_Stamina=5000
			Vitality=5000
			Max_Vitality=5000
			Frozen=1
			density=1
			layer=5
			FrozenBind="Prison"
			Endurance=1000
			MEndurance=1000
			icon='PrisonBars.dmi'
			New()
				..()
				while(src)
					if(src.Chakra<0)
						src.Chakra=0
					if(src.Stamina<0)
						var/D=src.Stamina*-1
						src.Stamina=0
						src.Vitality-=D
					src.Frozen=1;src.FrozenBind="Prison"
					src.Death(src)
					sleep(150)
			Death(mob/Mr)
				if(src.Vitality<=0&&src.icon_state!="dead")
					src.density=0;src.layer=3
					src.icon_state="dead"
					src.Frozen=1;src.FrozenBind="Prison"
					for(var/mob/M in world)
						for(var/obj/Communication_Tower/B in towers)
							if(B.Village==src.Village&&B.z==M.z)
								if(M.VillageGPS)
									M<<"<font color = #BB0EDA>Village Information:</font> One of the prison bars have been broken!"
					spawn(600)
						src.density=1;src.layer=5
						src.icon_state="";src.Vitality=src.Max_Vitality;src.Stamina=src.Max_Stamina
						src.Frozen=1;src.FrozenBind="Prison"
						for(var/mob/M in world)
							for(var/obj/Communication_Tower/B in towers)
								if(B.Village==src.Village&&B.z==M.z)
									if(M.VillageGPS)
										M<<"<font color = #BB0EDA>Village Information:</font> The prison bars have rebuilt themselves."
			verb
				Command()
					set src in oview(1)
					set name="Command"
					set hidden=1
					if(usr.alreadytalkingtohim||src.icon_state=="dead")
						return
					usr.alreadytalkingtohim=1
					if(src.Village=="Leaf")
						if(usr.Leaf_bounty>0)
							switch(input(usr,"You owe the Leaf Village [usr.Leaf_bounty] for the actions you've performed against it. Would you like to pay it off to be sent home?","Bounty") in list("Yes","No"))
								if("Yes")
									if(usr.Ryo<usr.Leaf_bounty)
										usr<<"You don't have enough money!";..()
									else

										usr.Ryo-=usr.Leaf_bounty;LeafVillagePool+=usr.Leaf_bounty
										usr<<"Your bounty has been taken away now that the dues are paid.";usr.Leaf_bounty=0
										usr<<"You've been teleported back to your Village.";usr.GotoVillageHospital()

					if(src.Village=="Rock")
						if(usr.Rock_bounty>0)
							switch(input(usr,"You owe the Rock Village [usr.Rock_bounty] for the actions you've performed against it. Would you like to pay it off to be sent home?","Bounty") in list("Yes","No"))
								if("Yes")
									if(usr.Ryo<usr.Rock_bounty)
										usr<<"You don't have enough money!";..()
									else

										usr.Ryo-=usr.Rock_bounty;RockVillagePool+=usr.Rock_bounty
										usr<<"Your bounty has been taken away now that the dues are paid.";usr.Rock_bounty=0
										usr<<"You've been teleported back to your Village.";usr.GotoVillageHospital()
					if(src.Village=="Sound")
						if(usr.Sound_bounty>0)
							switch(input(usr,"You owe the Sound Village [usr.Sound_bounty] for the actions you've performed against it. Would you like to pay it off to be sent home?","Bounty") in list("Yes","No"))
								if("Yes")
									if(usr.Ryo<usr.Sound_bounty)
										usr<<"You don't have enough money!";..()
									else

										usr.Ryo-=usr.Sound_bounty;SoundVillagePool+=usr.Sound_bounty
										usr<<"Your bounty has been taken away now that the dues are paid.";usr.Sound_bounty=0
										usr<<"You've been teleported back to your Village.";usr.GotoVillageHospital()
					if(src.Village=="Rain")
						if(usr.Rain_bounty>0)
							switch(input(usr,"You owe the Rain Village [usr.Rain_bounty] for the actions you've performed against it. Would you like to pay it off to be sent home?","Bounty") in list("Yes","No"))
								if("Yes")
									if(usr.Ryo<usr.Rain_bounty)
										usr<<"You don't have enough money!";..()
									else

										usr.Ryo-=usr.Rain_bounty;RainVillagePool+=usr.Rain_bounty
										usr<<"Your bounty has been taken away now that the dues are paid.";usr.Rain_bounty=0
										usr<<"You've been teleported back to your Village.";usr.GotoVillageHospital()

					usr.alreadytalkingtohim=0




obj/Seals
	icon='Interior.dmi'
	icon_state="Seal"
	New()
		src.icon_state=pick("Seal","Seal2","Seal3")
		src.pixel_x+=rand(0,24)
		src.pixel_y+=rand(0,24)
		..()
	Chakra_Suppressor_Seals
		New()
			..()
			for(var/mob/M in oview(11))
				M.Chakra=0
			sleep(10)
		Prison_Chakra_Suppressor_Seals
			var/Village=""
			proc
				ShockEffect()
					for(var/mob/M in oview(11))
						if(M.Chakra==0)
							M.Vitality=0;M.Stamina=0

	Drainer_Seals
		Prison_Chakra_Drainer_Seals
			var/Village=""
			verb
				Command()
					set src in oview(1)
					set name="Command"
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					usr.Handseals(40)
					if(usr.HandsSlipped)
						usr.alreadytalkingtohim=0;return
					usr<<"You activate the Seals within the Prison to knockout the enemy."
					for(var/obj/Seals/Chakra_Suppressor_Seals/Prison_Chakra_Suppressor_Seals/D in world)
						if(D.Village==src.Village)
							D.ShockEffect()