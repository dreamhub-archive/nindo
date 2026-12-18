mob/var/tmp/SageMode=""
mob/proc/SageMode(TimeLimit,Length,WhichAnimal)
	if(src.knockedout)
		return
	src.icon_state="rest"
	if(WhichAnimal=="Monkey")
		src<<"You begin to concentrate for Sage Mode, utilizing Sun Wukong as a medium. His Heavenly Chakra begins to envelop you."
	else
		src<<"You begin to concentrate for Sage Mode! Don't move at all!"
	if(TimeLimit>0)
		src<<"You have [TimeLimit] seconds to remain meditating."
	var/A=TimeLimit
	while(A>1)
		if(WhichAnimal=="Monkey")
			if(src.Chakra<src.Max_Chakra)
				src.Chakra+=rand(20,50)

		if(src.icon_state!="rest")
			src<<"You stop concentrating!";A=0;src.Frozen=0;src.firing=0;return
		if(src.icon_state=="rest")
			src.Frozen=1;src.firing=1
		A--
		sleep(11)
	src.icon_state=""
	src.Frozen=0;src.firing=0
	src<<"You reach your Sage Mode!"
	src.SageMode=WhichAnimal
	if(src.SageMode=="Monkey")
		src.icon='SageMonkey.dmi'
		src.overlays+='SageMonkeyTail.dmi'
	src.icon_state="power"
	spawn(10)
		src.icon_state=""
	src<<"It'll last for [Length] seconds!"
	var/SageModeTime=Length
	src.Chakra=src.MaxChakraResevoir
	while(SageModeTime)
		if(src.SageMode=="Monkey")
			src.Capacity=src.Max_Capacity*2.3
			src.Control=src.Max_Control*2.1
			src.Physique=src.Max_Physique*2.3
		if(src.ChakraResevoir<src.MaxChakraResevoir)
			src.ChakraResevoir+=src.Max_Chakra/2
		if(src.Chakra<src.Max_Chakra)
			src.Chakra+=src.Max_Chakra*0.1

		SageModeTime--
		sleep(11)
	if(src.SageMode!="")
		src<<"You disactivate Sage Mode."
		src.deathcount++
		src.Stamina=src.Stamina*0.25
		src<<"You feel exhausted..."
		if(src.SageMode=="Monkey")
			src.overlays-='SageMonkey.dmi'
			src.overlays-='SageMonkeyTail.dmi'
			var/icon/X='Base2.dmi'
			X+=rgb(usr.BaseR,usr.BaseG,usr.BaseB)
			src.icon=null
			src.icon=X
		src.Capacity=src.Max_Capacity
		src.Control=src.Max_Control
		src.Physique=src.Max_Physique
		if(src.Chakra>src.Max_Chakra)
			src.Chakra=src.Max_Chakra
	//	src.Swift=6
	//	src.SpeedDice=6
		src.SageMode=""