obj/Jutsu
	SleeperSmoke
		icon='Icons/Jutsu/NarutoStuff.dmi'
		icon_state="SmokeR"
		layer=MOB_LAYER+1
		New()
			flick("SmokeA",src)
			spawn()
				while(src)
					for(var/mob/M in src.loc)
						M.Status="Asleep";M.icon_state="dead"
						M.StatusEffected=rand(60,120)
					sleep(10)
			spawn(25)
				flick("SmokeD",src)
				del(src)
mob/var/tmp
	Clone=0
	KBunshinOn=0

mob/var/tmp/NotGettingBurnt=0
mob/Clones
	Clone=1
	NPC=1
	density=0
	var
		tmp/altername
		tmp/alterlastname
		tmp/Tackling=0
		tmp/CloneType="Bunshin"
		tmp/SleepingInTheSky=0
		tmp/CloneEffect=""
	Clone
		proc
			CallEffect()
				var/mob/M=src.Owner
				var/obj/Effects/SmokeCloud/S=new();S.loc=locate(src.x,src.y,src.z)
				spawn()
					if(SleepingInTheSky)
						for(var/turf/T in oview(4,src))
							var/obj/Jutsu/SleeperSmoke/A=new();A.Owner=M;A.loc=T
					if(src.CloneType=="Crow")
						spawn() src.Murder_Of_Crows(1)
					if(src.CloneType=="KBunshin")
						if(M.KBunshinOn)
							M.firing=0;M.KBunshinOn=0
							M.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;M.client.eye=M;M.controlled=null

					if(CloneEffect=="Fire")
						src.NotGettingBurnt=1
						for(var/turf/T in oview(2,src))
							var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=src.loc;KK.Capacity=src.Capacity*0.5;KK.Owner=src.Owner;KK.icon_state="5";KK.JutsuLevel=src.Capacity/4

					if(CloneEffect=="Wind")
						var/turf/T=src.loc
						PushBackOfEpicProportions(M,5,T)
				spawn()
					src.loc=null
					spawn(100)
						del(src)
		Click()
			if(CloneType=="KBunshin"||CloneType=="KKBunshin"||CloneType=="TKageBunshin")
				if(usr.Charging&&src.Owner==usr)
					for(var/mob/M in world)
						if(usr==M.target)
							M.target=null
					var/ax=usr.x;var/ay=usr.y;var/az=usr.z
					var/c=usr.dir
					usr.loc=src.loc;usr.dir=src.dir
					src.loc=locate(ax,ay,az);src.dir=c
					return
				else
					..()
		Bump(atom/M)
			if(istype(M,/mob/)) // If they run into the player
				if(M == src.Owner||M.name==src.name)
					return
				else
					if(CloneType=="KBunshin"||CloneType=="TKageBunshin"||CloneType=="KKBunshin"||CloneType=="Crow"||CloneType=="Fire"||CloneType=="Wind")
						var/da=rand(1,3)
						if(da==1)
							src.Left_Hand_Attack()
						if(da==2)
							src.Right_Hand_Attack()
						else
							src.Kick()
		Del()
			..()


mob/proc/Clone_Jutsu()
	src.ChakraDrain(2000)
	src.Handseals(1)
	if(src.HandsSlipped) return
	var/mob/Clones/Clone/A=new();var/obj/Effects/SmokeCloud/S=new()
	A.Sprinting=1
	for(var/mob/M in range(15,src))
		if(src==M.target)
			M.target=A
			for(var/image/x in M.client.images)
				if(x.icon=='Icons/HUD/target1.dmi'&&x.icon_state!="Number2")
					del(x)
			var/image/I = image('Icons/HUD/target1.dmi',A);M<<I
	if(A)
		A.name="[src]";A.Owner=src
		A.icon=src.icon;A.overlays+=src.overlays;A.underlays+=src.underlays
		A.loc=locate(src.x+1,src.y,src.z);S.loc=locate(A.x,A.y,A.z)
	spawn(600)
		del(A)
mob/proc/Shadow_Clone_Jutsu(Effect="")
	var/ChakraLoss=src.Chakra*0.5;src.Chakra-=ChakraLoss
	src.Handseals(1)
	if(src.HandsSlipped) return
	var/mob/Clones/Clone/K=new();var/obj/Effects/SmokeCloud/S=new()
	for(var/mob/M in range(15,src))
		if(src==M.target)
			M.target=K
			for(var/image/x in M.client.images)
				if(x.icon=='Icons/HUD/target1.dmi'&&x.icon_state!="Number2")
					del(x)
			var/image/I = image('Icons/HUD/target1.dmi',K);M<<I
	K.loc=locate(src.x,src.y,src.z);S.loc=locate(src.x,src.y,src.z);src.KBunshinOn=1
	src.controlled=K;src.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE;src.client.eye=K
	if(K)
		for(var/V in src.vars)
			var/list/BAD = list("Owner","Clone","key","ckey","client","type","parent_type","verbs","vars","group","x","y","z","loc","contents","controlled","alterV","alterC","alterR","OriginalVillage","Orank","OClan","ImmuneToDeath")
			if(!BAD.Find(V))
				K.vars[V] = src.vars[V]
		K.Sprinting=1;K.density=1
		K.icon=src.icon;K.overlays+=src.overlays
		K.name="[src.name]";K.Owner=src
		K.Physique=K.Physique/2;K.Capacity=K.Capacity/2;K.Control=K.Control/2
		if(src.Shadow_Clone_Precision)
			K.Physique=K.Physique;K.Capacity=K.Capacity;K.Control=K.Control
		src.KBunshinOn=1;src.firing=1
		K.icon_state="running";K.CloneType="KBunshin";K.Clone=1
		K.CloneEffect=Effect
	if(prob(5))
		src.PPasives_Add("Basic/Clone_Passives/Shadow_Clones")
	if(prob(5))
		src.PPasives_Add("Basic/Clone_Passives/Shadow_Clone_Precision")
