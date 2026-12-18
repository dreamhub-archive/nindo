mob/NPC/Teachers/Village
	Sound
		Village="Sound"
		Clan=""
		rank="Jounin"
		Taijutsu_Styles
			Quick_Fist
				New()
					..()
					spawn()
						src.Generate_Random_Body()
				Yotsuki_Faruko
					name="Yotsuki, Faruko(NPC)"
					Gender="Male"
					Clan="Yotsuki"
					ClanSpecific=0
					TalkingSFX=null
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
						var/msg="I have developed my own way of fighting in the Quick Fist fighting style. The technique is called Mach Punch, utilizing a Quick Fisters quick punching speed. It's all I practice every day, and I have the ability to teach it to anyone I choose."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>."
						sleep(50)
						msg=""
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>."


						usr.alreadytalkingtohim=0

				Yotsuki_Jagumaru
					name="Yotsuki, Jagumaru(NPC)"
					Gender="Male"
					Clan="Yotsuki"
					ClanSpecific=0
					TalkingSFX='WeirdGuyEh.wav'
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
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: For years I have taught the Quick Fist Nin/Taijutsu style to many of ninja. It is a technique passed down amongst the Sound Village ninja created from our old Otokami, Kyrie Eleison.</font></b>"
						sleep(50)
						var/DoYouHaveJyuuken=0
						for(var/obj/Passives/Fighting/Fighting_Styles/Quick_Fist_Passives/Quick_Fist/ASD in usr.Passives)
							DoYouHaveJyuuken=1
						if(DoYouHaveJyuuken)
							var/msg="Very nice. There are several around town who have mastered the Quick Fist styles in interesting ways you can learn from them."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
							usr.alreadytalkingtohim=0;return
						else
							var/DoYouHaveChakra=0
							for(var/obj/Passives/Basic/Attack_Passives/Swift/ASD in usr.Passives)
								DoYouHaveChakra++
							for(var/obj/Passives/Basic/Attack_Passives/Mobile_Fighter/ASD in usr.Passives)
								DoYouHaveChakra++
							if(DoYouHaveChakra>1)
								var/msgs="I can tell a good fighter when I see one. I can teach teach you the Quick Fist Style."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msgs]</font></b>"
								usr<<"(Quick Fist Style added to Potential Passives List.)"
								sleep(50)
								usr.PPasives_Add("Fighting/Fighting_Styles/Quick_Fist_Passives/Quick_Fist")
								usr.alreadytalkingtohim=0//;return
							else
								var/msgs="You're gonna have to be a faster fighter to understand Quick Fist though."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msgs]</font></b>"
								usr.alreadytalkingtohim=0;return

