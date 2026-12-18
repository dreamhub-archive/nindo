turf
	MouseEntered(src)
		if(usr.UsingAmaterasu)
			for(var/obj/Jutsu/Uchiha/AMA/T in usr.SusanooList)
				if(T.Owner==usr)
					walk_towards(T,src)
	/*
//Iwazuka Stuff
		if(usr.Guiding!=null&&usr.Guiding!="")
			for(var/mob/Kibaku/K in world)
				if(usr.Guiding==K)
					walk_towards(K,src)
				*/
		if(usr.usemurderofcrows)
			for(var/mob/Jutsu/MurderCrows/A in world)
				if(A.Owner==usr)
					walk_towards(A,src)
	/*
		for(var/mob/Klog/A in world)
			if(A.Controllable&&A.Owner==usr)
				walk_towards(A,src)
		for(var/mob/Klog2/A in world)
			if(A.Controllable&&A.Owner==usr)
				walk_towards(A,src)*/
/*		for(var/obj/Jutsu/Weapons/A in world)
			if(A.Owner==usr&&A.Clay==2)
				walk_towards(A,src)
		for(var/mob/Bugs/Kekkai/A in world)
			if(A.Owner==usr)
				walk_towards(A,src)
		for(var/mob/Bees/Bee/A in world)
			if(A.Owner==usr)
				walk_towards(A,src)
*/
mob/Click()//this will make it so if you click the turf your pet will walk to it			//like in MJ
	if(istype(src,/mob/Clones/Clone/))
		if(src.Clone_Swap&&src.Charging||src.Advanced_Clone_Swap)
			if(src.Owner==usr)
				for(var/mob/M in world)
					if(usr==M.target)
						M.target=null
				var/ax=usr.x;var/ay=usr.y;var/az=usr.z
				var/c=usr.dir
				usr.loc=src.loc;usr.dir=src.dir
				src.loc=locate(ax,ay,az);src.dir=c
				return
	if(usr.Controlled_Feeding)
		for(var/obj/Jutsu/Elemental/Suiton/SuitonSuikoudan/D in world)
			if(D.Owner==usr&&D.Diving)
				walk_towards(D,src,1)
				sleep(70)
				walk(D,0)
	for(var/mob/Puppet/K in world)
		if(K.Owner==usr&&K.ControlType=="Mouse")
			walk_towards(K,src)
	for(var/mob/Sand/SunaNoTate/B in world)
		if(B.Owner==usr)
			walk_towards(B,src,1)
			sleep(70)
			walk(B,0)
	for(var/mob/Clones/Clone/K in world)
		if(K.Owner==usr&&!K.Tackling&&K.CloneType!="KBunshin")
			walk_towards(K,src)
	for(var/obj/Jutsu/Weapons/A in world)
		if(A.Owner==usr&&A.Clay==3)
			walk_towards(A,src)
	for(var/mob/NPC/Animals/P in world)
		var/mob/O=src.Owner
		if(P.Owner == usr&&!P.Frozen&&P.FrozenBind==""&&O.Controlled_Taming)
			walk_towards(P,src,1,1)
		else
			..()
/*
	for(var/mob/NPC/KumojinSpider/AK in world)
		if(AK.Owner==usr)
			if(AK.Frozen||AK.knockedout)
				return
			else
				walk_towards(AK,src)*/
				/*
*/
	for(var/mob/Summons/Controllable_Summons/K in world)
		if(K.Owner==usr)
			walk_towards(K,src)
/*	for(var/obj/Jutsu/Kiro/ChakraShuriken/A in view(10,usr))
		if(A.Controllable&&A.Owner==usr)
			walk_towards(A,src)
			usr.chakra-=10
//Kikkaichu
	for(var/obj/WEAPONS/Shuriken/A in view(10,usr))
		if(usr.ShurikenMode)
			if(A.icon_state=="throw")
				walk_towards(A,src)
				usr.chakra-=10
	for(var/mob/pet/P in world)
		if(P.Owner == usr&&P.Frozen == 0&&P.FrozenBind=="")
			if(prob(2))
				usr.Training+=0.1;if(usr.Training>50) usr.Training=50
			if(prob(0.1))
				usr.SpeedTraining+=0.1;if(usr.SpeedTraining>5) usr.SpeedTraining=5
			walk_towards(P,src,1)*/
	..()
