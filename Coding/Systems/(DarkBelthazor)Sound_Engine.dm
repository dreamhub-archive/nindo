mob/proc/SoundEngine(Sound,Range,Channel)//BaseRange=10
	if(Channel==null)
		Channel=3
	var/counta=Range*10;var/countb=1;var/list/L = list()
	while(countb<10)
		var/list/S = range(countb)
		for(var/mob/X in L)
			S-=X
		var/A=Sound
		S<<sound(A,0,0,Channel,counta)
		for(var/mob/X in S)
			L+=X
		countb++;counta-=10
turf/proc/SoundEngine(Sound,Range,Channel)//BaseRange=10
	if(Channel==null)
		Channel=3
	var/counta=Range*10;var/countb=1;var/list/L = list()
	while(countb<10)
		var/list/S = range(countb)
		for(var/mob/X in L)
			S-=X
		var/A=Sound
		S<<sound(A,0,0,Channel,counta)
		for(var/mob/X in S)
			L+=X
		countb++;counta-=10
obj/proc/SoundEngine(Sound,Range,Channel)//BaseRange=10
	if(Channel==null)
		Channel=3
	var/counta=Range*10;var/countb=1;var/list/L = list()
	while(countb<10)
		var/list/S = range(countb)
		for(var/mob/X in L)
			S-=X
		var/A=Sound
		S<<sound(A,0,0,Channel,counta)
		for(var/mob/X in S)
			L+=X
		countb++;counta-=10