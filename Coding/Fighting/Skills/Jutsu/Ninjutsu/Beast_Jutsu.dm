mob/proc/Man_Beast_Claws()
	if(src.ManBeastClaws)
		src.ManBeastClaws=0
	else
		src.Handseals(5)
		if(src.HandsSlipped) return
		src<<"You generate chakra, growing out your claws!"
		src.ManBeastClaws=1
		while(src.ManBeastClaws&&!src.knockedout)
			src.Chakra-=15
			sleep(10)
		src.ManBeastClaws=0
		src<<"You retract the Claws."
mob/var/tmp/shika=0
mob/var/tmp
	ToadOil=0
	CantSmell=0
mob/proc
	Sense_Of_Smell()
		src<<"You take a big whiff to see if anyone is near."
		var/count=0
		for(var/mob/M in world)
			if(M==src.z)
				if(M.name in src.namesknown)
					count++
					spawn(10)
						src<<"You've recognized [M] at [M.x],[M.y],[M.z]."
		if(count==0)
			src<<"You recognized no one's scent."
	Wolf_Nose()
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		if(src.CantSmell)
			src<<"You try to take a whiff but something's disrupting you."
		else
			var/namezz="The [M.Village] Ninja"
			if(M.name in src.namesknown)
				namezz=M.name
			src<<"You take a whiff [namezz]."
			sleep(10)
			if(M.Blood==100)
				src<<"They're completely healthy."
			if(M.Blood<=99&&M.Blood>79)
				src<<"Maybe battled, but they still seem healthy."
			if(M.Blood<=79&&M.Blood>59)
				src<<"They seem a little wounded and are bleeding."
			if(M.Blood<=59&&M.Blood>39)
				src<<"They're almost done. They're starting to resemble prey."
			if(M.Blood<=39)
				src<<"They're on their last leg. Attack."

	Four_Legged_Technique()
		if(src.shika)
			src<<"You turn back to normal!"
			src.shika=0
			src.icon_state=""
			return
		else
			src.Handseals(5)
			if(src.HandsSlipped) return
			src.shika=1
			src.icon_state="beastman"
			src<<"Your senses are improved!"
			while(src.shika)
				sleep(10)

	Roar_Of_The_Beast()
		src.Handseals(5)
		if(src.HandsSlipped) return
		src.icon_state="katon"
		src<<"You gather a giant gust of air and let out a penetrating roar!"
		spawn(50)
			src.icon_state=""
		for(var/mob/M in src.view)
			M<<"You hear a penetrating roar!"
			if(M.Chakra<src.Chakra)

				M.icon_state="hurt";M.Stun=999
				spawn(rand(5,10))
					M.icon_state="";M.Stun=0
	Howl_Of_The_Beast()
		src.Handseals(5)
		if(src.HandsSlipped) return
		src.icon_state="katon"
		src<<"You gather a giant gust of air and let out a Howl!"
		spawn(50)
			src.icon_state=""
		for(var/mob/M in src.view)
			if(src.target==M&&M.knockedout)
	//			M<<"You hear a Howl as you try to get up, destroying your Willpower!"
				M<<"A loud howl is heard in the distance..."
				if(M.deathcount<=2)
					M<<"The Howl's sound is too strong, almost as though it's presence was enough to take your life away..."
					M.deathcount+=(rand(1,10)*0.1)
				else if(M.deathcount>2&&M.deathcount<=4)
					M<<"The Howl's sound is barely heard, yet your body still seems effected by it...."
					M.deathcount+=(rand(1,5)*0.05)
				else
					M<<"Your body has fallen so close to death the sound of the howl doesn't affect you.."

	Toad_Oil_Create()
		src.ChakraDrain(10000)
		src.Handseals(1)
		if(src.HandsSlipped) return
		src<<"You produce Ignitable, Toad oil in your mouth. You can either spit it out or utilize it with techniques. ([src.ToadOil])"
		src.ToadOil++
		var/RememberNum=src.ToadOil
		spawn(300)
			if(src.ToadOil>=RememberNum)
				src.ToadOil--;src<<"The Toad Oil in your mouth faded into salivia. ([src.ToadOil])"
	Toad_Oil_Spit()
		src.Handseals(1)
		if(src.HandsSlipped) return
		src.ToadOil--
		src.doingG=1;src.Frozen=1;src.firing=1;src.icon_state="Katon";spawn(30)
			src.icon_state="";src.firing=0;src.doingG=0;src.Frozen=0
		var/obj/Jutsu/Toad_Oil/F=new(Pwner=src);F.loc=src.loc;F.Owner=src;F.dir=src.dir;F.Capacity=src.Capacity;F.Owner=src



obj/Jutsu/Toad_Oil
	icon='Icons/Jutsu/ToadOil.dmi'
	JutsuLevel=1
	density=1
	var
		Capacity=10
	Spit
		icon_state="Spit"
		New()
			..()
			spawn(25)
				del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M=A
//				var/mob/O=src.Owner
				if(M.Kaiten||M.sphere)
					del(src)
				src.icon_state="hit";usr.Stun+=rand(5,10)
				spawn(30)
					if(src.icon_state=="hit")
						src.icon_state=""
