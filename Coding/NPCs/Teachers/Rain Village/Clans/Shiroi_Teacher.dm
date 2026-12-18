mob/NPC/Teachers/Clans
	Shiroi
		Clan="Shiroi"
		Village="Rain"
		rank="Jounin"
		Shiroi_Artemis
			name="Shiroi, Artemis(NPC)"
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

					for(var/obj/Slots/Skillcards/Crystal_Ice_Mirrors/R in usr.Techniques)

						var/msgx="This technique is famed by a lot of Ice users. I'm not too sure where it came from, but it has legends predating our oldest history books called The Legend of the Naruto Bridge."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msgx]</font></b>"
						usr.alreadytalkingtohim=0;return
					var/msg="Crystal Ice Mirrors is a technique that I teach, to pass on to the next generation of the Clan. It's been in our Clan for years for anyone adept in Ice Mastery, and Speed."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(10)
					var/RE=0
					for(var/obj/Passives/Clans/Shiroi/Shiroi_Pride/D in usr.Passives)
						RE=1
					if(!RE)
						msg="...Though you don't seem to have pride in our Clan. That's pretty disrespectful."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

					msg="Crystal Ice Mirrors is a powerful Ice Style technique that gathers the ice around you to create mirrors of ice. Using your fast movement, the user can move through them."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

					RE=0
					for(var/obj/Passives/Elemental/Ice_Style_Passives/Surrounding_Cold/D in usr.Passives)
						RE=1
					if(!RE)
						msg="You'll need to be able to surround an area with cold though in order to work this technique."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return


					msg="Carefully watch my handseals."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					RE=0
					for(var/obj/Passives/Basic/Handseal_Passives/Handseal_Mastery/D in usr.Passives)
						RE=1
					if(!RE)

						msg="You'll need to be able to use handseals."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
					RE=0
					for(var/obj/Passives/Basic/Shushin_Passives/Body_Flicker/D in usr.Passives)
						RE=1
					if(!RE)

						msg="You should be able to utilize Body Flicker."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

					usr<<"(Crystal Ice Mirrors was added into your Skillcards.)"
					usr.Give_Skillcard("Crystal_Ice_Mirrors")
					usr.alreadytalkingtohim=0
