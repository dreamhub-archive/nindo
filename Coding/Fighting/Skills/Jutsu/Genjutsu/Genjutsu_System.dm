mob/var/tmp
	CastingGenjutsu=0
	GenjutsuBy
	InGenjutsu=""
	gencounter=0
mob/proc
	GenjutsuSight()
		if(prob(/*src.GenjutsuSight**/10))
			src<<"Use Genjutsu Kai now!"
			return
obj/Genjutsu
	icon = 'Icons/Jutsu/GenjutsuTechniques.dmi'
	var/Owner
obj/Genjutsu/Blizzard
	icon_state="Blizzard"
	layer = MOB_LAYER+1
	screen_loc="1,1 to 19,19"
obj/Genjutsu/Feathers
	icon_state="Feathers"
	screen_loc = "1,1 to 19,19"
	layer = MOB_LAYER+999
obj/Genjutsu/AOEGenjutsu
	icon_state="AOE"
	invisibility=99
	var/TypeOfGenjutsu
	New()
		..()
		spawn()
			while(src)
				var/mob/O=src.Owner
				for(var/mob/M in src.loc)
					if(M.knockedout||M==O||M.InGenjutsu!=""||M.Status=="Asleep")
						return
					if(src.TypeOfGenjutsu=="Nemurihane")
						M.GenjutsuSight()
						var/X=5
						while(X)
							if(M.gencounter)
								if(M.Genjutsu_Resistance+M.Control>O.Genjutsu_Strength+O.Control)
									M<<"You release the flow of chakra from your body then bring it back, canceling [O]'s Genjutsu!"
									O<<"[M] canceled your Genjutsu!"
									for(var/obj/Genjutsu/AOEGenjutsu/A in oview(2,M))
										del(A)
								else
									M<<"You are unable to cancel this genjutsu, it's too strong."
							X--
							sleep(10)
						M.CaughtInGenjutsu("Nemurihane")




			//		if(src.TypeOfGenjutsu=="Kokuangyo")
			//		if(src.TypeOfGenjutsu=="Burizado")

				sleep(10)//1 Second Sleep.
///////////////////////////////////////////////////////////////////////////////////////////////
//B Rank Ninjutsu
/////////////////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////////////////////////////////////////
//A Rank Ninjutsu
/////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////
//Kokuangyo
//////////////////////////
obj/black
	icon = 'BLANK BLACK.dmi'
	screen_loc = "1,1 to 13,13"
	layer = MOB_LAYER+999
obj/black2
	icon = 'BLANK BLACK.dmi'
	screen_loc = "1,1 to 6,13"
	layer = MOB_LAYER+999
mob/proc/CaughtInGenjutsu(WhichGenjutsu)
	if(WhichGenjutsu=="Nemurihane")
		src.InGenjutsu="Nemurihane"
		for(var/obj/Genjutsu/Feathers/R in src.client.screen)
			del(R)
		src.client.screen+=new/obj/Genjutsu/Feathers
		var/X=5
		while(X>0)
			if(src.InGenjutsu!="Nemurihane")
				X=0
			X--
			sleep(10)
		if(src.InGenjutsu=="Nemurihane")
			src.StatusEffected=rand(50,100)
			src.Status="Asleep"
			src.InGenjutsu=""
			for(var/obj/Genjutsu/Feathers/R in src.client.screen)
				del(R)
			for(var/obj/Genjutsu/Feathers/R in src.client.screen)
				del(R)
			for(var/obj/Genjutsu/Feathers/R in src.client.screen)
				del(R)
