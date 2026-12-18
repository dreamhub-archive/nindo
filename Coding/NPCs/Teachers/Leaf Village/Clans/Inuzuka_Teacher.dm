mob/NPC/Teachers/Clans
	Inuzuka
		Clan="Inuzuka"
		Village="Leaf"
		rank="Jounin"
		Inuzuka_Noah
			name="Inuzuka, Noah(NPC)"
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

					for(var/obj/Slots/Skillcards/Passing_Fang/R in usr.Techniques)
						usr<<"Passing Fang is a technique that allows the ninja to spin at high velocity speeds to impact damage. A great Inuzuka Clan technique.";usr.alreadytalkingtohim=0;return
					usr<<"I teach Passing Fang to the ninja of the Clan, one of the Basic Inuzuka Clan techniques."
					sleep(10)
					var/RE=0
					for(var/obj/Passives/Clans/Inuzuka/Inuzuka_Pride/D in usr.Passives)
						RE=1
					if(!RE)
						usr<<"...Though you don't seem to act like an Inuzuka Ninja. I'm a little disgraced.";usr.alreadytalkingtohim=0;
					usr<<"Fang Over Fang is a powerful technique. But maybe you might need to do it alone, right?"
					sleep(10)
					var/DoYouHaveChakra=0
					for(var/obj/Passives/Beastiary/Canine_Passives/Dog_Boy/D in usr.Passives)
						DoYouHaveChakra++
					if(DoYouHaveChakra>0)
						usr<<"I'll teach you the technique right now, even. (Passing Fang has been added to your Skillcards.)"
						sleep(50)
						usr.Give_Skillcard("Passing_Fang")
						usr.alreadytalkingtohim=0//;return
					else
						usr<<"Though I will tell you this, you may need to be a little more Canine like to understand this technique.";usr.alreadytalkingtohim=0;return

		Inuzuka_Joe
			name="Inuzuka, Joe(NPC)"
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

					for(var/obj/Slots/Skillcards/Man_Beast_Clone/R in usr.Techniques)
						usr<<"Man Beast Clone technique is a technique that allows you to transform your Pet to look alike like you. A lot of purposes of course.";usr.alreadytalkingtohim=0;return
					usr<<"I teach Man Beast Clone to the ninja of the Inuzuka Clan."
					sleep(10)
					var/O=0
					for(var/obj/Slots/Skillcards/Four_Legged_Technique/R in usr.Techniques)
						O=1
					if(!O)
						usr<<"You need to know the Four Legged Technique first though. I suggest brushing up on your Canine traits.";usr.alreadytalkingtohim=0;return
					var/RE=0
					for(var/obj/Passives/Clans/Inuzuka/Inuzuka_Pride/D in usr.Passives)
						RE=1
					if(!RE)
						usr<<"...Though you don't seem to act like an Inuzuka Ninja. I'm a little disgraced.";usr.alreadytalkingtohim=0;
					if(!usr.Pet_Owner)
						usr<<"You should really considering getting a Dog. They're the best side kicks."
						usr.alreadytalkingtohim=0;return
					else
						if(usr.Pet_Species!="Canine")
							if(usr.Clan=="Inuzuka")
								usr<<"You disgrace this clan...";usr.alreadytalkingtohim=0;return
							else
								usr<<"Why would you have that...that...thing instead of a dog.";usr.alreadytalkingtohim=0;return

						var/DoYouHaveChakra=0
						for(var/obj/Passives/Beastiary/Canine_Passives/Dog_Boy/D in usr.Passives)
							DoYouHaveChakra++
						var/TO=0
						for(var/obj/Passives/Basic/Chakra_Control_Passives/Adequate_Chakra_Control/D in usr.Passives)
							TO=1
						if(!TO)
							usr<<"You may need to work on your Chakra Control though, I suggest.";usr.alreadytalkingtohim=0;return
						if(DoYouHaveChakra>0)
							usr<<"Now let's see you perform this handseal."
							var/IDidIt=0
							for(var/obj/Passives/Basic/Handseal_Passives/Handseal_Mastery/AR in usr.Passives)
								IDidIt=AR.Mastery
							if(IDidIt<3)
								usr<<"...You should probably work on your handseals. *shakes his head*"
								usr.alreadytalkingtohim=0;return
							usr<<"Good job. (Man Beast Clone has been added to your Skillcards.)"
							sleep(50)
							usr.Give_Skillcard("Man_Beast_Clone")
							usr.alreadytalkingtohim=0//;return
						else
							usr<<"Though I will tell you this, you may need to be a little more Canine like to understand this technique.";usr.alreadytalkingtohim=0;return

		Inuzuka_Roan
			name="Inuzuka, Roan(NPC)"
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

					for(var/obj/Slots/Skillcards/Fang_Over_Fang/R in usr.Techniques)
						usr<<"Fang Over Fang is a technique requiring the utmost of balance between an Inuzuka and their Dog, allowing them to spin at the same time for devastating damage!";usr.alreadytalkingtohim=0;return
					if(!usr.Pet_Owner)
						usr<<"You should really considering getting a Dog. They're the best side kicks."
						usr.alreadytalkingtohim=0;return
					else
						if(usr.Pet_Species!="Canine")
							if(usr.Clan=="Inuzuka")
								usr<<"You disgrace this clan...";usr.alreadytalkingtohim=0;return
							else
								usr<<"Why would you have that...that...thing instead of a dog.";usr.alreadytalkingtohim=0;return

						usr<<"Hopefully you and your Dog are synched. At least if you want to learn this technique."
						sleep(50)
						var/RE=0
						for(var/obj/Passives/Clans/Inuzuka/Inuzuka_Pride/D in usr.Passives)
							RE=1
						if(!RE)
							usr<<"...Though you don't seem to act like an Inuzuka Ninja. I'm a little disgraced.";usr.alreadytalkingtohim=0;return
						var/DoYouHaveJyuuken=0
						for(var/obj/Passives/Basic/Pet_Passives/Pet_Bond/ASD in usr.Passives)
							DoYouHaveJyuuken++

						if(!DoYouHaveJyuuken)
							usr<<"So there is a bond between your Pet. Then I shall teach you a technique called the Fang Over Fang.";usr.alreadytalkingtohim=0;return

						var/O=0
						for(var/obj/Slots/Skillcards/Man_Beast_Clone/R in usr.Techniques)
							O=1
						if(!O)
							usr<<"You should take the time to learn Man Beast Clone though from Inuzuka, Joe.";usr.alreadytalkingtohim=0;return
						var/DoYouHaveChakra=0
						for(var/obj/Passives/Beastiary/Canine_Passives/Dog_Boy/D in usr.Passives)
							DoYouHaveChakra++
						if(DoYouHaveChakra>0)
							usr<<"Ah, so you can learn this move. Very well, I shall teach you. (Fang Over Fang has been added to your skillcards.)"
							sleep(50)
							usr.Give_Skillcard("Fang_Over_Fang")
							usr.alreadytalkingtohim=0//;return
						else
							usr<<"Though I will tell you this, you may need to be a little more Canine like to understand this technique.";usr.alreadytalkingtohim=0;return
