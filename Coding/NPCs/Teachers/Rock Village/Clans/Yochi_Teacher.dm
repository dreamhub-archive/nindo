mob/NPC/Teachers/Clans
	Yochi
		Clan="Yochi"
		Village="Rock"
		rank="Jounin"
		Yochi_Roc
			name="Yochi, Roc(NPC)"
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

					for(var/obj/Slots/Skillcards/Terra_Stance/R in usr.Techniques)

						var/msgx="This stance has been our pride for years."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msgx]</font></b>"
						usr.alreadytalkingtohim=0;return
					var/msg="The Terra stance is a powerful stance signature to the Yochi Clan that allows us to bend the earth itself, as if we were the earth."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(10)
					var/RE=0
					for(var/obj/Passives/Clans/Yochi/Yochi_Pride/D in usr.Passives)
						RE=1
					if(!RE)

						msg="...Though you don't seem to have pride in our Clan. You need a little more time, yes?";usr.alreadytalkingtohim=0;return
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					msg="The Terra stance is a way of taking strength in the earth. With it you can perform Earth techniques without handseals."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					var/DoYouHaveChakra=0
					for(var/obj/Passives/Elemental/Earth_Style_Passives/One_With_Earth/D in usr.Passives)
						DoYouHaveChakra++
					if(DoYouHaveChakra>0)
						msg="I'll teach you the technique right now, even."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						usr<<"(Terra Stance has been added to your Skillcards.)"
						sleep(50)
						usr.Give_Skillcard("Terra_Stance")
						usr.alreadytalkingtohim=0//;return
					else
						msg="Hm, you don't seem to be One With Earth yet. Though you may not know what that means yet, I say advance in the arts of Earth and soon you will learn.";usr.alreadytalkingtohim=0
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