mob/proc/GenjutsuCanceling()
	if(src.CastingGenjutsu)
		src.CastingGenjutsu=0
		for(var/mob/M in world)
			if(M.GenjutsuBy=="[src]")
				src<<"You release the Genjutsu technique off of [M]!"
				var/SpawnTime=1
				if(src.Controlling_Delay)
					SpawnTime=50
				src.CastingGenjutsu=0
				spawn(SpawnTime)
					M.GenjutsuBy=""
					if(M.client)
						if(M.InGenjutsu=="Gyaku Bijon")
							M.client:dir=NORTH
						if(M.InGenjutsu=="Burizado")
							for(var/obj/Genjutsu/Blizzard/R in M.client.screen)
								del(R)
						if(M.InGenjutsu=="Kokuangyo")
							if(!M.knockedout)
								M.sight &= ~(SEE_SELF|BLIND)
						if(M.InGenjutsu=="Blazing Burn")
							for(var/image/c in M.client.images)
								if(c.icon=='GenjutsuTechniques.dmi')
									del(c)
	/*					if(M.InGenjutsu=="HekiKonchuu Ishuu")
							for(var/image/c in M.client.images)
								if(c.icon=='Swarm.dmi')
									del(c)
							for(var/obj/FakeSwarm/F in world)
								if(F.Owner==src)
									del(F)*/
					M.InGenjutsu=""
mob/proc/GenjutsuCancelingForVictim()
	if(src.InGenjutsu=="Gyaku Bijon")
		src.client:dir=NORTH
	if(src.InGenjutsu=="Burizado")
		for(var/obj/Genjutsu/Blizzard/R in src.client.screen)
			del(R)
	if(src.InGenjutsu=="Kokuangyo")
		if(!src.knockedout)
			src.sight &= ~(SEE_SELF|BLIND)
	if(src.InGenjutsu=="Blazing Burn")
		for(var/image/c in src.client.images)
			if(c.icon=='GenjutsuTechniques.dmi')
				del(c)
/*					if(src.InGenjutsu=="HekiKonchuu Ishuu")
						for(var/image/c in src.client.images)
							if(c.icon=='Swarm.dmi')
								del(c)
						for(var/obj/FakeSwarm/F in world)
							if(F.Owner==src)
								del(F)*/
	src.InGenjutsu=""

mob/proc/GenjutsuProc(GenjutsuName,GenjutsuAffect,GenjutsuType="Target",ChakraCost=100,GenjutsuCastTime=30,TimeUntilGenjutsuTakesPlace,ChakraDrain,StaminaDrain,Kaiable=0)
	var/NameOfGenjutsu=GenjutsuName//Sets the name of the genjutsu, used for future references..
	var/ChakraLoss=ChakraCost//The amount of chakra used. Default is 100.
	ChakraLoss-=src.Control
	src.Chakra-=ChakraLoss
	src.Handseals(1)//Just to make sure the delay stuff isn't a problem.
	if(src.HandsSlipped) return
	if(GenjutsuType=="Area")
		var/G=3+round(src.Chakra_Area)//How far it goes off
		if(G>10)
			G=10
		for(var/turf/T in oview(G,src))
			var/obj/Genjutsu/AOEGenjutsu/A=new();A.Owner=src
			A.TypeOfGenjutsu=GenjutsuName//This is important when making AOE Genjutsu
			A.loc=T
		src.CastingGenjutsu=1
		src.icon_state="handseal"
		src<<"You release your chakra around the field area. As long as you hold this handseal up, your chakra will be placed around a certain area affecting others. To stop using it, press Z."
		while(src.icon_state=="handseal"&&src.CastingGenjutsu)
			src.Chakra-=ChakraCost
			sleep(10)
		for(var/obj/Genjutsu/AOEGenjutsu/A in world)
			if(A.Owner==src)
				del(A)
	if(GenjutsuType=="Target")
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		var/G=round(src.Illusion_Range)//Quickly checked the Distance to see if they can get hit.
		if(get_dist(src,M)>(2+G))
			src<<"[M] is too far to disturb their chakra!"
			return
		if(M.knockedout)
			M<<"They're knocked out, no need to caste a genjutsu on them.";return
		if(M.InGenjutsu!="")//This makes it realize that their Chakra is already disturbed
