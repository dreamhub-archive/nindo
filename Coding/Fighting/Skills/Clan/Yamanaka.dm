mob/Yamanaka
	Mind_Transfer
		name=""
		icon=null
		density=1
		Sprinting=0
		New()
			spawn(100)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.knockedout||M.Dead)
					O<<"You can't control an unconscious body.";del(src)
				M.bcontrolled="[O]"
				if(!O.Mind_Ninja)
					M.icon_state="hit"
					spawn(10)
						M.icon_state=""
					if(M.client&&M.Voice)
						spawn() M.Voice("Hurt")
				if(O.Rough_Entry)
					M.Stamina-=100
				M.Struggle=0;M.InYamanaka=1;M.StruggleAgainstYamanaka=rand(25,50)+O.Mind_Controlling
				M<<"Your mind has been taken over! Whoever did this has taken over your ability to speak and all functions. Whoever it is you can probably still talk to them."
				spawn()
					M.YamanakaAttack(O)

				O<<"You've taken control over [M]'s mind. Press Z to release them.";O.icon_state="dead"

				O.TakenOverBody="[M]";O.controlled="[M]";O.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE;O.client.eye=M

				del(src)
			if(istype(A,/turf/))
				del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
			var/mob/O=src.Owner
			if(O.TakenOverBody=="")
				O<<"You return to your body."
				O.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;O.client.eye=O;O.controlled=null;O.firing=0
				O.icon_state=""
			..()
mob/proc/YamanakaAttack(mob/attacker)
	if(src.InYamanaka)
		src<<output("Press space rapidly to break out!","Attack")
		while(src&&src.InYamanaka&&src.Struggle<src.StruggleAgainstYamanaka&&attacker&&attacker.TakenOverBody=="[src]")
			sleep(rand(50,100))
		viewers(src)<<"You broke free of the control over your mind!"


		src.InYamanaka=0
		src.bcontrolled=null;src.StruggleAgainstYamanaka=0
		attacker.TakenOverBody="";attacker.firing=0;attacker.icon_state="";attacker.controlled=null
		attacker.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;attacker.client.eye=attacker
mob/var/tmp
	InYamanaka=0
	StruggleAgainstYamanaka=0


	TakenOverBody=""
	bcontrolled=0


mob/proc
	Mind_Transfer()
		src.ChakraDrain(10000)
		src.Handseals(5)
		if(src.HandsSlipped) return
		src<<"You shoot forward a piece of your soul!"
		src.icon_state="Controlling";src.firing=1;src.Sprinting=src.Faster_Transfer
		var/mob/Yamanaka/Mind_Transfer/A=new();A.Owner=src;src.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE
		src.client.eye=A;A.loc=src.loc;walk(A,src.dir)
	Mind_Disturbance()
		src.ChakraDrain(10000)
		src.Handseals(5)
		if(src.HandsSlipped) return
//	Subtle_Mind_Change()
