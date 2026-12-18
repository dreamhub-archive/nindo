mob/var/tmp
	SoundSpinningKick=0


mob/proc
	Mach_Punch()
		src.Target()
		if(src.ntarget)
			return

		if(src.Stun>=1|src.DoingHandseals|src.doingG|src.inso|src.Kaiten|src.resting|src.sphere|src.ingat|src.firing|src.FrozenBind!=""|src.doingG)
			return
		var/Attacking=3
		src.icon_state="zan"
		while(Attacking>0)
			step(src,src.dir)
			for(var/mob/M in get_step(src,src.dir))
				if(M.sphere)
					viewers()<<sound('SFX/Guard.wav',0)
					Attacking=0
					src.HitBack(4,turn(src.dir,180))
				if(M.Kaiten)
					M.Kaiten=0
				spawn() src.Voice("Attack")
				spawn() src.SoundEngine('SFX/AttackSwish3.wav',10,2)
				if(prob(50))
					flick("Attack2",src)
				else
					flick("Attack",src)
				spawn(2)
					var/damage=src.Physique*rand(2000,8000)
					damage=damage/M.Endurance
					spawn() M.HitBack(4,src.dir)
					spawn() M.DamageProc(damage/100,"Stamina",src)
					Attacking=0
				for(var/mob/X in oview(3))
					if(M!=X&&X!=src)
						spawn()
							X.HitBack(4,turn(X.dir,180))
			Attacking--
		src.icon_state=""