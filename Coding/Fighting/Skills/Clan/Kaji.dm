mob/var/tmp
	Fire_Bending_Stance=0
mob/proc
	Dance_Of_The_Fire_Dragon()
		if(src.Frozen|src.Stun>=1|src.DoingHandseals|src.doingG|src.inso|src.Kaiten|src.resting|src.sphere|src.ingat|src.firing|src.FrozenBind!="")
			return
		else
			sleep(1);var/A=4;src.StaminaDrain(100)
			var/DirectionToGo=src.dir
			src.overlays-='Icons/Jutsu/KatonTechniques.dmi';src.overlays+='Icons/Jutsu/KatonTechniques.dmi'
			while(A)
				step(src,DirectionToGo)
				flick("roundhouse-kick",src)
				var/damage=round(rand(src.Physique*10,src.Physique*15))
				for(var/mob/M in oview(1,src))
					spawn()
						if(M.Kaiten|M.ingat|M.intank)
							spawn() src.HitBack(4,(src.dir-4))
							A=0
						if(M.sphere)
							viewers()<<sound('SFX/Guard.wav',0)
						else
							src.DodgeCalculation(M)
							if(M.Dodging)
								M.Dodge()
							else
								if(M.Guarding)
									viewers()<<sound('SFX/Guard.wav',0)
								else
									viewers()<<sound('SFX/HitMedium.wav',0)
									spawn() M.HitBack(1,src.dir)
								spawn()AttackEfx(M.x,M.y,M.z)
								M<<"You're burned by the effects of the fire!";M.Burning+=rand(10,35)
								flick("rasenganhit",M);damage=(damage/(M.Endurance))/(M.BaikaCharged+1);M.DamageProc(damage,"Stamina",src)
								if(M.RaiArmor)
									src.DamageProc(100,"Health",M);src.HitBack(1,(src.dir-4));A=0
				A--
				sleep(1)
			src.overlays-='Icons/Jutsu/KatonTechniques.dmi'