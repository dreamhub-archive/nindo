
mob/var/tmp/atom/movable/controlled
mob/Move(l,d)
	if(src.InMirror)
		if(l!=src.loc)
			src.InMirror=0
	if(src.CheckIfFrozen())
		return 0
	if(controlled)
		step(controlled,d)
	else return ..()


mob/proc/CheckIfFrozen()
	if(src.FrozenBind!=""||src.Frozen2||src.knockedout||src.icon_state=="BeingCarried"||src.alreadytalkingtohim)
		return 1
	else
		return 0