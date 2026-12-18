mob/NPC/Teachers/Village
	Rain
		Village="Rain"
		Jutsu_Teachers
			Fuuma_Taro
				name="Fuuma, Tara(NPC)"
				Clan="Fuuma"
				rank="Jounin"
				Gender="Female"
				VillageSpecific=1
				TalkingSFX='GirlMmm.wav'
				New()
					..()
					spawn()
						src.Generate_Random_Body()
				verb/Command()
					set src in oview(1)
					set name="Command"
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					usr.alreadytalkingtohim=1
					usr<<sound('SFX/LookAtTheExtra.wav')
					usr<<sound(TalkingSFX)
					if(src.VillageSpecific)
						if(usr.Village!=src.Village)
							usr<<"[src] says hello but stops the conversation there.";usr.alreadytalkingtohim=0;return
						if(src.ClanSpecific)
							if(usr.Clan!=src.Clan)
								usr<<"[src] says hello but stops the conversation there.";usr.alreadytalkingtohim=0;return

					var/msg="The Fuuma Clan Tattoo is available for members of the Hidden Rain Village whom have shown their loyalty. Or of course the Clan Members, by having this permanent tattoo they can be tracked by the Rain Village forever, by us."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(50)
					for(var/obj/Passives/Clans/Fuuma/Fuuma_Tattoo/D in usr.Passives)
						usr.alreadytalkingtohim=0;return
					if(usr.VMorale>40)
						msg="I can give you this tattoo right now, if you'd like. You have shown your loyalty to your Rain Village."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						switch(input(usr,"Are you sure you would like the Fuuma Clan Tattoo? This is irremovable and will be with you for life! It costs 5 Passive Points to get, and you can get it as long as you have a passive space.","Tattoo") in list("Yes","No"))
							if("Yes")
								switch(input(usr,"Are you positive?! This may be a bad idea!?","") in list("Yes","No"))
									if("Yes")
										var/Count=0
										for(var/obj/Passives/A in usr.Passives)
											Count++
										if(Count>49)
											usr<<"You've already learned 50 Passives! You've reached your limit!";usr.alreadytalkingtohim=0;return

										if(usr.PassivePoints<5)
											usr<<"You don't have enough Passive Points!";usr.alreadytalkingtohim=0;return
										usr.PassivePoints-=5
										msg="This may sting a little, hold on."
										usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
										usr<<"The Fuuma Clan Tattoo has been added to your body. (Passives)"
										usr.Give_Passive("Clans/Fuuma/Fuuma_Tattoo")
					else
						msg="You haven't seem to proven your Village Morale quite yet, though."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					usr.alreadytalkingtohim=0;return
			Fuuma_Soppa
				name="Fuuma, Soppa(NPC)"
				Clan="Fuuma"
				rank="Jounin"
				Gender="Female"
				VillageSpecific=1
				TalkingSFX='GirlMmm.wav'
				New()
					..()
					spawn()
						src.Generate_Random_Body()
				verb/Command()
					set src in oview(1)
					set name="Command"
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					usr.alreadytalkingtohim=1
					usr<<sound('SFX/LookAtTheExtra.wav')
					usr<<sound(TalkingSFX)
					if(src.VillageSpecific)
						if(usr.Village!=src.Village)
							usr<<"[src] says hello but stops the conversation there.";usr.alreadytalkingtohim=0;return
						if(src.ClanSpecific)
							if(usr.Clan!=src.Clan)
								usr<<"[src] says hello but stops the conversation there.";usr.alreadytalkingtohim=0;return

					var/msg="The Fuuma Clan is exceptional in Summonings. We have a whole bundle of techniques we teach to anyone whom has our tattoo."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(50)
					var/DoYouHaveJyuuken=0
					for(var/obj/Passives/Clans/Fuuma/Fuuma_Tattoo/ASD in usr.Passives)
						DoYouHaveJyuuken=1

					if(DoYouHaveJyuuken)
						msg="Ah, so you have the Fuuma Clan Tattoo. Then I can teach you the Fuuma Teleportation technique. Fuuma, Rogu is in constant meditation and he helps summon anyone on the contract if their headband is on and they're calling. I can teach you how to do it, though only Summoners can understand it."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						DoYouHaveJyuuken=0
						for(var/obj/Passives/Basic/Chakra_Control_Passives/Chakra_Signal/A in usr.Passives)
							DoYouHaveJyuuken=1
						if(DoYouHaveJyuuken)
							msg="Watch these handseals carefully."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
							usr<<"Fuuma Teleportation added to your Skillcards."
							usr.Give_Skillcard("Fuuma_Teleportation")
						else
							msg="You don't have an understanding of Chakra Signals yet. I don't think you're capable of being Reversed Summoned. Take a look at your Chakra Control."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					else
						msg="Though this technique is only available to loyal members of the Rain Village whom have been tatted with the Fuuma Clan Tattoo."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"



					usr.alreadytalkingtohim=0;return