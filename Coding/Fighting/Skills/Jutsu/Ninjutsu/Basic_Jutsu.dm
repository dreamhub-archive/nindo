mob/var/tmp/ChakraToFeet=0
mob/proc/Chakra_To_Feet()
	src<<"You convert Chakra to your Feet."
	src.ChakraToFeet=1
	while(src.ChakraToFeet)
		src.Chakra-=10
		sleep(100)


mob/var/tmp
	InHenge=0
mob/var
	Oicon
	savedname="None"
mob/var/list
	Overlays
	Underlays
mob/proc
	Exit_Henge(WithoutCloud=0)
		if(WithoutCloud)
			var/obj/Effects/SmokeCloud/S=new()
			S.loc=locate(src.x,src.y,src.z);src.overlays=null;src.underlays=null
		src.icon=src.Oicon
		src.overlays+=src.HairBase
		src.overlays+=src.HairBangs
		src.overlays+=src.HairTop
		src.overlays+=src.HairBack
		src.overlays+=usr.Overlays
		src.underlays+=usr.Underlays;src.name=src.savedname;src.InHenge=0
	Transformation_Jutsu()
		if(src.InHenge)
			src.Exit_Henge()
		else
			if(src.firing)
				return
			if(src.target)
				var/mob/M=src.target
				src.Handseals(5)
				if(src.HandsSlipped) return
				src.ChakraDrain(100)
				var/obj/Effects/SmokeCloud/S=new();S.loc=locate(src.x,src.y,src.z)
				src.Oicon=src.icon;src.savedname=src.name
				src.name=M.name;src.firing=0
				src.Overlays=src.overlays.Copy();src.Underlays=src.underlays.Copy()
				src.overlays=src.overlays.Remove(src.overlays);src.underlays=src.underlays.Remove(src.overlays)
				src.icon=M.icon;src.overlays+=M.overlays;src.underlays+=M.underlays
				src.InHenge=1;src.mouse_over_pointer=M.mouse_over_pointer
			else
				src<<"You need a target!";return
/*			else if(src.SavedHengeIcon)
						src.Handseals(35)
						if(src.HandsSlipped) return
						src.chakra-=JutsuCost
						var/obj/SmokeCloud/S=new()
		//				if(prob(50))
		//					view() << "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Transform!"
						S.loc=locate(src.x,src.y,src.z)
						src.Oicon=src.icon
						src.savedname=src.name
						src.name=src.SavedHengeName
						src.firing = 0
						src.Overlays=src.overlays.Copy()
						src.overlays=src.overlays.Remove(src.overlays)
						src.icon=src.SavedHengeIcon
						src.icon_state=src.SavedHengeIconState
						src.overlays=src.SavedHengeOverlays
						src.InHenge=1*/
///////////////////////
mob/var/tmp
	useshushin=0
	shunshin=0
	cantele=1
mob/proc
	Body_Flicker_Jutsu(Effect="")
		if(src.hyoushou||src.caught||src.knockedout||src.Stun>=1||src.Frozen||src.Status=="Asleep"||src.FrozenBind!=""||src.Kumosenkyuu||src.Shibari||src.CastingGenjutsu||src.client.eye!=src)
			return
		if(src.shunshin||!src.cantele||src.useshushin)
			return
		if(src.icon_state=="swimming"||src.Diving)
			src<<"The water bouyancy prevents you from fast movement.";return
		else
			var/ChakraCost=100;src.ChakraDrain(ChakraCost)
			if(prob(5))
				src.PPasives_Add("Basic/Shushin_Passives/Speeding")
			if(prob(5))
				src.PPasives_Add("Basic/Shushin_Passives/Quick_Movement")
			src.shunshin=1;src<<"Double click the area you wish to move quickly to!"
			if(Effect=="Fire")
				src.shunshin=5
			spawn(50)
				if(src.shunshin&&!src.Speeding)
					src.shunshin=0
///////////////////////
mob/Klog
	name = "Log"
	icon = 'Icons/Jutsu/NarutoStuff.dmi'
	icon_state= "Log"
	Vitality=10
	var/Controllable=0
	var/Effecf
	Death(mob/M,TBD)
		spawn(1)
			if(TBD==null) TBD=1000
			sleep(TBD/10)
			src.overlays=null;src.icon="NarutoStuff.dmi";src.icon_state="Log";var/obj/Effects/SmokeCloud/S = new /obj/Effects/SmokeCloud;S.loc=locate(src.x,src.y,src.z)
			var/mob/O=src.Owner
			if(src.Effecf=="Phoenix")
				src.InvulnerableToFire=1
				var/FireLocationX=src.x
				var/FireLocationY=src.y
				var/FireLocationZ=src.z
				var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=locate(FireLocationX+1,FireLocationY,FireLocationZ);KK.Capacity=O.Capacity*0.5;KK.Owner=O;KK.icon_state="5";KK.JutsuLevel=O.Capacity/4
				var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKK=new();KKK.loc=locate(FireLocationX-1,FireLocationY,FireLocationZ);KKK.Capacity=O.Capacity*0.5;KKK.Owner=O;KKK.icon_state="5";KKK.JutsuLevel=O.Capacity/4
				var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKK=new();KKKK.loc=locate(FireLocationX,FireLocationY+1,FireLocationZ);KKKK.Capacity=O.Capacity*0.5;KKKK.Owner=O;KKKK.icon_state="5";KKKK.JutsuLevel=O.Capacity/4
				var/obj/Jutsu/Elemental/Katon/Goukakyuu/KKKKK=new();KKKKK.loc=locate(FireLocationX,FireLocationY-1,FireLocationZ);KKKKK.Capacity=O.Capacity*0.5;KKKKK.Owner=O;KKKKK.icon_state="5";KKKKK.JutsuLevel=O.Capacity/4
			sleep(15)
			if(src.Effecf=="Phoenix"&&O)
				O.loc=src.loc
			del(src)
		..()
mob/proc
	Subsitution_Jutsu(Effect)
		if(src.firing||usr.Kaiten)
			return
		if(src.inso)
			src<<"Not while in Soutourou!";return
		src.ChakraDrain(2000)
		src.Handseals(5)
		if(src.HandsSlipped) return
		src<<"You've sucessfully used Body Subsitution! You've left behind a Clone as you have time to escape."
		src.firing=1;sleep(1);var/mob/Klog/L=new/mob/Klog
		L.Effecf=Effect
		if(src.Controlling_Replacement)
			L.Controllable=1
		L.Age=0;L.Max_Stamina=1;L.Owner=src;L.name=src.name;L.icon=src.icon;L.dir=src.dir;L.overlays=src.overlays;L.underlays=src.underlays;L.loc=locate(src.x,src.y,src.z)
		walk(L,0)
		spawn(30)
			if(L)
				L.Death(src,30)
		if(!src.ButterflyDance)
			for(var/mob/M in range(15,src))
				if(M&&src==M.target)
					M.target=L
					if(M&&M.client)
						for(var/image/x in M.client.images)
							if(x.icon=='target1.dmi'&&x.icon_state!="Number2")
								del(x)
						var/image/I = image('target1.dmi',L)
						M<<I
		src.invisibility=50
		var/image/QQ=image('target1.dmi',src,"Number2")
		src<<QQ
		src.invisibility=90
		spawn(50)
			src.firing=0
			src.invisibility=0
	//	while(src.invisibility>0)
	//		src.Chakra-=10
	//		sleep(5)
		del(QQ)
/////////////////////////
