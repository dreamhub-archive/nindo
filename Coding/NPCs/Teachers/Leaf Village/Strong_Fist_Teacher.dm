mob/NPC/Teachers/Village
	Leaf
		Village="Leaf"
		Clan=""
		rank="Jounin"
		Taijutsu_Styles
			Strong_Fist
				Might_Strong
					name="Might, Strong(NPC)"
					Gender="Male"
					Clan=""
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
						usr<<"The Strong Fist style, a style promted with attitude and emotion! This fighting style is all about passion and energy, and releasing it all into the enemy in painful blows!"
						sleep(50)
						var/DoYouHaveJyuuken=0
						for(var/obj/Passives/Fighting/Fighting_Styles/Strong_Fist_Passives/Strong_Fist/ASD in usr.Passives)
							DoYouHaveJyuuken=1
						if(DoYouHaveJyuuken)
							if(prob(50))
								usr<<"So now that you have an understanding of the Strong Fist style, talk to the masters around the room in either the Way of the Feet, or the Way of the Hands. Only the masters of the fighting style know both!";usr.alreadytalkingtohim=0;return
							else
								usr<<"Utilizing the gates is a great way of improving the fighting style!";usr.alreadytalkingtohim=0;return

						else
							var/DoYouHaveChakra=0
							for(var/obj/Passives/Basic/Attack_Passives/Swift/ASD in usr.Passives)
								DoYouHaveChakra++
							for(var/obj/Passives/Basic/Attack_Passives/Rush/ASD in usr.Passives)
								DoYouHaveChakra++
							if(DoYouHaveChakra>1)
								usr<<"I can tell a good fighter when I see one. I can teach teach you the Strong Fist Style. (Strong Fist Style added to Potential Passives List.)"
								sleep(50)
								usr.PPasives_Add("Fighting/Fighting_Styles/Strong_Fist_Passives/Strong_Fist")
								usr.alreadytalkingtohim=0//;return
							else
								usr<<"You're gonna have to be a stronger fighter to understand the Strong Fist... I suggest training your Taijutsu arts!";usr.alreadytalkingtohim=0;return


				Might_Kicktaru
					name="Might, Kickataru(NPC)"
					Gender="Male"
					rank="Jounin"
					Clan=""
					ClanSpecific=0
					TalkingSFX='WeirdGuyEh.wav'
					icon_state="Attack"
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
						usr<<"The Human legs are the strongest part of the body, practically! It supports your whole body all day, you can't let that go to waste!"
						sleep(50)
						var/DoYouHaveJyuuken=0
						for(var/obj/Passives/Fighting/Fighting_Styles/Strong_Fist_Passives/Strong_Fist/ASD in usr.Passives)
							DoYouHaveJyuuken=1
						var/DoYouHaveJyuuken2=0
						for(var/obj/Passives/Fighting/Fighting_Styles/Strong_Fist_Passives/Strong_Kick/ASD in usr.Passives)
							DoYouHaveJyuuken2=ASD.Mastery
						if(DoYouHaveJyuuken)
							if(DoYouHaveJyuuken2==0)
								usr<<"You should taking a try with it! (Strong Kick Passive added to Passive List.)"
								usr.PPasives_Add("Fighting/Fighting_Styles/Strong_Fist_Passives/Strong_Kick")
								usr.alreadytalkingtohim=0;return
							else
								usr<<"So you're into learning some techniques. I might be able to teach you, depending on how well you are in the style!"
								var/list/Choices=list("")
								Choices+="Leaf Gale"
								for(var/obj/Passives/Fighting/Fighting_Styles/Strong_Fist_Passives/Agile_Like_A_Leaf/D in usr.Passives)
									for(var/obj/Passives/Basic/Shushin_Passives/Body_Flicker/DR in usr.Passives)
										Choices+="Shadow of the Dancing Leaf"

								for(var/obj/Passives/Fighting/Fighting_Styles/Strong_Fist_Passives/Leaf_Winds/D in usr.Passives)
									Choices+="Leaf Whirlwind"
									Choices+="Leaf Rising Wind"
								for(var/obj/Slots/Skillcards/Leaf_Whirlwind/A in usr.Techniques)
									Choices+="Leaf Great Whirlwind"

								var/AX=input("What would you like to learn?") in Choices + list("Cancel")
								if(AX=="Leaf Gale")
									var/AlreadyKnowIt=0
									for(var/obj/Slots/Skillcards/Leaf_Gale/A in usr.Techniques)
										usr<<"Leaf Gale is a good taijutsu technique to those not well versed in Taijutsu, always catching them off guard.";usr.alreadytalkingtohim=0;return
										AlreadyKnowIt=1
									if(!AlreadyKnowIt)
										usr.Give_Skillcard("Leaf_Gale")
										usr<<"You've learned how to use Leaf Gale!";usr.alreadytalkingtohim=0;return

								if(AX=="Shadow of the Dancing Leaf")
									var/AlreadyKnowIt=0
									for(var/obj/Slots/Skillcards/Shadow_of_the_Dancing_Leaf/A in usr.Techniques)
										usr<<"Shadow of the Dancing Leaf is one of the best attacks for commit combos. Use your strong legs to kick yourself into position.";usr.alreadytalkingtohim=0;return
										AlreadyKnowIt=1
									if(!AlreadyKnowIt)
										usr.Give_Skillcard("Shadow_of_the_Dancing_Leaf")
										usr<<"You've learned how to use Shadow of the Dancing Leaf!";usr.alreadytalkingtohim=0;return

								if(AX=="Leaf Whirlwind")
									var/AlreadyKnowIt=0
									for(var/obj/Slots/Skillcards/Leaf_Whirlwind/A in usr.Techniques)
										usr<<"Leaf Whirlwind is a powerful technique that allows you to spin rapidly, catching an opponent off guard.";usr.alreadytalkingtohim=0;return
										AlreadyKnowIt=1
									if(!AlreadyKnowIt)
										usr.Give_Skillcard("Leaf_Whirlwind")
										usr<<"You've learned how to use Leaf Whirlwind!";usr.alreadytalkingtohim=0;return

								if(AX=="Leaf Great Whirlwind")
									var/AlreadyKnowIt=0
									for(var/obj/Slots/Skillcards/Leaf_Great_Whirlwind/A in usr.Techniques)
										usr<<"Leaf Great Whirlwind a stronger variant of Leaf Whirlwind, where the user just spins more.";usr.alreadytalkingtohim=0;return
										AlreadyKnowIt=1
									if(!AlreadyKnowIt)
										usr.Give_Skillcard("Leaf_Great_Whirlwind")
										usr<<"You've learned how to use Leaf Great Whirlwind!";usr.alreadytalkingtohim=0;return

								if(AX=="Leaf Rising Wind")
									var/AlreadyKnowIt=0
									for(var/obj/Slots/Skillcards/Leaf_Rising_Wind/A in usr.Techniques)
										usr<<"Leaf Rising Wind is a powerful, upward kick that can disorient an enemy.";usr.alreadytalkingtohim=0;return
										AlreadyKnowIt=1
									if(!AlreadyKnowIt)
										usr.Give_Skillcard("Leaf_Rising_Wind")
										usr<<"You've learned how to use Leaf Rising Wind!";usr.alreadytalkingtohim=0;return

						else
							usr<<"Though it looks like you don't even know Strong Fist fighting style. Talk to Might, Strong if you're interested!";usr.alreadytalkingtohim=0;return
