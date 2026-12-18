mob/NPC/Teachers/Clans
	Hyuuga
		Clan="Hyuuga"
		Village="Leaf"
		rank="Jounin"
		Hyuuga_Luna
			name="Hyuuga, Luna(NPC)"
			Gender="Female"
			ClanSpecific=1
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

				usr<<"My name is [src.name]. I am famed for teaching the great Gentle Fist fighting style of the Hyuuga Clan, only of course to Hyuuga with Basic Chakra Control."

				sleep(50)
				var/DoYouHaveJyuuken=0
				for(var/obj/Passives/Fighting/Fighting_Styles/Gentle_Fist_Passives/Gentle_Fist/ASD in usr.Passives)
					DoYouHaveJyuuken=1
				if(DoYouHaveJyuuken)
					usr<<"Us at the Hyuuga Clan really promote self-learning. Good luck with your progress within the Gentle Fist style.";usr.alreadytalkingtohim=0;return
				else
					var/DoYouHaveChakra=0
					for(var/obj/Passives/Basic/Chakra_Control_Passives/Basic_Chakra_Control/ASD in usr.Passives)
						DoYouHaveChakra=1
					if(DoYouHaveChakra)
						usr<<"I can tell from the naiveness in your eyes that you're not a user of the Gentle Fist Style."
						sleep(50)
						var/DoYouHaveByakugan=0
						for(var/obj/Passives/Clans/Hyuuga/Byakugan/ASD in usr.Passives)
							DoYouHaveByakugan=1
						if(DoYouHaveByakugan)
							usr<<"I will teach you the Hyuuga Clan's Gentle Fist style. <i>(Check your Potential Passives)</i>"
							usr.PPasives_Add("Fighting/Fighting_Styles/Gentle_Fist_Passives/Gentle_Fist")
							usr.alreadytalkingtohim=0//;return
						else
							usr<<"I can tell you also have the eyes of someone without any potential. I'm sorry, you can not learn this style.";usr.alreadytalkingtohim=0;return
					else
						usr<<"In order to learn the strong arts of the Gentle Fist style, you'll need to have somewhat of a <b>Basic Chakra Control</b>.";usr.alreadytalkingtohim=0;return

		Hyuuga_Shinsui
			name="Hyuuga, Shinsui(NPC)"
			Gender="Male"
			ClanSpecific=1
			TalkingSFX='SharpDudeHm.wav'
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

				usr<<"My name is [src.name]. I help Ninja understand the Rotation Technique."
				switch(input(usr,"Are you interested in learning?", "") in list ("Yes","No","Cancel"))
					if("Yes")
						var/DoYouHaveJyuuken=0
						for(var/obj/Passives/Fighting/Fighting_Styles/Gentle_Fist_Passives/Gentle_Fist/ASD in usr.Passives)
							DoYouHaveJyuuken=ASD.Mastery
						if(DoYouHaveJyuuken==0)
							usr<<"Although I know you are anxious, you must be a prime fighter in the Gentle Fist style.";usr.alreadytalkingtohim=0;return
						usr<<"Very well. I will teach you the <b>Rotation</b> technique. But in order to learn, you need to prove something to me."
						sleep(50)
						usr<<"Although, you must be a avid Gentle Fist fighter, along with the ability of Adept Chakra Control."

						var/Count=0
						if(DoYouHaveJyuuken>10)
							Count++
						for(var/obj/Passives/Basic/Chakra_Control_Passives/Adept_Chakra_Control/A in usr.Passives)
							Count++
						if(Count>=2)
							sleep(50)
							usr<<"What? You've already accomplished this?!";sleep(20)
							usr<<"Fair enough, here's the secret Hyuuga Clan's famous technique. Rotation."
							usr.Give_Skillcard("Rotation")
							usr.alreadytalkingtohim=0
						else
							usr.alreadytalkingtohim=0
					else
						usr.alreadytalkingtohim=0

		Hyuuga_Levi_Wodahs
			name="Hyuuga, Wodahslevi(NPC)"
			Gender="Male"
			ClanSpecific=1
			TalkingSFX='SharpDudeHm.wav'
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

				usr<<"My name is [src.name]. I help Ninja understand the Trigrams technique."
				switch(input(usr,"Are you interested in learning?", "") in list ("Yes","No","Cancel"))
					if("Yes")
						usr<<"Very well. I will teach you the <b>Sixty Four Palms</b> technique. But in order to learn, you need to prove something to me."
						sleep(50)
						usr<<"If you can see Chakra Points and Strike it, I will grant you this technique."
						sleep(50)
						var/Count=0
						for(var/obj/Passives/Clans/Hyuuga/I_Can_See_It/A in usr.Passives)
							Count++
						for(var/obj/Passives/Fighting/Fighting_Styles/Gentle_Fist_Passives/Chakra_Percision/A in usr.Passives)
							Count++
						if(Count>=2)
							usr<<"What? You've already accomplished this?!";sleep(20)
							usr<<"Fair enough, here's the secret Hyuuga Clan's famous technique. 64 Palms."
							usr.Give_Skillcard("Rokujuu")
							usr.alreadytalkingtohim=0
						else
							usr.alreadytalkingtohim=0
					else
						usr.alreadytalkingtohim=0


