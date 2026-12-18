mob/NPC/Teachers/Clans
	Akimichi
		Clan="Akimichi"
		Village="Leaf"
		rank="Jounin"
		Akimichi_Subway
			name="Akimichi, Subway(NPC)"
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
					var/msg=""
					for(var/obj/Passives/Clans/Akimichi/Body_Expansion/D in usr.Passives)
						msg="Be sure to keep your diet healthy with a constant supply of Calories! I mean it."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

					msg="Body Expansion is a technique that was passed down the ages by my Clan. By generating Chakra and converting our Calories, we can increase the size of our body! Yes yes!"
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

					sleep(50)
					var/DoYouHaveJyuuken=0
					for(var/obj/Passives/Clans/Akimichi/Akimichi_Pride/ASD in usr.Passives)
						DoYouHaveJyuuken++

					if(!DoYouHaveJyuuken)
						msg="How can you not have pride in your Clan? I could not teach this to someone so disgraceful to their family."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

					var/DoYouHaveChakra=0
					for(var/obj/Passives/Basic/Chakra_Control_Passives/Adequate_Chakra_Control/ASD in usr.Passives)
						DoYouHaveChakra++
					if(DoYouHaveChakra>0)
						var/IDidIt=0
						for(var/obj/Passives/Basic/Handseal_Passives/Handseal_Mastery/AR in usr.Passives)
							IDidIt=AR.Mastery
						if(IDidIt<3)
							msg="...You should probably work on your handseals. *shakes his head*"
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
						msg="Ah, so you can learn this move. Very well, I shall teach you. (Check your Passive list.)"
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						sleep(50)
						usr.PPasives_Add("Clans/Akimichi/Body_Expansion")
						usr.alreadytalkingtohim=0//;return
					else
						msg="Though you must have Adequate Chakra Control to be able to change the Chakra Formation of your Calories.";usr.alreadytalkingtohim=0
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
		Akimichi_Rono
			name="Akimichi, Rono(NPC)"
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
					var/msg=""
					for(var/obj/Passives/Clans/Akimichi/Human_Boulder/D in usr.Passives)
						msg="Roll roll roll!!! Scream that as you roll...It makes it stronger. No srs."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
					msg="Human Boulder is a technique that allows you to roll at high fast pace speeds while you're in Expanded mode. Really well for the Akimichi Clan, amirite? Guessing you came to learn from me though."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(50)
					var/DoYouHaveJyuuken=0
					for(var/obj/Passives/Clans/Akimichi/Body_Expansion/D in usr.Passives)
						DoYouHaveJyuuken=1
					if(DoYouHaveJyuuken>0)
						msg="Ah, so you can learn this move. Very well, I shall teach you. (Check your Passive list.)"
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						sleep(50)
						usr.PPasives_Add("Clans/Akimichi/Human_Boulder")
						usr.alreadytalkingtohim=0//;return
					else
						msg="First you must know Body Expansion though..."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
