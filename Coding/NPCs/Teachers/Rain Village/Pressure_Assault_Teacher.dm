mob/NPC/Teachers/Village
	Rain
		Clan=""
		rank="Jounin"
		Taijutsu_Styles
			Pressure_Assault
				Ketsueki_Edva
					name="Ketsueki, Edva(NPC)"
					Gender="Male"
					Clan="Ketsueki"
					ClanSpecific=0
					TalkingSFX='WeirdGuyEh.wav'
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
						var/msg="The Pressure Assault style was created by the great Amekoutei, Phoenix. It is a fighting style that utilizes the pressure points of the body and attacking enemies where they are most vulnerable."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						sleep(25)
						var/DoYouHaveJyuuken=0
						for(var/obj/Passives/Fighting/Fighting_Styles/Pressure_Assault_Passives/Pressure_Assault/ASD in usr.Passives)
							DoYouHaveJyuuken=1
						if(DoYouHaveJyuuken)
							msg="Understanding the body is understanding the fight."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
						else
							var/DoYouHaveChakra=0
							for(var/obj/Passives/Ninjutsu/Medical_Passives/Human_Biology/ASD in usr.Passives)
								DoYouHaveChakra++
							for(var/obj/Passives/Basic/Attack_Passives/Swift/ASD in usr.Passives)
								DoYouHaveChakra++
							if(DoYouHaveChakra>1)
								msg="You seem to know your knowledge on the human body well enough. I can teach teach you the Pressure Assault Style. (Pressure Assault added to Potential Passives List.)"
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								sleep(25)
								usr.PPasives_Add("Fighting/Fighting_Styles/Pressure_Assault_Passives/Pressure_Assault")
								usr.alreadytalkingtohim=0//;return
							else
								msg="You'll need a better understanding of the Human Body, and of course fast reflexes."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								usr.alreadytalkingtohim=0;return
