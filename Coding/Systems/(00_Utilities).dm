obj/var/tmp
	speeding
	Move_Delay = 0

obj/Move()
	if(src.speeding)
		return
	else
		src.speeding = 1
		sleep(src.Move_Delay)
		src.speeding = 0
		..()

mob/proc
	DeleteMultipleCopySkillCards()
		for(var/obj/Slots/Skillcards/S in src.Techniques)
			for(var/obj/Slots/Skillcards/SS in src.Techniques)
				if(S.name==SS.name&&S!=SS)
					del(SS)


//Ignore bottom
//This little formula was far more difficult to crack than I had anticipated.
//I had to go back to the basics in my old Algebra Notes.
proc/FindDirectionalIconState(obj/M,turf/T,Blah)
	//var/T is the CenterLocation
	//Number System Assuming 1=NorthWest iconstate, 2=North, 4=West, SouthWest=7, 8=South and so forth
	if(get_dist(T,M)==Blah)
		if(M.y!=T.y&&M.x!=T.x) //Assume the slope is not 0 or undefined.
			if((M.y-T.y)/(M.x-T.x)==1||(M.y-T.y)/(M.x-T.x)==(-1)) //if the slope is perfectly diagonal. m=(y2-y1)/(x2-x1) is the formula for slope. If m=1 or -1 then its a corner.
				if(get_dir(T,M)==SOUTHEAST)  //or ((M.y-T.y)/(M.x-T.x)==(-1)&&M.y<T.y&&M.x>T.x) //With this method the above line would not be necessary.
					M.icon_state="9"
				if(get_dir(T,M)==SOUTHWEST)
					M.icon_state="7"
				if(get_dir(T,M)==NORTHEAST)
					M.icon_state="3"
				if(get_dir(T,M)==NORTHWEST)
					M.icon_state="1"
			else if(((M.y-T.y)/(M.x-T.x))>1||((M.y-T.y)/(M.x-T.x))<(-1)) //if the slope is greater than 1, or less than -1, then the obj is on a slope that is more vertical than horizantal.
				if(M.y>T.y)
					M.icon_state="2"
				if(M.y<T.y)
					M.icon_state="8"
			else  //if the slope is less than 1 and greater than -1, then the obj's slope to the center is more horizantal than vertical.
				if(M.x>T.x)
					M.icon_state="6"
				if(M.x<T.x)
					M.icon_state="4"
		else  //The slope is either 0 or undefined.
			if(M.y>T.y)  //or (get_dir(T,M)==NORTH)
				M.icon_state="2"
			if(M.y<T.y)
				M.icon_state="8"
			if(M.x>T.x)
				M.icon_state="6"
			if(M.x<T.x)
				M.icon_state="4"