//By another Genjutsu.
			src<<"It seems their chakra system is already disturbed!"
			src.CastingGenjutsu=0
			src.icon_state=""
		else
			M.GenjutsuSight()
			var/X=TimeUntilGenjutsuTakesPlace//TimeUntilTheGenjutsuTakesPlace
			var/B=src.Genjutsu_Speed//GenKnowledge effects delay speed.
			X-=B
			if(src.Sharingan_Activated&&src.Genjutsu_Eyes)
				X=X*0.5
			if(X<1)
				X=1//Can never be lower than 1 second.
			src.CastingGenjutsu=1
			src.icon_state="handseal"
			src<<"You have [X] seconds before the Genjutsu is casted!"
			while(X>0&&src.CastingGenjutsu)
				//Can any other effects from this too.
				src.icon_state="handseal"
				if(M.gencounter)
					if(M.Genjutsu_Resistance+M.Control>src.Genjutsu_Strength+src.Control)
						M<<"You release the flow of chakra from your body then bring it back, canceling [src]'s Genjutsu!"
						src<<"[M] canceled your Genjutsu!"
						src.icon_state=""
						src.CastingGenjutsu=0
					else
						M<<"You are unable to cancel this genjutsu, its too strong."
				sleep(10)
				X--
			if(src.CastingGenjutsu)
				src<<"The genjutsu was a success!"
				M.InGenjutsu=NameOfGenjutsu
				M.GenjutsuBy="[src]"

//Frozen Type Genjutsu: Both you and your Opponent are frozen while holding this Genjutsu.
//Can add any visuals to it.
//Frozen One Example:
		if(GenjutsuAffect=="Frozen")
			while(M.InGenjutsu==NameOfGenjutsu)
				src.CastingGenjutsu=1
				src.icon_state="handseal"
	//As a side note, for surplus Genjutsu Added you'd have to add that to the movement
//	system or w/e techs whether or not it freezes or if you can guard.
				src.Chakra-=ChakraDrain
				//Drain to keep it up. The user can just close the
				//Genjutsu anytime they like with Z.
				if(src.Demon_Of_The_Fox)
					M.Vitality-=(StaminaDrain/2)
				else
					M.Stamina-=StaminaDrain
				//And of course the mental stability it causes.
				if(M.knockedout)
					src.GenjutsuCanceling()
				sleep(10)
	//Make sure it's a high sleep amount. Don't want to cause lag from one gen.

