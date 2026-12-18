var/ScrollIsIn="Not Currently Taken"
var/PreviousLocation
mob/var/tmp/HasHiddenScroll=0
obj
	Hidden_Ninja_Scroll
		icon='Icons/HUD/Items.dmi'
		icon_state="Hidden Ninja Scroll"
		density=1
		layer=MOB_LAYER+1
		var
			VillageIn=""
			CanBeTaken=1
		proc
			ScrollWait()
				src.CanBeTaken=0
				sleep(6000)
				src.CanBeTaken=1
				return
obj/var/VillagePost="None"
obj
	VillageScrollPost
		icon='Icons/Map/Turfs/Post.dmi'
		icon_state="1"
		layer=MOB_LAYER
		density=1
		pixel_y=32
	VillageScrollPostBottom
		icon='Icons/Map/Turfs/Post.dmi'
		icon_state="2"
		density=0
		layer=OBJ_LAYER
mob/var/tmp/delivered=0
mob/var/tmp/pickedup=0

mob/Bump(obj/src)
	..()
	if(istype(src,/obj/Hidden_Ninja_Scroll))
		var/obj/Hidden_Ninja_Scroll/H=src
		if(!usr.client) return
		if(usr.Village!=H.VillageIn)
			if(!H.CanBeTaken)
				usr<<"Not yet, there is a 10 minute delay"
				return
			if(usr.pickedup)
				return
			usr.pickedup=1
			sleep(1)
			PreviousLocation=H.loc
			H.loc=usr;usr.loc=PreviousLocation
			usr.HasHiddenScroll=1
			ScrollIsIn="Not Currently Taken"
			for(var/obj/VillageScrollPost/V in usr.loc)
				V.density=1
			if(H.VillageIn=="")
				world<<"<font color=red size=2>[usr] has picked up the Hidden Ninja Scroll!</font>"
			else
				world<<"<font color=red size=2>[usr] has stolen the Hidden Ninja Scroll from the [H.VillageIn] Temple!</font>"
				usr.amission++
		else
			return 0

	else if(istype(src,/obj/VillageScrollPost))
		var/obj/O=src
		if(!usr.client) return
		if(usr.HasHiddenScroll&&usr.Village==O.VillagePost)
			if(usr.delivered) return
			usr.delivered=1
			spawn(100)
				usr.delivered=0
			for(var/obj/Hidden_Ninja_Scroll/H in usr.contents)
				H.loc=locate(O.x,O.y+1,O.z)
				usr.HasHiddenScroll=0
				H.VillageIn=O.VillagePost
				world<<"<font color=red size=2>[usr] delivered the Hidden Ninja Scroll to the [O.VillagePost] Temple</font>"
		//		if(usr.JutsuInLearning!="") usr.JutsuEXPCost+=10000
		//		if(usr.JutsuDelay>0) usr.JutsuDelay-=round(usr.JutsuDelay/10)
				usr.pickedup=0
				usr.VMorale+=3;usr.PassivePoints+=25
				usr.amission++
				ScrollIsIn="[O.VillagePost]"
				H.ScrollWait()
			return 0
		else if(usr.Village!=O.VillagePost)
			usr<<"You cannot deliver it to a village other than your own!"
			return
//	else if(istype(src,/obj/FakeSwarm))
//		if(src.Person!=usr)
//			usr.loc=src.loc
//			return
/*	else if(istype(src,/obj))//if it's obj...
		if(istype(src,/obj/NinjaEquipment/TheWires))
			viewers(10,usr)<<"[usr] tripped over the wire.";usr.Stun=11
			for(var/obj/NinjaEquipment/TheWires/W in oview(25,src))
				if(W.x==src.x||W.y==src.y)
					del(W)
				del(src)
			return//return..
*/