mob/proc/Multi_Shadow_Clone()
	src.Handseals(1)
	if(src.HandsSlipped) return
	if(prob(50)&&src.Multiple_Shadow_Clone_Range==0)
		src.PPasives_Add("Basic/Clone_Passives/Multiple_Shadow_Clone_Range")
	var/Control=5+src.Multiple_Shadow_Clone_Range
	for(var/mob/M in range(15,src))
		if(src==M.target)
			M.target=null
			for(var/image/x in M.client.images)
				if(x.icon=='Icons/HUD/target1.dmi'&&x.icon_state!="Number2")
					del(x)
	if(Control<1)
		Control=rand(1,2)
	if(Control>5)
		Control=rand(4,5)
	src<<"Press Z to cancel early!"
	src.icon_state="handseal"
	var/CurrentControl=1
	while(Control>0&&src.icon_state=="handseal")
		if(src.Chakra<=500)
			Control=0
			CurrentControl=0
			return
		var/list/BAD = list("Owner","Clone","icon_state","RasenganD","ChidoriD","Rasenganon","Chidorion","WeaponInRightHand","WeaponInLeftHand","LeftHandSheath","RightHandSheath","GateIn","key","ckey","client","type","parent_type","verbs","vars","group","x","y","z","loc","contents","alterV","alterC","alterR","OriginalVillage","Orank","OClan","ImmuneToDeath","Owner","CopyMode","ChargedChakraForPunch")
		if(CurrentControl==1)
			for(var/turf/T in oview(1))
				if(prob(50)&&src.Chakra>500)
					var/mob/Clones/Clone/K=new();K.loc=T;K.Owner=src;K.CloneType="TKageBunshin"
					var/obj/Effects/SmokeCloud/S=new();S.loc=T
					sleep(1)
					src.Chakra-=rand(100,200)
					for(var/V in src.vars)
						if(!BAD.Find(V))
							K.vars[V] = src.vars[V]
					if(K)
						K.Vitality=1;K.Stamina=0;K.icon=src.icon;K.overlays+=src.overlays
						K.name="[src.name]";K.Physique=K.Physique/56;K.Capacity=K.Capacity/56;K.Control=K.Control/56
						K.Clone=1;K.Sprinting=1
						K.icon_state="running"
		else
			for(var/turf/T in oview(CurrentControl))
				if(!(T in oview(CurrentControl--)))
					if(prob(50)&&src.Chakra>500)
						var/mob/Clones/Clone/K=new();K.loc=T;K.Owner=src;K.CloneType="TKageBunshin"
						var/obj/Effects/SmokeCloud/S=new();S.loc=T
						sleep(1)
						src.Chakra-=rand(100,200)
						for(var/V in src.vars)
							if(!BAD.Find(V))
								K.vars[V] = src.vars[V]
						if(K)
							K.Vitality=1;K.Stamina=0;K.icon=src.icon;K.overlays+=src.overlays
							K.name="[src.name]";K.Physique=K.Physique/56;K.Capacity=K.Capacity/56;K.Control=K.Control/56
							K.Clone=1;K.Sprinting=1
							K.icon_state="running"
		if(CurrentControl>=Control)
			CurrentControl=0;Control=0
		CurrentControl+=1;Control-=1
		sleep(1)
mob/proc/Shadow_Shuriken()
	src.ChakraDrain(47500)
	src.Handseals(40)
	if(src.HandsSlipped) return
	for(var/obj/Jutsu/Weapons/A in oview(10))
		if(A.Owner==src&&!A.ShadowClone&&findtext(A.icon_state,"Shuriken")&&!A.StateChanged&&!A.Clay)
			for(var/turf/T in oview(1,A))
				var/obj/Jutsu/Weapons/A2=new()
				var/obj/Effects/SmokeCloud/A12=new()
				spawn(70)
					del(A2)
				A12.loc=T
				A2.ShadowClone=1
				A2.Damage1=A.Damage1;A2.Damage2=A.Damage2;A2.Type=A.Type;A2.Owner=A.Owner
				A2.Throwing_Speed=A.Throwing_Speed;A2.Critical_Ratio=A.Critical_Ratio
				A2.Effect=A.Effect;A2.Exploding=A.Exploding;A2.Path=A.Path;A2.SeIconstate=A.SeIconstate
				A2.loc=T;walk(A2,A.dir)




mob/proc/Shadow_Clone_Explosion()
	src.ChakraDrain(10000)
	src.Handseals(10)
	if(src.HandsSlipped) return
	spawn()
		for(var/mob/Clones/Clone/B in world)
			if(B.Owner==src&&B.CloneType!="Bunshin")
				var/obj/Jutsu/Explosion/K=new();K.loc=B.loc;K.Owner=src
				del(B)