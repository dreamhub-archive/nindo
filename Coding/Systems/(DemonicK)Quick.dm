mob/proc/QuickCheck()
	if(src.knockedout||src.Stun>0||src.FrozenBind!=""||src.Frozen)
		return
	flick("zan",src)
	src.Quick()


mob/proc/Quick()
	var/atom/M=src
	var/ex;var/ey
	if(M.dir==NORTH)
		for(var/turf/T in range(2,M))
			if(T.x==M.x&&T.y>M.y)
				if(T.density) return
		for(var/obj/O in range(2,M))
			if(O.x==M.x&&O.y>M.y)
				if(O.density) return
		for(var/mob/P in range(2,M))
			if(P.x==M.x&&P.y>M.y)
				if(P.density) return
	if(M.dir==SOUTH)
		for(var/turf/T in range(12,M))
			if(T.x==M.x&&T.y<M.y)
				if(T.density) return
		for(var/obj/O in range(2,M))
			if(O.x==M.x&&O.y<M.y)
				if(O.density) return
		for(var/mob/P in range(2,M))
			if(P.x==M.x&&P.y<M.y)
				if(P.density) return
	if(M.dir==EAST)
		for(var/turf/T in range(2,M))
			if(T.y==M.y&&T.x>M.x)
				if(T.density) return
		for(var/obj/O in range(2,M))
			if(O.y==M.y&&O.x>M.x)
				if(O.density) return
		for(var/mob/P in range(2,M))
			if(P.y==M.y&&P.x>M.x)
				if(P.density) return
	if(M.dir==WEST)
		for(var/turf/T in range(2,M))
			if(T.y==M.y&&T.x<M.x)
				if(T.density) return
		for(var/obj/O in range(2,M))
			if(O.y==M.y&&O.x<M.x)
				if(O.density) return
		for(var/mob/P in range(2,M))
			if(P.y==M.y&&P.x<M.x)
				if(P.density) return
	if(M.dir==NORTH)
		var/turf/T = locate(M.x,M.y+2,M.z)
		if(!T) return
		if(T.x > world.maxx) ex=world.maxx
		else ex = T.x
		if(T.y > world.maxy) ey=world.maxy
		else ey = T.y
		if(T.density)
			return
	if(M.dir==EAST)
		var/turf/T = locate(M.x+2,M.y,M.z)
		if(!T) return
		if(T.x > world.maxx) ex=world.maxx
		else ex = T.x
		if(T.y > world.maxy) ey=world.maxy
		else ey = T.y
		if(T.density)
			return
	if(M.dir==SOUTH)
		var/turf/T = locate(M.x,M.y-2,M.z)
		if(!T) return
		if(T.x > world.maxx) ex=world.maxx
		else ex = T.x
		if(T.y > world.maxy) ey=world.maxy
		else ey = T.y
		if(T.density)
			return
	if(M.dir==WEST)
		var/turf/T = locate(M.x-2,M.y,M.z)
		if(!T) return
		if(T.x > world.maxx) ex=world.maxx
		else ex = T.x
		if(T.y > world.maxy) ey=world.maxy
		else ey = T.y
		if(T.density)
			return
	if(M.dir==NORTHEAST)
		return
	if(M.dir==NORTHWEST)
		return
	if(M.dir==SOUTHEAST)
		return
	if(M.dir==SOUTHWEST)
		return
	src.loc=locate(ex,ey,M.z)
obj/proc/Quick(Speed=1)
	var/atom/M=src
	var/ex;var/ey
	while(Speed>0)
		if(M.dir==NORTH)
			for(var/turf/T in range(2,M))
				if(T.x==M.x&&T.y>M.y)
					if(T.density) return
			for(var/obj/O in range(2,M))
				if(O.x==M.x&&O.y>M.y)
					if(O.density) return
			for(var/mob/P in range(2,M))
				if(P.x==M.x&&P.y>M.y)
					if(P.density) return
		if(M.dir==SOUTH)
			for(var/turf/T in range(12,M))
				if(T.x==M.x&&T.y<M.y)
					if(T.density) return
			for(var/obj/O in range(2,M))
				if(O.x==M.x&&O.y<M.y)
					if(O.density) return
			for(var/mob/P in range(2,M))
				if(P.x==M.x&&P.y<M.y)
					if(P.density) return
		if(M.dir==EAST)
			for(var/turf/T in range(2,M))
				if(T.y==M.y&&T.x>M.x)
					if(T.density) return
			for(var/obj/O in range(2,M))
				if(O.y==M.y&&O.x>M.x)
					if(O.density) return
			for(var/mob/P in range(2,M))
				if(P.y==M.y&&P.x>M.x)
					if(P.density) return
		if(M.dir==WEST)
			for(var/turf/T in range(2,M))
				if(T.y==M.y&&T.x<M.x)
					if(T.density) return
			for(var/obj/O in range(2,M))
				if(O.y==M.y&&O.x<M.x)
					if(O.density) return
			for(var/mob/P in range(2,M))
				if(P.y==M.y&&P.x<M.x)
					if(P.density) return
		if(M.dir==NORTH)
			var/turf/T = locate(M.x,M.y+2,M.z)
			if(!T) return
			if(T.x > world.maxx) ex=world.maxx
			else ex = T.x
			if(T.y > world.maxy) ey=world.maxy
			else ey = T.y
			if(T.density)
				return
		if(M.dir==EAST)
			var/turf/T = locate(M.x+2,M.y,M.z)
			if(!T) return
			if(T.x > world.maxx) ex=world.maxx
			else ex = T.x
			if(T.y > world.maxy) ey=world.maxy
			else ey = T.y
			if(T.density)
				return
		if(M.dir==SOUTH)
			var/turf/T = locate(M.x,M.y-2,M.z)
			if(!T) return
			if(T.x > world.maxx) ex=world.maxx
			else ex = T.x
			if(T.y > world.maxy) ey=world.maxy
			else ey = T.y
			if(T.density)
				return
		if(M.dir==WEST)
			var/turf/T = locate(M.x-2,M.y,M.z)
			if(!T) return
			if(T.x > world.maxx) ex=world.maxx
			else ex = T.x
			if(T.y > world.maxy) ey=world.maxy
			else ey = T.y
			if(T.density)
				return
		if(M.dir==NORTHEAST)
			return
		if(M.dir==NORTHWEST)
			return
		if(M.dir==SOUTHEAST)
			return
		if(M.dir==SOUTHWEST)
			return
		src.loc=locate(ex,ey,M.z)
		Speed--