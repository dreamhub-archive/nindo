mob/var/tmp
	ChakraAbsorbing=0
mob/proc/Chakra_Absorbing_Hand()
	if(src.firing||src.knockedout)
		return
	if(src.target)
		src.dir=get_dir(src,src.target)
	src<<"You place your hands out and begin to absorb the chakra of whomever is infront of you. Press the Skillcard again to end it."
	src.firing=1;src.Frozen=1;src.ChakraAbsorbing=1
	while(src.ChakraAbsorbing)
		src.icon_state="Controlling"
		spawn()
			for(var/mob/M in get_step(src,src.dir))
				if(M.knockedout)
					src.ChakraAbsorbing=0
				src.Chakra+=100
				M.Chakra-=100
				M.Stun+=5
		sleep(rand(50,100))
	src.firing=0;src.ChakraAbsorbing=0;src.Frozen=0;src.icon_state=""