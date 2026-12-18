
mob/var/tmp
	ControlClients
	Moving
	MN;MS;ME;MW
	QueN;QueS;QueE;QueW
	Sprinting=0
	MovementSpeed=3.5
	list/SprintDirs
mob/Move(var/turf/NewLoc,NewDir)
	if(src.Sprinting)
		if(src.CurrentMission=="(E)Jog Walk"|src.CurrentMission=="(D)Jog Walk Lv.2"|src.CurrentMission=="(D)Jog Walk Lv.3"|src.CurrentMission=="(A)Jog Walk Lv.4")
			src.NumberOfSteps++
//	if(src.Sprinting && !src.density && NewLoc.Enter(src))
//	if(src.client)
	//	if(src.client.eye!=src)	return
	//	src.overlays-=PressF
	//	if(NewLoc.Enter(src))	for(var/mob/NPCs/Humans/Generic_Talkers/N in get_step(NewLoc,NewDir))
	//		src.overlays-=PressF;src.overlays+=PressF	//if they can move check 2 in front

	return ..()
mob/proc
	ScreenShake()
		if(!src.client)
			return
		if(src.knockedout||src.Dead)
			return
		for(var/client/C in src.ControlClients)
			for(var/i=1;i<=5;i++)
				var/PickedAmt=rand(4,8)
				var/PickedDir=pick("pixel_x","pixel_y")
				C.vars[PickedDir]+=PickedAmt
				sleep(1);if(!src || !C)	return
				C.vars[PickedDir]-=PickedAmt
mob/proc
	ResetIS(/**/)
		if(src.Sprinting&&src.icon_state!="swimming"&&src.icon_state!="shika")	src.icon_state="running"
		else
			if(src.icon_state!="swimming"&&src.icon_state!="shika")
				src.icon_state=""
	ResetFocus()
		if(src.client.eye==locate(289,100,1))	src.client.eye=src
	MovementLoop()
		walk(src,0)
		if(src.FrozenBind!=""||src.AttackFrozen||src.icon_state=="Katon"||src.Frozen||src.Frozen2/*||src.UsingHealthPack*/||src.CastingGenjutsu||src.Status=="Asleep"||src.Kumosenkyuu||src.Guarding||src.Stun>0||src.knockedout||src.SoundSpinningKick||src.icon_state=="handseal"&&src.controlled==null||src.icon_state=="Controlling"&&src.controlled==null||src.icon_state=="BeingCarried"||src.icon_state=="Power"||src.alreadytalkingtohim)
			return
		if(src.Moving)	return;src.Moving=1
		var/FirstStep=1
		while(src.MN || src.ME || src.MW || src.MS || src.QueN || src.QueS || src.QueE || src.QueW)
			if(src.MN || src.QueN)
				if(src.ME || src.QueE)	if(!step(src,NORTHEAST) && !step(src,NORTH))	step(src,EAST)
				else if(src.MW || src.QueW)	if(!step(src,NORTHWEST) && !step(src,NORTH))	step(src,WEST)
				else	step(src,NORTH)
			else	if(src.MS || src.QueS)
				if(src.ME || src.QueE)	if(!step(src,SOUTHEAST) && !step(src,SOUTH))	step(src,EAST)
				else if(src.MW || src.QueW)	if(!step(src,SOUTHWEST) && !step(src,SOUTH))	step(src,WEST)
				else	step(src,SOUTH)
			else	if(src.ME || src.QueE)	step(src,EAST)
			else	if(src.MW || src.QueW)	step(src,WEST)
			src.QueN=0;src.QueS=0;src.QueE=0;src.QueW=0
			if(FirstStep)	{sleep(1);FirstStep=0}
			sleep(src.GetMovementSpeed())
		src.Moving=0

