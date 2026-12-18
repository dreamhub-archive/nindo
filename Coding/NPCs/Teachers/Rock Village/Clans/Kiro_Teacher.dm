mob/NPC/Teachers/Clans
	Kiro
		Clan="Kiro"
		Village="Rock"
		rank="Jounin"
		Kiro_Memphis
			name="Kiro, Memphis(NPC)"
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

					for(var/obj/Passives/Clans/Kiro/Spiraling_Star/R in usr.Passives)
						usr<<"This technique is the pride of the Kiro Clan. Many have found different ways of using it, I hope you can too.";usr.alreadytalkingtohim=0;return
					usr<<"Hmm..Your eyes tell me you're ready for this!"
					sleep(10)
					var/RE=0
					for(var/obj/Passives/Clans/Kiro/Kiro_Pride/D in usr.Passives)
						RE=1
					if(!RE)
						usr<<"...Though you don't seem to have pride in our Clan. You need a little more time, yes?";usr.alreadytalkingtohim=0;return
					RE=0
					for(var/obj/Passives/Basic/Shape_Manipulation_Passives/Adequate_Shape_Manipulation/D in usr.Passives)
						RE++
					for(var/obj/Passives/Basic/Chakra_Control_Passives/Adequate_Chakra_Control/D in usr.Passives)
						RE++
					if(RE<2)
						usr<<"...But your technique with chakra needs work.";usr.alreadytalkingtohim=0;return

					usr<<"The Spiraling Star technique is a technique passed down the Kiro Family Line...Here are the handsigns...I advice you to try it and look into it!"
					var/IDidIt=0
					for(var/obj/Passives/Basic/Handseal_Passives/Handseal_Mastery/AR in usr.Passives)
						IDidIt=AR.Mastery
					if(IDidIt<3)
						usr<<"...You should probably work on your handseals. *shakes his head*"
					usr.PPasives_Add("Clans/Kiro/Spiraling_Star")
					usr<<"(Check your Passives.)"
					usr.alreadytalkingtohim=0