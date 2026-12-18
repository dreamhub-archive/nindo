mob/NPC/Teachers/Clans
	Yamanaka
		Clan="Yamanaka"
		Village="Leaf"
		rank="Jounin"
		Yamanaka_Inomaru
			name="Yamanaka, Inomaru(NPC)"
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

					for(var/obj/Passives/Clans/Yamanaka/Mind_Transfer/D in usr.Passives)
						usr<<" Mind Transfer Jutsu can potentially back fire if you're not careful...So be careful.";usr.alreadytalkingtohim=0;return
					usr<<"Mind Transfer Jutsu is a powerful jutsu passed down through centuries of our Clan. And I'm the man whom teaches it."
					sleep(50)
					var/DoYouHaveJyuuken=0
					for(var/obj/Passives/Clans/Yamanaka/Yamanaka_Pride/ASD in usr.Passives)
						DoYouHaveJyuuken++
					if(!DoYouHaveJyuuken)
						usr<<"How can you not have pride in your Clan? I could not teach this to someone so disgraceful to their family.";usr.alreadytalkingtohim=0;return
					var/DoYouHaveChakra=0
					for(var/obj/Passives/Genjutsu/Genjutsu_Passives/Controlling_Chakra/ASD in usr.Passives)
						DoYouHaveChakra++
					if(DoYouHaveChakra>0)
						usr<<"Now let's see you perform this handseal."
						var/IDidIt=0
						for(var/obj/Passives/Basic/Handseal_Passives/Handseal_Mastery/AR in usr.Passives)
							IDidIt=AR.Mastery
						if(IDidIt<3)
							usr<<"...You should probably work on your handseals. *shakes his head*"
							usr.alreadytalkingtohim=0;return
						usr<<"Ah, so you can learn this. Very well, I shall teach you. (Check your Passive list.)"
						sleep(50)
						usr.PPasives_Add("Clans/Yamanaka/Mind_Transfer")
						usr.alreadytalkingtohim=0//;return
					else
						usr<<"In order to utilize this technique, you should have Controlling Chakra. I don't see that you can use this yet.";usr.alreadytalkingtohim=0;return