////////////////
mob/NPC/Teachers/Clans
	Hyuuga
		Clan="Hyuuga"
		Village="Leaf"
		rank="Jounin"
		Hyuuga_Hin
			name="Hyuuga, Hin(NPC)"
			Gender="Male"
			ClanSpecific=1
			TalkingSFX='SharpDudeHm.wav'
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

				var/msg="My name is [src.name]. Hyuuga, Rudolf entrusted me with the Dragon Fist Style. It is a powerful fighting style which \
				empowers the Gentle Fist controlling style to turn the Chakra laced fingers into Chakra\
				laced blades. It's main strength is it causes massive blood loss."
				usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
				sleep(60)

				var/DoYouHaveJyuuken=0
				for(var/obj/Passives/Fighting/Fighting_Styles/Gentle_Fist_Passives/Gentle_Fist/ASD in usr.Passives)
					DoYouHaveJyuuken=1
				if(DoYouHaveJyuuken)
					msg="I can show you how it works, but you must have passion like a Dragon first-most."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					DoYouHaveJyuuken=0

					for(var/obj/Passives/Beastiary/Dragon_Passives/Dragon/D in src.Passives)
						DoYouHaveJyuuken=1
					if(DoYouHaveJyuuken)
						msg="First though, you must be able to at least use Gentle Fist."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					else
						msg="You must be similar to the idealogy of a Dragon in order for me to teach you this stance."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

				else
					msg="First though, you must be able to at least use Gentle Fist."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"


				usr.alreadytalkingtohim=0;return