//Affect Genjutsu
//This is mainly visuals and stuff it says. Because of this the user won't really be
//frozen from it. This is Genjutsu like Hunger/Thirst.
//You'd have to literally add the affect in the coding of it and such.
		if(GenjutsuAffect=="Affect")
		/*
			if(GenjutsuName=="HekiKonchuu Ishuu")
				for(var/turf/T in orange(10,M))
					if(prob(50))
						var/obj/FakeSwarm/F=new();F.loc=T;F.Person=M;var/I=image('Swarm.dmi',F);M<<I;F.Owner=src
*/

			while(src&&M.InGenjutsu==NameOfGenjutsu)
				src.CastingGenjutsu=1
				src.icon_state="handseal"
				if(M.Sharingan_Activated&&M.GenjutsuCounterMode)
					src.InGenjutsu=NameOfGenjutsu
					src.GenjutsuBy="[src]"
					while(src.InGenjutsu==NameOfGenjutsu)
						if(src.InGenjutsu=="Kiga")
							if(prob(50))
								src<<"You're feeling slightly hungry!"
						if(src.InGenjutsu=="Nodono Kawaki")
							if(prob(50))
								src<<"You're feeling slightly thirsty!"
						if(src.InGenjutsu=="Gyaku Bijon")
							var/randz=rand(1,4)
							if(randz==1)
								src.client:dir=NORTH
							if(randz==2)
								src.client:dir=SOUTH
							if(randz==3)
								src.client:dir=WEST
							if(randz==4)
								src.client:dir=EAST
						if(src.InGenjutsu=="Burizado")
							for(var/obj/Genjutsu/Blizzard/R in src.client.screen)
								del(R)
							src.client.screen+=new/obj/Genjutsu/Blizzard
							src.Sprinting=0
						if(src.InGenjutsu=="Kokuangyo")
							src.sight |= (SEE_SELF|BLIND)
							if(src.target)
								src.target=null
						if(src.InGenjutsu=="Blazing Burn")
							for(var/image/c in src.client.images)
								if(c.icon=='GenjutsuTechniques.dmi')
									del(c)
							var/image/A=image('GenjutsuTechniques.dmi',src);A.icon_state="Fire"
							for(var/mob/X in viewers(8,src))
								if(prob(50))
									X<<"<font face=trebuchet MS><b><font color=red>[M]<font color=white> Says: Ahhh it burns!!!</font></b>"
							step_rand(src)
						if(src.Demon_Of_The_Fox)
							src.Vitality-=(StaminaDrain/2)
						else
							src.Stamina-=StaminaDrain
						if(M.knockedout||src.knockedout)
							src.GenjutsuCanceling()
						sleep(10)
				else
					if(Kaiable)
						if(M.gencounter)
							if(M.Genjutsu_Resistance+M.Control>src.Genjutsu_Strength+src.Control)
								M<<"You release the Genjutsu!"
								M.GenjutsuBy=""
								if(M.GenjutsuBy=="[src]")
									src<<"You release the Genjutsu technique off of [M]!"
								if(M.InGenjutsu=="Gyaku Bijon")
									M.client:dir=NORTH
								if(M.InGenjutsu=="Burizado")
									for(var/obj/Genjutsu/Blizzard/R in M.client.screen)
										del(R)
								if(M.InGenjutsu=="Kokuangyo")
									if(!M.knockedout)
										M.sight &= ~(SEE_SELF|BLIND)
										if(M.target)
											M.target=null
								if(M.InGenjutsu=="Blazing Burn")
									for(var/image/c in M.client.images)
										if(c.icon=='GenjutsuTechniques.dmi')
											del(c)
								M.InGenjutsu=""
							else
								M<<"You are unable to release this genjutsu, its too strong for you."
					if(M.InGenjutsu=="Kiga")
						if(prob(25))
							M<<"You're feeling slightly hungry!"
					if(M.InGenjutsu=="Nodono Kawaki")
						if(prob(25))
							M<<"You're feeling slightly thirsty!"
					if(M.InGenjutsu=="Gyaku Bijon")
						var/randz=rand(1,4)
						if(randz==1)
							M.client:dir=NORTH
						if(randz==2)
							M.client:dir=SOUTH
						if(randz==3)
							M.client:dir=WEST
						if(randz==4)
							M.client:dir=EAST
					if(M.InGenjutsu=="Burizado")
						for(var/obj/Genjutsu/Blizzard/R in M.client.screen)
							del(R)
						M.client.screen+=new/obj/Genjutsu/Blizzard
						M.Sprinting=0
					if(M.InGenjutsu=="Kokuangyo")
						M.sight |= (SEE_SELF|BLIND)
						if(M.target)
							M.target=null
					if(M.InGenjutsu=="HekiKonchuu Ishuu")
						if(prob(20))
							M<<"Your flesh is being devoured by the konchuu!"
					if(M.InGenjutsu=="Blazing Burn")
						for(var/image/c in M.client.images)
							if(c.icon=='GenjutsuTechniques.dmi')
								del(c)
						var/image/A=image('GenjutsuTechniques.dmi',M);A.icon_state="Fire"
						M<<A
						for(var/mob/X in viewers(8,M))
							if(prob(50))
								X<<"<font face=trebuchet MS><b><font color=red>[M]<font color=white> Says: Ahhh it burns!!!</font></b>"
						step_rand(M)
					if(src.Demon_Of_The_Fox)
						M.Vitality-=(StaminaDrain/2)
					else
						M.Stamina-=StaminaDrain
					if(M.knockedout)
						src.GenjutsuCanceling()
				//And of course the mental stability it causes.
				sleep(10)