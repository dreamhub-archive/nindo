mob/NPC/Teachers/Village
	Sound
		Kenjutsu_Styles
			Camellia_Dance
				Kaguya_Jigor
					name="Kaguya, Jigor(NPC)"
					Gender="Male"
					Clan="Kaguya"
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

					var/msg="The Kaguya Clan is a Clan of noble Warriors! This is in our Blood, but we aren't stupid fighters. I can teach you the way of the Camellia, and the way of the Sword."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(50)
					var/DoYouHaveJyuuken=0
					for(var/obj/Passives/Fighting/Fighting_Styles/Camellia_Dance_Passives/Dance_Of_The_Camellia/ASD in usr.Passives)
						DoYouHaveJyuuken=1
					if(DoYouHaveJyuuken)
						msg="Though it looks like you already know it."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					else
						var/DoYouHaveChakra=0
						for(var/obj/Passives/Weapon/Kenjutsu_Passives/Quick_Swordsman/ASD in usr.Passives)
							DoYouHaveChakra++
						if(DoYouHaveChakra>0)
							msg="Camellia Dance is a fighting style done with the sword in which the user utilizes rapid, striking attacks that will disorient an enemy and break their guards and defenses leaving them open for attack. Try it out!"
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

							usr<<"(Camellia Dance added to Potential Passives List.)"
							usr.PPasives_Add("Fighting/Fighting_Styles/Camellia_Dance_Passives/Dance_Of_The_Camellia")
							usr.alreadytalkingtohim=0//;return
						else
							msg="You'll need a better understanding of Kenjutsu, though. You have to be Fast!"
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
							usr.alreadytalkingtohim=0