//What I still want to add
/*
//Beastiary Gentle Fist Techniques
Hyuuga Teacher Hin whom teaches(Rudolf)

Gentle Dragon Fist
This style will have a jutsu allowing you to chance your Stance to the Dragon Fist, which makes your
chakra vicious blades that will stab the opponent. While in this, you will no longer hit the opponents
tenketsu or take away chakra. You will also not hit internal organs, if anything your plan in this
form is to cause the opponent massive blood loss. Attacks now deal damage just to vitality.


Moves:
Divination Cutter -
Turns the user's chakra into a blade practically, giving the Hyuuga user a sword on one hand. But instead
of draining Chakra, this drains the user's Chakra Resevoir. Meaning this should be used for a meaningful
quick slice attack. While in this form every attack in said hand will deal up to 10-25% damage, causing the
opponent to attempt to dodge heavily. It also can now hit organs.

Heavenly Advanced -
By placing your palms on the opponent after touching them, you will force your chakra into them preventing
them from being able to perform any attack that uses Elementals.

/////////////////////
Hyuuga Teacher Roshi whom teaches(Rudolf)

Gentle Crane Fist
This style works on the more physical side, suddenly not becoming gentle. It's point is to disorient the enemy
with striking abilities, thus things like shaking the opponent's screen or flashing them becomes apparent
in the combat. Along with stuns and disoriented client screen rotation if you remember those.
The user would go into the stance, the chakra around their hands are more blanketed causing more damage pretty much
but less percision so once again, this doesn't hit tenketsu and chakra points and 64 palms can't be done
with this along with that.

Moves:
Divination Impact -
A powerful divination technique which summons the yin/yang symbol around them. Once the enemy is in it they
have a quick chance to escape, but if they don't the user hits the enemy with the attack which deals up to 5000
damage of Stamina. It has a 50% chance of dealing 10 damage to bones, along with a 50% chance of dealing 10
damage to Organs. It's a pressurized attack move designed to really fuck up the enemy's body through sheer
chakra impact. Though once again, this uses a high amount of chakra.
////////////////////
Hyuuga Teacher Orochi whom teaches(Rudolf)

Gentle Snake Fist
This fist style is based off of complete Counters and power comes from not striking the opponent first. They
turn off the Chakra Tenketsu but only turn them on at certain points, allowing them to disable the opponent
when they want by putting a surge of chakra in attacks. Because of this, this technique doesn't use any chakra
like the other Hyuuga Beastiary styles. This can also invoke Fear in the opponent, a lot of their attacks
being stun attacks. Try to think of the passives in a clever way for that. Planning to add Personality
passives, like stuff like "Fearless" to counter Fear based techniques.

Moves:
Chakra Counter -
If an opponent attacks you with Taijutsu while you're in this form, you quickly flip to the side of them
and strike them with an attack that'll hit a strong portion of their Chakra, with a 25% chance of hitting 10
to the Organs.

Divination Snake Coil
The opponent goes into stance and if hit while in Stance, the user will quickly grab the opponent and they'll
go into Struggle Sequence. Whomever wins the Struggle knocks out the opponent.

Divination Snake Poison
The opponent waits until they're attacked. Once they're attacked with a taijutsu attack, they apply chakra pressure
to whichever thing attacked them basically disabling it.
////////////////////
Hyuuga Teacher Kumo whom teaches(Rudolf)

Gentle Bear Fist
The focus of this Fighting Style would be to simply to push back enemies. It is also a counter based fighting
style. tHOUGH very much like the Snake Fist, the only slight difference is that the user will push back
the enemy heavily with high hitting attacks instead of poisoning and quick coiling attacks.

Moves:
Focused Counter -
If the opponent attempts to hit you with a taijutsu attack, dodged their attack and pushes them back with a
strong, enforced attack that pushes them back into a wall.

Divination Roar -
An attack that is like Rotation, except what it does is simply release a strong force of chakra taking the user's
chakra from them heavily, but it pushes back every opponent around them at least 3 tiles based off of Passives
and such.
////////////////////
Hyuuga Teacher Saru whom teaches(Rudolf)

Gentle Monkey Fist
The focus of this Fighting style are one of the counter fighting styles, just like the Bear and Snake Fist. This
fighting style uses the opponent's weight and strength to play strategic, tricking attacks on them that
disorients and stuns them but not for damaging. It's really unlethal as it's just for quick, tricky, attacks.

Moves:
Gentle Monkey Dodge
If the opponent attacks you, you dodge them and jump over them to the opposite side of them.

Gentle Monkey Kick
If the opponent attacks you while you're in this state, you kick them quickly before they finish their attack
causing them to do a rasenganhit form and falling knockedout. This damages their legs forcing them to
walk for up to 10 seconds depending on passives and shit.

Gentle Monkey Rattle
Hits the opponent quickly to the head unexpectedly. A flash of white will appear on their screen for half a
second(unless seizures, idk), which will then make them lose target.
*/