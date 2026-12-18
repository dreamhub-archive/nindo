mob/NPC/Teachers/Clans
	Nara
		Clan="Nara"
		Village="Leaf"
		rank="Jounin"
		Nara_Shikomaru
			name="Nara, Shikomaru(NPC)"
			Gender="Male"
			ClanSpecific=1
			TalkingSFX='SharpDudeHm.wav'
			New()
				..()
				spawn()
					src.Generate_Random_Body()
			verb
				Command()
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

					for(var/obj/Passives/Clans/Nara/Shadow_Possession/D in usr.Passives)
						usr<<"Shadow Possession Jutsu is our signature jutsu. Be smart when using it.";usr.alreadytalkingtohim=0;return
					usr<<"Shadow Possession Jutsu is the secret art of the Nara Clan passed down through centuries. And I'm the man whom teaches it."
					sleep(50)
					var/DoYouHaveJyuuken=0
					for(var/obj/Passives/Clans/Nara/Nara_Clan_Pride/ASD in usr.Passives)
						DoYouHaveJyuuken++
					if(!DoYouHaveJyuuken)
						usr<<"How can you not have pride in your Clan? I could not teach this to someone so disgraceful to their family.";usr.alreadytalkingtohim=0;return
					var/DoYouHaveChakra=0
					for(var/obj/Passives/Basic/Chakra_Control_Passives/Adequate_Chakra_Control/ASD in usr.Passives)
						DoYouHaveChakra++
					for(var/obj/Passives/Basic/Shape_Manipulation_Passives/Adequate_Shape_Manipulation/ASD in usr.Passives)
						DoYouHaveChakra++
					if(DoYouHaveChakra>1)
						usr<<"Now let's see you perform this handseal."
						var/IDidIt=0
						for(var/obj/Passives/Basic/Handseal_Passives/Handseal_Mastery/AR in usr.Passives)
							IDidIt=AR.Mastery
						if(IDidIt<3)
							usr<<"...You should probably work on your handseals. *shakes his head*"
							usr.alreadytalkingtohim=0;return
						usr<<"Ah, so you can learn this moveset. Very well, I shall teach you. (Check your Passive list.)"
						sleep(50)
						usr.PPasives_Add("Clans/Nara/Shadow_Possession")
						usr.alreadytalkingtohim=0//;return
					else
						usr<<"In order to understand and utilize the Shadow Manipulation Technique, you'll need at least an Adequate Shape Manipulation and Chakra Control.";usr.alreadytalkingtohim=0;return
