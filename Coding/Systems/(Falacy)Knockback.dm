mob/var/tmp
	mob/ThrownBy
	ThrownDamage
proc/BackDir(var/Dir)
	if(Dir==1)	return 2
	if(Dir==2)	return 1
	if(Dir==4)	return 8
	if(Dir==8)	return 4
	if(Dir==5)	return 10
	if(Dir==6)	return 9
	if(Dir==9)	return 6
	if(Dir==10)	return 5
	return 0
proc/MyGetDist(var/atom/A1,var/atom/A2)
	if(!A1 || !A2)	return 999999
	if(A1.z!=A2.z)	return 999999
	else	return get_dist(A1,A2)
mob/proc/KnockBack(var/mob/M,var/SrcLoc)
	if(MyGetDist(src,M)>world.view-1)	return
	var/turf/T=get_step(M,get_dir(SrcLoc,M))
	if(T.Enter(M))
		M.loc=T;T.Entered(M)

mob/proc/EndKnockBack(/**/)
//	if(src.ThrownDamage!=null)	src.ThrownBy.StandardDamage(src,src.ThrownDamage,1)
	src.dir=BackDir(src.dir)
	src.ThrownBy=null
	src.ResetIS()

mob/proc/Throw(var/mob/M,var/ThrowDist,var/ThrowDir)
//	if(M.HasPerk("KnockBack Resistance"))	return
	spawn(-1)
		var/Dist=1
		M.ThrownBy=src
	//	M.ThrownDamage=src.STR-M.DEF
		while(M && Dist<=ThrowDist && M.ThrownBy)
			flick("KnockBack",M)
			M.icon_state="KnockBack"
			step(M,ThrowDir);Dist+=1
			sleep(1)
		if(M)
			M.ThrownBy=null
			if(M.icon_state=="KnockBack")
				M.dir=BackDir(M.dir)
				M.ResetIS()