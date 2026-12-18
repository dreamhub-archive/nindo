mob/var/Target
mob/var/tmp
	QuickThingTarget=0
	TargetPerm=0
	target
mob/proc/DeleteTarget()
	src.target=null
	if(!src.client)
		return
	for(var/image/x in usr.client.images)
		if(x.icon=='target1.dmi'&&x.icon_state!="Number2")
			del(x)

mob/proc
	SwitchT(mob/M)
		if(M.target==src)
			return
mob/var/tmp
	ntarget = 0
mob
	proc
		Target()
			if(!src.target)
				src << "You need to target first"
				src.ntarget = 1
			else
				src.ntarget = 0
mob
	MouseDown()
		var/targetrange=11
		if(usr.Sharingan_On_You&&usr.Sharingan_Activated||usr.Sharingan_On_You&&usr.Mangekyo_Activated)
			targetrange=targetrange+11
		if(src==usr||get_dist(src,usr) >= targetrange&&!usr.TargetPerm)
			usr.TargetPerm=0;usr.DeleteTarget();return
		for(var/image/x in usr.client.images)
			if(x.icon=='Icons/HUD/target1.dmi'&&x.icon_state!="Number2")
				del(x)
		var/image/I = image('Icons/HUD/target1.dmi',src)
		usr<<I
		usr.QuickThingTarget=1
		spawn(30)
			usr.QuickThingTarget=0
		usr.target=src
		if(!src.client)
			usr<<"<b>You target [src]."
		else
			if(src.name in usr.namesknown)
				usr<<"<b>You target [src]."
				if(usr.Sand_Watch)
					usr<<"[src] has [src.Sand_On_Body] Sand covering their bodies."
			else
				usr<<"<b>You target the [src.Village] Ninja."
				if(usr.Sand_Watch)
					usr<<"[src.Village] Ninja has [src.Sand_On_Body] Sand covering their bodies."

