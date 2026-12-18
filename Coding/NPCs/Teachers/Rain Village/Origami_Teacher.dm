mob/NPC/Teachers/Village
	Rain
		Village="Rain"
		Clan=""
		Jutsu_Teachers
			Fuuma_Shira
				name="Fuuma, Shira(NPC)"
				Gender="Female"
				VillageSpecific=0
				TalkingSFX='GirlMmm.wav'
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
					var/msg=""
					for(var/obj/Passives/Ninjutsu/Origami_Passives/Origami_Jutsu/D in usr.Passives)
						msg="I must say, you may become a better artist than me someday."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						usr.alreadytalkingtohim=0;return
					for(var/obj/Passives/Ninjutsu/Origami_Passives/Origami_Jutsu/D in usr.Potential_Passives)
						msg="Good luck learning the technique. Be sure to buy constant supplies of Paper though, an artist spends more money on their materials than the money they earn!"
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						usr.alreadytalkingtohim=0;return

					msg="Don't mind me, I'm just experimenting with my art."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(50)
					var/DoYouHaveJyuuken=0
					for(var/obj/Passives/Basic/Art_Passives/Artist/ASD in usr.Passives)
						DoYouHaveJyuuken=1
					if(DoYouHaveJyuuken)
						msg="So you're an artist, eh?";sleep(5)
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						msg="Well are you experienced in Origami, the art of Folding Paper?"
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						var/If=0
						for(var/obj/Passives/Basic/Art_Passives/Origami/DDD in usr.Passives)
							If=1
						if(If)
							msg="Ah yes! I can teach you something you may be interested in. It's Origami Based Jutsu, allowing you to fold your Origami with your own chakra and propel them as projectiles. Useful right? You just let your creativity flow and run!"
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

							sleep(10)
							var/T=0
							for(var/obj/Passives/Basic/Art_Passives/Origami/Origami_Ninja/DAR in usr.Passives)
								T=1
							if(!T)
								msg="Though you don't seem like you really want it as a fighting style. You should be a Origami Ninja."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

							T=0
							for(var/obj/Passives/Basic/Chakra_Control_Passives/Adequate_Chakra_Control/DAR in usr.Passives)
								T=1
							if(T)
								msg="And you have Adequate Chakra Control. Then let's get this show on the road."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

								sleep(10)
								usr.PPasives_Add("Ninjutsu/Origami_Passives/Origami_Jutsu");usr<<"Origami Jutsu Passive has been added to your Potential Passives."
								msg="I've shown you everything I can. Now it's up to you to learn from it and experiment with it. An artist is their own person."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

								usr.alreadytalkingtohim=0;return
							else
								usr<<"I don't think your chakra control is good enough to learn this, though.";usr.alreadytalkingtohim=0;return
						else
							msg="Well, you should I guess. It's a very nice art style."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

							usr.alreadytalkingtohim=0;return
					else
						usr<<"Though art is a talent not everyone has.";usr.alreadytalkingtohim=0;return

