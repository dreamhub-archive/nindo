mob/var/tmp/HarunoBy=""
mob/var/tmp/HarunoDelay=0
obj/Jutsu/leaftrap/Lhand
	icon = 'Icons/Jutsu/NinjutsuTechniques.dmi'
	icon_state = ""
	layer = MOB_LAYER+99999999
	var/tmp/CapturePerson
	New()
		..()
		spawn()
			while(src)
				sleep(11)
				if(src.icon_state=="fist")
					for(var/mob/M in src.loc)
						var/mob/O=src.Owner
						if(M==O)
							return
						if(M.sphere|M.intsu|M.ingat|M.Kaiten)
							del(src)
						if(M.FrozenBind=="")
							M<<"You've been binded by the Leaf Bind!";M.FrozenBind="Haruno";src.CapturePerson=M
						if(M.FrozenBind=="Haruno"&&O.Guarding)
							M<<"The grip tightens on you!"
							M.DamageProc(O.Capacity*10,"Stamina",O)
						sleep(11)
				sleep(11)
			spawn(120)
			del(src)
	Del()
		var/mob/M=src.CapturePerson
		var/mob/O=src.Owner
		if(M)
			M<<"You've been freed!";M.FrozenBind="";M.Death(O)
		sleep(5)
		..()

mob/proc/LeafBind()
	src.Target()
	if(src.ntarget)
		return
	var/mob/M=src.target
	if(M in oview(6))
		src.ChakraDrain(10000)
		src.Handseals(10)
		if(src.HandsSlipped) return
		var/obj/Jutsu/leaftrap/Lhand/A=new();A.loc = locate(M.x,M.y,M.z);A.Owner=src
		src<<"You prepare the leaves around [M]!"
		flick("bind",A);sleep(15);A.icon_state = "fist"