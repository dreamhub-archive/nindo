mob/NPC/Teachers/Village
	Sound
		Clans
			Uchiha
				Clan="Uchiha"
				rank="Jounin"
				Uchiha_Prophet
					name="Uchiha, Prophet(NPC)"
					Gender="Male"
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
					var/msg="Fire is the essense of the Uchiha Clan. It is considered a great passing once you learn the Phoenix Fire... In fact, take this."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(50)
					if(locate(/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu in usr.Items))
						msg="Oh wait, it looks as if you already have this. Nevermind then."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						usr.alreadytalkingtohim=0;return
					if(locate(/obj/Slots/Skillcards/Phoenix_Fire in usr.Techniques))
						msg="Though your eyes tell me you already know this technique. Stay strong."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						usr.alreadytalkingtohim=0;return
					var/DoYouHaveJyuuken=0
					for(var/obj/Passives/Clans/Uchiha/Uchiha_Pride/ASD in usr.Passives)
						DoYouHaveJyuuken=1
					if(DoYouHaveJyuuken)
						DoYouHaveJyuuken=0
						for(var/obj/Passives/Elemental/Fire_Style_Passives/Fire_Style/ASdD in usr.Passives)
							DoYouHaveJyuuken=1
						if(DoYouHaveJyuuken)
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu/R=new()
							usr.Items+=R
							usr<<"The Phoenix Fire Technique Scroll has been placed in your inventory!"
							usr.alreadytalkingtohim=0;return
						else
							msg="You should have an affinity for fire for this though. Shame on you for not."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
							usr.alreadytalkingtohim=0;return
					else
						msg="Have some pride in your own Clan!"
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						usr.alreadytalkingtohim=0;return
					usr.alreadytalkingtohim=0;return