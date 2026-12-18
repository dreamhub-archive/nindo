

mob/proc
	Striking_Stun()
		if(src.Frozen|src.Stun>=1|src.DoingHandseals|src.doingG|src.inso|src.Kaiten|src.resting|src.sphere|src.ingat|src.firing|src.FrozenBind!="")
			return
		else
			src.StaminaDrain(10)
			if(prob(50))
				flick("Attack1",src)
			else
				flick("Attack2",src)

			for(var/mob/M in get_step(src,src.dir))
				if(M.RaiArmor||M.InfernoBody)
					src.DamageProc(100,"Health",M);src.HitBack(1,(src.dir-4))
					return
				if(M.layer!=src.layer)
					return
				src.DodgeCalculation(M)
				if(M.Dodging)
					M.Dodge()
				else
					if(M.Guarding)
						M.Guarding=0
					if(src.client)
						var/TheName=M.name
						if(M.name in src.namesknown)
							TheName=M.name
						else
							TheName="The [M.Village] Ninja"
						src<<"You striked [TheName] in their pressure point!"
					if(M.client)
						M<<"Your pressure point was striked!"

					if(M.Stronghold_Level_Two||M.Stronghold_Level_Three||M.Stronghold_Level_Four||M.Stronghold_Level_Five)
						M<<"You feel a sharp pain but it barely effects you."
					else
						M<<"You feel a sharp pain throughout your body!"
						M.icon_state="hit";M.Stun+=rand(10,20)