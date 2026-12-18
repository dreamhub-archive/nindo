mob/var/tmp/ASummon=0
mob/proc/Reverse_Summoning(WhatAnimalRealm="")
	if(WhatAnimalRealm=="")
		src<<"Error. Report this to the Game, but it currentl thinks you're not summoning anything."
		return
	else
		src.ChakraDrain(5000)
		src.Handseals(40)
		if(src.HandsSlipped) return
		src.icon_state="beastman";src.Frozen=1
		var/obj/Effects/summoncircle/A=new();A.loc=src.loc
		var/obj/Effects/summoneffect/A1=new();A1.loc=locate(A.x+1,A.y,A.z);A1.dir=EAST
		var/obj/Effects/summoneffect/A2=new();A2.loc=locate(A.x,A.y+1,A.z);A2.dir=NORTH
		var/obj/Effects/summoneffect/A3=new();A3.loc=locate(A.x-1,A.y,A.z);A3.dir=WEST
		var/obj/Effects/summoneffect/A4=new();A4.loc=locate(A.x,A.y-1,A.z);A4.dir=SOUTH
		spawn(10)
			src.icon_state="";src.Frozen=0;del(A);del(A1);del(A2);del(A3);del(A4)
		var/obj/Effects/SmokeCloud/S=new();S.loc=src.loc

		var/WhereX=src.x
		var/WhereY=src.y
		var/WhereZ=src.z
		if(WhatAnimalRealm=="Monkey")
			WhereX=48;WhereY=17;WhereZ=58

		src.loc=locate(WhereX,WhereY,WhereZ)
		var/obj/Effects/SmokeCloud/Sr=new();Sr.loc=src.loc
mob/proc/SummoningJutsu(WhatsBeingSummoned="",SmokeRange=1,ChakraDrain,RequiresBlood=1)
	var/GotBlood=1
	if(RequiresBlood)
		GotBlood=0
		for(var/obj/Blood/A in oview(1,src))
			if(A.Owner==src)
				GotBlood=1
	if(!GotBlood)
		src<<"You need some of your blood to summon [WhatsBeingSummoned].";return

	src.ChakraDrain(ChakraDrain)
	src.Handseals(40)
	if(src.HandsSlipped) return
	src.icon_state="beastman";src.Frozen=1
	var/obj/Effects/summoncircle/A=new();A.loc=src.loc
	var/obj/Effects/summoneffect/A1=new();A1.loc=locate(A.x+1,A.y,A.z);A1.dir=EAST
	var/obj/Effects/summoneffect/A2=new();A2.loc=locate(A.x,A.y+1,A.z);A2.dir=NORTH
	var/obj/Effects/summoneffect/A3=new();A3.loc=locate(A.x-1,A.y,A.z);A3.dir=WEST
	var/obj/Effects/summoneffect/A4=new();A4.loc=locate(A.x,A.y-1,A.z);A4.dir=SOUTH
	spawn(10)
		src.icon_state="";src.Frozen=0;del(A);del(A1);del(A2);del(A3);del(A4)
		for(var/turf/T in oview(SmokeRange))
			var/obj/Effects/SmokeCloud/S=new();S.loc=T

		if(WhatsBeingSummoned=="Rashoumon")
			if(src.dir==NORTHEAST||src.dir==SOUTHEAST)
				src.dir=EAST
			if(src.dir==NORTHWEST||src.dir==SOUTHWEST)
				src.dir=WEST
			var/obj/Summons/Rashoumon/B=new()
			B.loc=get_step(src,src.dir);B.dir=src.dir
			B.Owner=src
		if(WhatsBeingSummoned=="Generic Slugs")
			var/AmountSummoned=5
			while(AmountSummoned>0)
				if(AmountSummoned<5)
					var/obj/Effects/SmokeCloud/S=new();S.loc=src.loc
				var/mob/Summons/NPC_Summons/Slugs/Generic_Slug/SU=new();SU.Owner=src;SU.loc=src.loc
				SU.pixel_x+=rand(-4,4);SU.pixel_y+=rand(-4,4);SU.name="[src.name]'s Slug"
				if(src.target)
					SU.DesignatedTarget=src.target
				AmountSummoned--
		if(WhatsBeingSummoned=="Generic Snakes")
			var/AmountSummoned=5
			while(AmountSummoned>0)
				if(AmountSummoned<5)
					var/obj/Effects/SmokeCloud/S=new();S.loc=src.loc
				var/mob/Summons/NPC_Summons/Snakes/Generic_Snake/SU=new();SU.Owner=src;SU.loc=src.loc
				SU.pixel_x-=16
				SU.pixel_x+=rand(-4,4);SU.pixel_y+=rand(-4,4);SU.name="[src.name]'s Snake"
				if(src.target)
					SU.DesignatedTarget=src.target
				AmountSummoned--

		if(WhatsBeingSummoned=="Katsuya")
			var/mob/Summons/Controllable_Summons/Slugs/Katsuya/SU=new();SU.Owner=src;SU.loc=src.loc
			src<<"Press F while facing Katsuya to ride her!"
		if(WhatsBeingSummoned=="Fairy Joy")
			var/mob/Summons/Controllable_Summons/Fairy/Joy/SU=new();SU.Owner=src;SU.loc=src.loc
		if(WhatsBeingSummoned=="Fairy Ene")
			var/mob/Summons/Controllable_Summons/Fairy/Ene/SU=new();SU.Owner=src;SU.loc=src.loc
		if(WhatsBeingSummoned=="Fairy Nega")
			var/mob/Summons/Controllable_Summons/Fairy/Nega/SU=new();SU.Owner=src;SU.loc=src.loc
		if(WhatsBeingSummoned=="Fairy Inf")
			var/mob/Summons/Controllable_Summons/Fairy/Inf/SU=new();SU.Owner=src;SU.loc=src.loc

	/*
		if(WhatsBeingSummoned=="Wolf Darke")
			var/mob/Summons/Controllable_Summons/Darke/SU=new();SU.Owner=src;SU.loc=src.loc
			if(src.target)
				walk_towards(SU,src.target)
		if(WhatsBeingSummoned=="Wolf Griffin")
			var/mob/Summons/Controllable_Summons/Griffin/SU=new();SU.Owner=src;SU.loc=src.loc
			src<<"Griffin has the special ability of teleporting it's Summoner as long as you hold down Z when you wish to be teleported."
		if(WhatsBeingSummoned=="Wolf Zune")
			var/mob/Summons/Controllable_Summons/Zune/SU=new();SU.Owner=src;SU.loc=src.loc
		if(WhatsBeingSummoned=="Wolf Zute")
			var/mob/Summons/Controllable_Summons/Zute/SU=new();SU.Owner=src;SU.loc=src.loc
		if(WhatsBeingSummoned=="Wolf Coro")
			var/mob/Summons/Controllable_Summons/Coro/SU=new();SU.Owner=src;SU.loc=src.loc

*/