/*
Moves that still need to be added:
Leaf Strong Whirlwind - Same as in the last game really.

Leaf Great Light Rotation - Same as the last game really.

Leaf Ferris Wheel - If you learn Rising Wind, kicks the opponent like Rising Wind but instead of just
Disarming it auto teleports behind them and kicks them back. As they're being kicked back they're in
rasenganhit form. Low damage but high chance of hitting into something because of push back.

Leaf Flash Kick - User teleports above the enemy using the Jump icon_state. Have it as pixel_y and they crash
down making a crater. Imitation jumping basically. While they're in this state, they'll have a higher layer
and density and when they fall on teh opponent they have the knockedout state.

Leaf Great Flash - User teleports and just kicks the opponent in the head. so they'll be pushed back to the
side instead of forwards/backwards. It's called Leaf Great Flash because it'll turn their whole screen white
which will bring the opacity down over time.




*/



				Might_Punchtaru
					name="Might, Punchataru(NPC)"
					Gender="Female"
					rank="Jounin"
					Clan=""
					ClanSpecific=0
					TalkingSFX='WeirdGuyEh.wav'
					icon_state="Attack"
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
						usr<<"Be gone kid, I'm training! I need to create proper material to show my pupils the art of the Fist!"
						usr.alreadytalkingtohim=0;return
					/*
Got Lazy. Planned Attacks for him are:
Leaf Strong Punch - Powerful Punch with double the chance of breaking bones. The user jumps forward two
steps very slowly and punches.

Leaf Rock-Destroying Rise - An attack that catches the opponent off guard. The user strafes to the right
or left (will come with both options), and hits the opponent with a heavy elbow that pushes them back far.

Leaf Tornado - A Spin punching attack where the user will just spin with their hands out.
It'll work like a spinning top where it just constantly hits them as they're close by.


*/