mob/verb
	MoveNorth()
		set hidden=1;set instant=1
		if(src.controlled!=null&&src.controlled!="")
			src=src.controlled
		src.ResetFocus()
		src.SprintCheck("North")
		if(src.screwed)
			step(src,WEST)
			return
		if(src.FrozenBind!=""||src.AttackFrozen||src.icon_state=="Katon"||src.Frozen||src.Frozen2/*||src.UsingHealthPack*/||src.CastingGenjutsu||src.Status=="Asleep"||src.Kumosenkyuu||src.Guarding||src.Stun>0||src.knockedout||src.SoundSpinningKick||src.icon_state=="handseal"&&src.controlled==null||src.icon_state=="Controlling"&&src.controlled==null||src.icon_state=="BeingCarried"||src.icon_state=="Power"||src.alreadytalkingtohim)
			return
		if(src.ClanCreate)
			return
		if(src.Bone<5)
			src<<"You can't move! Your Bones are too damaged!";return

		src.MN=1;src.MS=0;QueN=1;src.MovementLoop()
	StopNorth()
		set hidden=1;set instant=1
		if(src.controlled!=null&&src.controlled!="")
			src=src.controlled
		src.MN=0;src.SprintCancel()

	MoveSouth()
		set hidden=1;set instant=1
		if(src.controlled!=null&&src.controlled!="")
			src=src.controlled
		src.ResetFocus()
		src.SprintCheck("South")
		if(src.screwed)
			step(src,NORTH)
			return
		if(src.FrozenBind!=""||src.AttackFrozen||src.icon_state=="Katon"||src.Frozen||src.Frozen2/*||src.UsingHealthPack*/||src.CastingGenjutsu||src.Status=="Asleep"||src.Kumosenkyuu||src.Guarding||src.Stun>0||src.knockedout||src.SoundSpinningKick||src.icon_state=="handseal"&&src.controlled==null||src.icon_state=="Controlling"&&src.controlled==null||src.icon_state=="BeingCarried"||src.icon_state=="Power"||src.alreadytalkingtohim)
			return
		if(src.ClanCreate)
			return
		if(src.Bone<5)
			src<<"You can't move! Your Bones are too damaged!";return
		src.MN=0;src.MS=1;QueS=1;src.MovementLoop()
	StopSouth()
		set hidden=1;set instant=1
		if(src.controlled!=null&&src.controlled!="")
			src=src.controlled
		src.MS=0;src.SprintCancel()

	MoveEast()
		set hidden=1;set instant=1
		if(src.controlled!=null&&src.controlled!="")
			src=src.controlled
		src.ResetFocus()
		src.SprintCheck("East")
		if(src.screwed)
			src.Kick();return
		if(src.FrozenBind!=""||src.AttackFrozen||src.icon_state=="Katon"||src.Frozen||src.Frozen2/*||src.UsingHealthPack*/||src.CastingGenjutsu||src.Status=="Asleep"||src.Kumosenkyuu||src.Guarding||src.Stun>0||src.knockedout||src.SoundSpinningKick||src.icon_state=="handseal"&&src.controlled==null||src.icon_state=="Controlling"&&src.controlled==null||src.icon_state=="BeingCarried"||src.icon_state=="Power"||src.alreadytalkingtohim)
			return
		if(src.bcontrolled)
			return
		if(src.Bone<5)
			src<<"You can't move! Your Bones are too damaged!";return
		src.ME=1;src.MW=0;QueE=1;src.MovementLoop()
	StopEast()
		set hidden=1;set instant=1
		if(src.controlled!=null&&src.controlled!="")
			src=src.controlled
		src.ME=0;src.SprintCancel()

	MoveWest()
		set hidden=1;set instant=1
		if(src.controlled!=null&&src.controlled!="")
			src=src.controlled
		src.ResetFocus()
		src.SprintCheck("West")
		if(src.screwed)
			src.Left_Hand_Attack();return
		if(src.FrozenBind!=""||src.AttackFrozen||src.icon_state=="Katon"||src.Frozen||src.Frozen2/*||src.UsingHealthPack*/||src.CastingGenjutsu||src.Status=="Asleep"||src.Kumosenkyuu||src.Guarding||src.Stun>0||src.knockedout||src.SoundSpinningKick||src.icon_state=="handseal"&&src.controlled==null||src.icon_state=="Controlling"&&src.controlled==null||src.icon_state=="BeingCarried"||src.icon_state=="Power"||src.alreadytalkingtohim)
			return
		if(src.bcontrolled)
			return
		if(src.Bone<5)
			src<<"You can't move! Your Bones are too damaged!";return
		src.ME=0;src.MW=1;QueW=1;src.MovementLoop()
	StopWest()
		set hidden=1;set instant=1
		if(src.controlled!=null&&src.controlled!="")
			src=src.controlled
		src.MW=0;src.SprintCancel()

mob/Bump(var/atom/A)
//	return ..()
	var/Returnz=0
	if(isobj(A,/obj/Jutsu/Weapons/))
		Returnz=1
	if(Returnz==0)
		if(src.Sprinting&&!src.Bulldog)
			usr << sound('SFX/HitStrong.wav',0,0,10)
			spawn()	src.ScreenShake()
			src.CancelMovement()
			src.KnockBack(src,A)
			flick("hit",src);src.Voice("Hurt")
	return ..()

mob/proc/SprintCheck(var/TapDir)
	if(!src.SprintDirs)	src.SprintDirs=list()
	if(TapDir in src.SprintDirs)
		var/CanSpring=1
		if((src.Stamina/src.Max_Stamina)<0.1||src.deathcount>=6||src.Flame_Avatar)
			CanSpring=0
		if(src.BaikaCharged>0&&!src.intank)
			CanSpring=0
			src.MovementSpeed+=1
		if(!src.Sprinting)
			if((src.Stamina/src.Max_Stamina)>0.1&&src.deathcount<6&&src.Bone>19)
				if(CanSpring)
					src.Sprinting=1
				src.MovementSpeed-=((1+(src.Max_Running_Speed/5))+src.shika+src.Like_The_Wind*2)
				if(!src.icon_state || src.icon_state=="running")	src.ResetIS()
	else
		src.SprintDirs+=TapDir
		spawn(4)	src.SprintDirs-=TapDir

mob/proc/SprintCancel()
	if(!src.Sprinting)	return
	if(!src.MN && !src.MS && !src.ME && !src.MW)
		src.MovementSpeed=initial(src.MovementSpeed)
		src.Sprinting=0
		//PlaySound(view(),'2860__prz__zigzig.ogg')
		if(!src.icon_state || src.icon_state=="running")	src.ResetIS()

mob/proc/GetMovementSpeed()
	var/MovementDelay=src.MovementSpeed
	return	max(1,MovementDelay)

mob/proc/CancelMovement()
	src.MN=0;src.MS=0;src.MW=0;src.ME=0
	src.SprintCancel()