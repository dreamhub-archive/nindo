mob/NPC/Teachers/Village
	Rock
		Clan=""
		Village="Rock"
		rank="Jounin"
		Puppet_Master
			Torin
				name="Torin(NPC)"
				Gender="Male"
				ClanSpecific=0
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

						var/msg="Puppets are an ancient art of combat that has lineage for years and years."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						var/DoYouHavePuppet=0
						for(var/obj/Passives/Ninjutsu/Puppet_Master_Passives/Puppet_Master/ASD in usr.Passives)
							DoYouHavePuppet=1
						if(!DoYouHavePuppet)
							msg<<"I can teach you the ways..."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

							var/GotIt=0
							for(var/obj/Passives/Basic/Chakra_Control_Passives/Advanced_Chakra_Control/A in usr.Passives)
								GotIt=1
							if(!GotIt)
								msg="Though your Chakra Control isn't Advanced enough to learn how to do this.";usr.alreadytalkingtohim=0;return
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

							msg="Watch carefully."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
							usr<<"Puppet Master Passive added into your Potential Passives List.)"
							usr.PPasives_Add("Ninjutsu/Puppet_Master_Passives/Puppet_Master")
						else
							msg="You should be able to learn and experience with your Puppet on your own, just be sure to actually buy a Puppet. They are quite expensive."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						usr.alreadytalkingtohim=0;return