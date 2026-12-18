mob/NPC/Teachers/Clans
	Kaji
		Clan="Kaji"
		Village="Leaf"
		rank="Jounin"
		Kaji_Dophus
			name="Kaji, Dophus(NPC)"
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
					for(var/obj/Slots/Skillcards/Sun_Stance/R in usr.Techniques)
						msg="This stance has been our pride for years."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						usr.alreadytalkingtohim=0;return
					msg="I teach the Sun Stance to the Kaji Clan Ninja. It is a powerful stance passed down for years."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(10)
					var/RE=0
					for(var/obj/Passives/Clans/Kaji/Kaji_Pride/D in usr.Passives)
						RE=1
					if(!RE)
						msg="...Though you don't seem to have pride in our Clan. You need a little more time, yes?"
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						usr.alreadytalkingtohim=0;return

					msg="The Sun stance keeps your chakra at a constant flow of Fire. This way you don't need to perform a handseal."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

					var/DoYouHaveChakra=0
					for(var/obj/Passives/Elemental/Fire_Style_Passives/One_With_Fire/D in usr.Passives)
						DoYouHaveChakra++
					if(DoYouHaveChakra>0)
						msg="I'll teach you the technique right now, even. (Sun Stance has been added to your Skillcards.)"
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						sleep(50)
						usr.Give_Skillcard("Sun_Stance")
						usr.alreadytalkingtohim=0//;return
					else
						msg="Hm, you don't seem to be One With Fire yet. Though you may not know what that means yet, I say advance in the arts of Fire and soon you will learn.";usr.alreadytalkingtohim=0;return
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
		Kaji_Natok
			name="Kaji, Natok(NPC)"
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
					var/RE=0
					for(var/obj/Slots/Skillcards/Sun_Stance/R in usr.Techniques)
						RE=1
					if(!RE)
						msg="I teach our fellow Clan Members how to fight. You must be agile and fast and attack swiftly along with utilizing Fire! I teach that to our clan members. Unfortunately, you don't have the Sun Stance do you?"
					else
						msg="I teach our fellow Clan Members how to fight. You must be agile and fast and attack swiftly along with utilizing Fire! I teach that to our clan members.?"

					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(30)
					if(RE)
						msg="Lemme show you. This technique allows you to wrap fire around your feet to attack with it in a rotating burn! It's called Dance Of The Fire Dragon."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						sleep(30)
						var/Dd=0
						for(var/obj/Passives/Clans/Kaji/Kaji_Pride/D in usr.Passives)
							Dd=1
						if(!Dd)
							msg="Though I can tell from your look...You have no pride in our Clan. I can not teach you."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						else
							RE=0
							for(var/obj/Passives/Elemental/Fire_Style_Passives/Dragon_Of_The_South/A in usr.Passives)
								RE++
							if(!RE)
								msg="Oh...You don't seem to be able to use this technique. You must be a Dragon Of The ''South'' if you get my drift."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								sleep(30)
							else
								msg="Watch carefully, as I teach you this technique. (Dance Of The Fire Dragon has been added into your skillcards.)"
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								usr.Give_Skillcard("Dance_Of_The_Fire_Dragon")

					usr.alreadytalkingtohim=0