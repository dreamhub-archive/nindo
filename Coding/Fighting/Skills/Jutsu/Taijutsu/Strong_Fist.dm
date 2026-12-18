mob/var/tmp
	buyou=0



mob/proc
	Shadow_of_the_Dancing_Leaf()
		src.Target()
		if(src.ntarget)
			return
		var/mob/m=src.target
		if(src.Stun>=1|src.DoingHandseals|src.doingG|src.inso|src.Kaiten|src.resting|src.sphere|src.ingat|src.firing|src.FrozenBind!=""|src.doingG)
			return
		if(m.hyoushou)
			return
		else
			src.StaminaDrain(300)//the principle behind this is that with "Control" as represented by GenSkill, you should hurt your body less.
	//		if(prob(30))
	//			view(6) << "<b>[src] says: <font color = blue>Kage Buyou!</font></b>"
			if(m.z!=src.z)
				return
			var/BehindLoc
			if(m.dir==NORTH) BehindLoc=locate(m.x,m.y-1,m.z)
			if(m.dir==SOUTH) BehindLoc=locate(m.x,m.y+1,m.z)
			if(m.dir==EAST) BehindLoc=locate(m.x-1,m.y,m.z)
			if(m.dir==WEST) BehindLoc=locate(m.x+1,m.y,m.z)
			if(m.dir==NORTHEAST) BehindLoc=locate(m.x-1,m.y-1,m.z)
			if(m.dir==SOUTHEAST) BehindLoc=locate(m.x-1,m.y+1,m.z)
			if(m.dir==NORTHWEST) BehindLoc=locate(m.x+1,m.y-1,m.z)
			if(m.dir==SOUTHWEST) BehindLoc=locate(m.x+1,m.y+1,m.z)
			var/turf/T = BehindLoc
			src.buyou=1
			spawn(20)
				src.buyou=0
			if(!T.density)
				src.loc=BehindLoc
			flick("zan",src)
			src.dir=get_dir(src,m)
			if(src.Leaf_Combo_Advancement)
				var/Amount=rand(30,75)
				src.Physique+=Amount
				spawn(50)
					src.Physique-=Amount
	Leaf_Gale()
		if(src.Frozen|src.Stun>=1|src.DoingHandseals|src.doingG|src.inso|src.Kaiten|src.resting|src.sphere|src.ingat|src.firing|src.FrozenBind!="")
			return
		else
			var/damage=round(rand(src.Physique*200,src.Physique*550))
			var/A=4+src.Leaf_Pushing_Gale
			src.StaminaDrain(10)
			while(A)
				src.dir++;src.dir++
				flick("Attack",src)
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
								M.Stun++
								spawn()AttackEfx(M.x,M.y,M.z)
								flick("rasenganhit",M);damage=(damage/(M.Endurance))/(M.BaikaCharged+1);M.DamageProc(damage,"Stamina",src)
								if(M.icon_state=="knockedout")
									spawn() M.HitBack(2,src.dir)
								if(M.icon_state!="knockedout")
									M.icon_state="knockedout";spawn(3)
										M.icon_state=""
								if(M.RaiArmor||M.InfernoBody)
									src.DamageProc(100,"Health",M);src.HitBack(1,(src.dir-4));A=0

								if(src.Bone_Breaking_Attacks)
									var/UltimateProb=5+(src.Bone_Breaking_Attack_Level_Two)+(src.Bone_Breaking_Attack_Level_Three)+(src.Bone_Breaking_Attack_Level_Four)+(src.Bone_Breaking_Attack_Level_Five+2)
									if(prob(UltimateProb))
										var/Damaffge=1+(src.Bone_Crushing_Attacks)+(src.Bone_Crushing_Attack_Level_Two)+(src.Bone_Crushing_Attack_Level_Three)+(src.Bone_Crushing_Attack_Level_Four)+(src.Bone_Crushing_Attack_Level_Five)
										M.Hit_Vitals("Bones",Damaffge)
				A--
				sleep(1)
	Leaf_Whirlwind(Great=0)
		if(src.Frozen|src.Stun>=1|src.DoingHandseals|src.doingG|src.inso|src.Kaiten|src.resting|src.sphere|src.ingat|src.firing|src.FrozenBind!="")
			return
		else
			if(src.target)
				src.dir=get_dir(src,src.target)
				var/mob/Msgg=src.target
				if(src.Sprinting&&Msgg.z==src.z&&src.Shadow_Of_The_Dancing_Whirlwind)
					var/Zr=rand(1,4)
					if(Zr==1) src.loc=locate(Msgg.x,Msgg.y-1,Msgg.z)
					if(Zr==2) src.loc=locate(Msgg.x,Msgg.y+1,Msgg.z)
					if(Zr==3) src.loc=locate(Msgg.x-1,Msgg.y,Msgg.z)
					if(Zr==4) src.loc=locate(Msgg.x+1,Msgg.y,Msgg.z)
			sleep(1);var/A=4;src.StaminaDrain(100)
			if(Great)
				A=8
			while(A)
				src.dir++;src.dir++;src.icon_state="roundhouse-kick"
				var/damage=round(rand(src.Physique*350,src.Physique*950))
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
									spawn() M.HitBack(5,src.dir)
								spawn()BangAttackEfx(M.x,M.y,M.z)
								flick("rasenganhit",M);damage=(damage/(M.Endurance))/(M.BaikaCharged+1);M.DamageProc(damage,"Stamina",src)
								if(M.RaiArmor||M.InfernoBody)
									src.DamageProc(100,"Health",M);src.HitBack(1,(src.dir-4));A=0
				A--
				sleep(1)
			src.icon_state=""
	Leaf_Rising_Wind()
		if(src.Frozen|src.Stun>=1|src.DoingHandseals|src.doingG|src.inso|src.Kaiten|src.resting|src.sphere|src.ingat|src.firing|src.FrozenBind!="")
			return
		else
			if(src.target)
				var/mob/M=src.target;src.dir=get_dir(src,M)
			sleep(1);flick("crashingleg",src);src.StaminaDrain(150);var/damage=round(rand(src.Physique*350,src.Physique*650))
			for(var/mob/M in get_step(src,src.dir))
				if(!M.Mogu)
					if(M.Kaiten|M.ingat|M.intank)
						spawn() src.HitBack(4,(src.dir-4))
						return
					if(M.sphere)
						viewers()<<sound('SFX/Guard.wav',0);return
					src.DodgeCalculation(M)
					if(M.Dodging)
						M.Dodge()
					else
						if(M.Guarding)
							viewers()<<sound('SFX/Guard.wav',0)
						else
							viewers()<<sound('SFX/HitMedium.wav',0)
						spawn()BangAttackEfx(M.x,M.y,M.z)
						damage=(damage/(M.Endurance))/(M.BaikaCharged+1);M.DamageProc(damage,"Stamina",src);M.HitBack(5,src.dir)
						if(src.Rising_Disarm)
							var/HaveWeapon=0
							if(prob(50))
								if(M.WeaponInLeftHand&&M.LeftHandSheathe)
									var/obj/Inventory/Weapons/A=M.WeaponInLeftHand
									HaveWeapon=A.Handed
									if(HaveWeapon==1)
										M<<"Your [A.name] was knocked out of your hand!";M.LeftHandSheathe=0;M.overlays-=A.LeftHandOverlay
									if(HaveWeapon==2)
										M<<"Your [A.name] was knocked out of your hand!";M.RightHandSheathe=0;M.LeftHandSheathe=0;M.overlays-=A.LeftHandOverlay
									M.CantUnsheatheLeft=1;spawn(300)
										M.CantUnsheatheLeft=0
							else
								if(M.WeaponInRightHand&&M.RightHandSheathe)
									var/obj/Inventory/Weapons/A=M.WeaponInRightHand
									HaveWeapon=A.Handed
									if(HaveWeapon==1)
										M<<"Your [A.name] was knocked out of your hand!";M.LeftHandSheathe=0;M.overlays-=A.LeftHandOverlay
									if(HaveWeapon==2)
										M<<"Your [A.name] was knocked out of your hand!";M.RightHandSheathe=0;M.LeftHandSheathe=0;M.overlays-=A.RightHandOverlay
									M.CantUnsheatheRight=1;spawn(300)
										M.CantUnsheatheRight=0

						if(M.RaiArmor||M.InfernoBody)
							src.DamageProc(100,"Health",M);src.HitBack(1,(src.dir-4))