turf/Click()//this will make it so if you click the turf your pet will walk to it			//like in MJ
	for(var/mob/Clones/Clone/K in world)
		if(K.Owner==usr&&!K.Tackling&&K.CloneType!="KBunshin")
			walk_to(K,src)
	for(var/mob/Sand/SunaNoTate/B in world)
		if(B.Owner==usr)
			walk_to(B,src,,1)
	for(var/mob/Puppet/K in world)
		if(K.Owner==usr&&K.ControlType=="Mouse")
			walk_to(K,src)
	for(var/obj/Jutsu/Weapons/A in world)
		if(A.Owner==usr&&A.Clay==3)
			walk_to(A,src)
	if(usr.Controlled_Feeding)
		for(var/obj/Jutsu/Elemental/Suiton/SuitonSuikoudan/D in world)
			if(D.Owner==usr&&D.Diving)
				walk_to(D,src,1)
				sleep(70)
				walk(D,0)
	for(var/mob/NPC/Animals/P in world)
		var/mob/O=P.Owner
		if(P.Owner == usr&&!P.Frozen&&P.FrozenBind==""&&O.Controlled_Taming)
			walk_to(P,src,1,1)
		else
			..()
	/*
	for(var/obj/Jutsu/Kiro/ChakraShuriken/A in view(10,usr))
		if(A.Controllable&&A.Owner==usr)
			walk_to(A,src)
			usr.chakra-=10
*/
	for(var/mob/Summons/Controllable_Summons/K in world)
		if(K.Owner==usr)
			walk_to(K,src)
/*
	for(var/obj/WEAPONS/Shuriken/A in view(10,usr))
		if(usr.ShurikenMode)
			if(A.icon_state=="throw")
				walk_to(A,src)
				usr.chakra-=10
	for(var/mob/NPC/KumojinSpider/AK in world)
		if(AK.Owner==usr)
			if(AK.Frozen||AK.knockedout)
				return
			else
				walk_to(AK,src)
*/
	..()
obj/Click()//this will make it so if you click the turf your pet will walk to it			//like in MJ
	for(var/mob/Clones/Clone/K in world)
		if(K.Owner==usr&&!K.Tackling&&K.CloneType!="KBunshin")
			walk_to(K,src)
	for(var/obj/Jutsu/Weapons/A in world)
		if(A.Owner==usr&&A.Clay==3)
			walk_to(A,src)
	for(var/mob/Sand/SunaNoTate/B in world)
		if(B.Owner==usr)
			walk_to(B,src,,1)
	for(var/mob/Puppet/K in world)
		if(K.Owner==usr&&K.ControlType=="Mouse")
			walk_to(K,src)
	if(usr.Controlled_Feeding)
		for(var/obj/Jutsu/Elemental/Suiton/SuitonSuikoudan/D in world)
			if(D.Owner==usr&&D.Diving)
				walk_to(D,src,1)
				sleep(70)
				walk(D,0)


	for(var/mob/NPC/Animals/P in world)
		var/mob/O=P.Owner
		if(P.Owner == usr&&!P.Frozen&&P.FrozenBind==""&&O.Controlled_Taming)
			walk_to(P,src,1,1)
		else
			..()
/*

	for(var/mob/NPC/KumojinSpider/AK in world)
		if(AK.Owner==usr)
			if(AK.Frozen||AK.knockedout)
				return
			else
				walk_to(AK,src)

	for(var/obj/Jutsu/Kiro/ChakraShuriken/A in view(10,usr))
		if(A.Controllable&&A.Owner==usr)
			walk_to(A,src)
			usr.chakra-=10
*/
	for(var/mob/Summons/Controllable_Summons/K in world)
		if(K.Owner==usr)
			walk_to(K,src)
/*
	for(var/obj/WEAPONS/Shuriken/A in view(10,usr))
		if(usr.ShurikenMode)
			if(A.icon_state=="throw")
				walk_to(A,src)
				usr.chakra-=10

*/
	..()