obj/Effects
	icon='NarutoStuff.dmi'
	density=0
	layer=TURF_LAYER+1
	summoneffect
		icon_state="summoneffect"
	summoncircle
		icon_state="summoncircle"


obj/Summons
	var
		Owner
	Rashoumon
		icon='Rashoumon.dmi'
		layer=MOB_LAYER+1
		density=1
		pixel_x=-64
		New()
			..()
			if(src.icon=='Rashoumon.dmi')
				spawn()
					if(src.dir==NORTH||src.dir==SOUTH)
						var/obj/Summons/Rashoumon/RashDense/A=new();A.Owner=src;A.loc=locate(src.x-2,src.y,src.z)
						var/obj/Summons/Rashoumon/RashDense/B=new();B.Owner=src;B.loc=locate(src.x-1,src.y,src.z)
						var/obj/Summons/Rashoumon/RashDense/C=new();C.Owner=src;C.loc=locate(src.x+1,src.y,src.z)
						var/obj/Summons/Rashoumon/RashDense/D=new();D.Owner=src;D.loc=locate(src.x+2,src.y,src.z)
					if(src.dir==EAST||src.dir==WEST)
						var/obj/Summons/Rashoumon/RashDense/A=new();A.Owner=src;A.loc=locate(src.x,src.y+1,src.z)
						var/obj/Summons/Rashoumon/RashDense/B=new();B.Owner=src;B.loc=locate(src.x,src.y+2,src.z)
						var/obj/Summons/Rashoumon/RashDense/C=new();C.Owner=src;C.loc=locate(src.x,src.y+3,src.z)
				spawn(300)
					for(var/obj/Summons/Rashoumon/RashDense/AS in world)
						if(AS.Owner==src.Owner)
							del(AS)
					for(var/turf/T in oview(5))
						var/obj/Effects/SmokeCloud/S=new();S.loc=T
					del(src)
		RashDense
			density=1
			icon=null