mob/proc/Unsummon(WhatsBeingUnsummoned)
	if(WhatsBeingUnsummoned=="Generic Slugs")
		for(var/mob/Summons/NPC_Summons/Slugs/Generic_Slug/A in world)
			if(A.Owner==src)
				A.Vitality=0;A.Death(src)
	if(WhatsBeingUnsummoned=="Katsuya")
		for(var/mob/Summons/Controllable_Summons/Slugs/Katsuya/A in world)
			if(src.Ride)
				src.Ride=0
				if(src.y>A.y)
					src.y-=2;src.Frozen=0;src.layer=MOB_LAYER
			if(A.Owner==src)
				A.Vitality=0;A.Death(src)

	if(WhatsBeingUnsummoned=="Generic Snakes")
		for(var/mob/Summons/NPC_Summons/Snakes/Generic_Snake/A in world)
			if(A.Owner==src)
				A.Vitality=0;A.Death(src)

	if(WhatsBeingUnsummoned=="Fairy Joy")
		for(var/mob/Summons/Controllable_Summons/Fairy/Joy/A in world)
			if(A.Owner==src)
				A.Vitality=0;A.Death(src)
	if(WhatsBeingUnsummoned=="Fairy Ene")
		for(var/mob/Summons/Controllable_Summons/Fairy/Ene/A in world)
			if(A.Owner==src)
				A.Vitality=0;A.Death(src)
	if(WhatsBeingUnsummoned=="Fairy Nega")
		for(var/mob/Summons/Controllable_Summons/Fairy/Nega/A in world)
			if(A.Owner==src)
				A.Vitality=0;A.Death(src)
	if(WhatsBeingUnsummoned=="Fairy Inf")
		for(var/mob/Summons/Controllable_Summons/Fairy/Inf/A in world)
			if(A.Owner==src)
				A.Vitality=0;A.Death(src)
/*
	if(WhatsBeingUnsummoned=="Wolf Darke")
		for(var/mob/Summons/Controllable_Summons/Darke/A in world)
			if(A.Owner==src)
				A.Vitality=0;A.Death(src)
	if(WhatsBeingUnsummoned=="Wolf Griffin")
		for(var/mob/Summons/Controllable_Summons/Griffin/A in world)
			if(A.Owner==src)
				A.health=0;A.Death(src)
	if(WhatsBeingUnsummoned=="Wolf Zune")
		for(var/mob/Summons/Controllable_Summons/Zune/A in world)
			if(A.Owner==src)
				A.health=0;A.Death(src)
	if(WhatsBeingUnsummoned=="Wolf Zute")
		for(var/mob/Summons/Controllable_Summons/Zute/A in world)
			if(A.Owner==src)
				A.health=0;A.Death(src)
	if(WhatsBeingUnsummoned=="Wolf Coro")
		for(var/mob/Summons/Controllable_Summons/Coro/A in world)
			if(A.Owner==src)
				A.health=0;A.Death(src)





*/