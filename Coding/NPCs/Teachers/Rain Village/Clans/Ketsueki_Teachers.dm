mob/NPC/Teachers/Clans
	Ketsueki
		Clan="Ketsueki"
		Village="Rain"
		rank="Jounin"
		Ketsueki_Kikyo
			name="Ketsueki, Kikyo(NPC)"
			Gender="Female"
			ClanSpecific=1
			TalkingSFX='GirlMmm.wav'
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


					var/msg="I teach the Ketsueki Ninja how to manipulate Blood. It's a technique all of us can understand, but they just need a little push."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(10)
					var/RE=0
					for(var/obj/Passives/Clans/Ketsueki/Ketsueki_Pride/D in usr.Passives)
						RE=1
					if(!RE)

						msg="...Though you don't seem to have pride in our Clan. You need a little more time, I'm sure."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
					msg="I teach the techniques to learn how to unlock them on their own."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					RE=0
					for(var/obj/Passives/Clans/Ketsueki/Blood_Manipulation/D in usr.Passives)
						RE=1
					if(RE)
						msg="Ah, so you already use Blood Manipulation. Good, good luck on your path."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

					RE=0
					for(var/obj/Passives/Basic/Chakra_Control_Passives/Adept_Chakra_Control/D in usr.Passives)
						RE=1
					if(!RE)

						msg="You'll need a higher Chakra Control to use this technique."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
					RE=0
					for(var/obj/Passives/Basic/Handseal_Passives/Handseal_Mastery/D in usr.Passives)
						RE=1
					if(!RE)

						msg="You'll need to be able to use handseals."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

					msg="Okay, I'll teach you the handseals, pursue the rest of this on your own."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					usr<<"Blood Manipulation added to your Potential Passives."
					usr.PPasives_Add("Clans/Ketsueki/Blood_Manipulation")
					usr.alreadytalkingtohim=0
		Ketsueki_Shikyo
			name="Ketsueki, Shikyo(NPC)"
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


					var/msg="There are up to 100 Seals Vamp originally had, though we have only figured out about 10 of them."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					sleep(10)
					var/RE=0
					for(var/obj/Passives/Clans/Ketsueki/Ketsueki_Pride/D in usr.Passives)
						RE=1
					if(!RE)

						msg="...Though you don't seem to have pride in our Clan. You need a little more time, I'm sure."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
					msg="I teach the techniques to learn how to unlock them on their own."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

					RE=0
					for(var/obj/Passives/Clans/Ketsueki/The_Seal_Of_Vamp/D in usr.Passives)
						RE=1
					if(!RE)

						msg="Strange, you don't have the seals inside of you. I'm unsure how that's even possible, but I'm unable to teach you these techniques..."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return


					RE=0
					for(var/obj/Passives/Basic/Chakra_Control_Passives/Adept_Chakra_Control/D in usr.Passives)
						RE=1
					if(!RE)

						msg="You'll need a higher chakra control to learn anything I can teach you."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return
					RE=0
					for(var/obj/Passives/Clans/Ketsueki/Blood_Manipulation/D in usr.Passives)
						RE=1
					if(!RE)

						msg="You'll have to utilize Blood Manipulation to use any of these techniques, at least to even find the seals in your body. I suggest looking for Ketsueki, Kikyo. She teaches Blood Manipulation."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

					var/list/Choices=list("")
					Choices+="First Seal: Chakra Rejuvication"
					for(var/obj/Slots/Skillcards/First_Seal/Ad in usr.Techniques)
						Choices+="Second Seal: Vampire"
					Choices+="Third Seal: Blood Waterfall"
					for(var/obj/Slots/Skillcards/Third_Seal/Ad in usr.Techniques)
						Choices+="Fourth Seal: Control of One's Blood"

					var/AX=input("What would you like to learn?") in Choices + list("Cancel")
					RE=0
					for(var/obj/Passives/Basic/Handseal_Passives/Handseal_Mastery/D in usr.Passives)
						RE=1
					if(!RE)
						msg="You'll need an understanding of handsigns though..."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

					if(AX=="First Seal: Chakra Rejuvication")
						for(var/obj/Slots/Skillcards/First_Seal/A in usr.Techniques)
							msg="You already know this technique."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

						msg="The first seal allows us to use the iron content of our blood to regenerate our chakra almost instantly. It's dangerous, as it makes you incredibly weak and thirsty. Let me teach you the handsigns."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"


						usr<<"First Seal: Chakra Rejuvication has been added to your Skillcards."
						usr.Give_Skillcard("First_Seal")
					if(AX=="Second Seal: Vampire")
						for(var/obj/Slots/Skillcards/Second_Seal/A in usr.Techniques)
							msg="You already know this technique."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

						msg="The second seal allows you to work the blood content in your body to flow rapidly, allowing to move incredibly fast."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						RE=0
						for(var/obj/Passives/Clans/Ketsueki/Blood_Manipulation_Mastery/DD in usr.Passives)
							RE=DD.Mastery
						if(RE<15)
							msg="You'll need a higher understanding of Blood Manipulation to understand this technique. This technique is hard to find in your blood."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

						usr<<"Second Seal: Vampire has been added to your Skillcards."
						usr.Give_Skillcard("Second_Seal")
					if(AX=="Third Seal: Blood Waterfall")
						for(var/obj/Slots/Skillcards/Third_Seal/A in usr.Techniques)
							msg="You already know this technique."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

						msg="The Third Seal is on every drop of Blood, in which once you activate them the Blood expels from every pore and hole in your body and shoots on the field. It's fairly useful."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						RE=0
						for(var/obj/Passives/Clans/Ketsueki/Blood_Manipulation_Mastery/DD in usr.Passives)
							RE=DD.Mastery
						if(RE<25)
							msg="You'll need a higher understanding of Blood Manipulation to understand this technique. This technique is hard to find in your blood."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						usr<<"Third Seal: Blood Waterfall has been added to your Skillcards."
						usr.Give_Skillcard("Third_Seal")
					if(AX=="Fourth Seal: Control of One's Blood")
						for(var/obj/Slots/Skillcards/Fourth_Seal/A in usr.Techniques)
							msg="You already know this technique."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>";usr.alreadytalkingtohim=0;return

						msg="The Fourth Seal is an incredibly powerful technique. By activating the seal your Chakra Manipulation becomes so heavy and dense that you're able to control another's Blood."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						RE=0
						for(var/obj/Passives/Clans/Ketsueki/Blood_Manipulation_Mastery/DD in usr.Passives)
							RE=DD.Mastery
						if(RE<40)
							msg="You'll need a higher understanding of Blood Manipulation to understand this technique. This technique is hard to find in your blood."
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

						usr<<"Fourth Seal: Control of One's Blood has been added to your Skillcards."
						usr.Give_Skillcard("Fourth_Seal")
					usr.alreadytalkingtohim=0;return