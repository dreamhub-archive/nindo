mob/proc
	SwiftSlashTechnique(Hand)
		if(src.firing)
			return
		if(Hand=="Left")
			if(src.WeaponInLeftHand=="")
				src<<"You have no Weapon in your Left Hand!";return
			else
				var/obj/Inventory/Weapons/A=usr.WeaponInLeftHand

				if(findtext("Slash",A.HowItAttacks))
					if(A.SizeRating>2)
						usr<<"This weapon is too big to do a swift slash with!";return
					if(!src.LeftHandSheathe)
						src<<"You'll have to Unsheathe your weapon first!";return
					if(!src.Never_Noticed)
						flick("One-HandedSlash2",src)
						src.firing=1;spawn(15);src.firing=0
					if(src.Quick_Edge)
						for(var/mob/M in oview(1,src))
							spawn()
								if(M.layer!=src.layer||M.Mogu)
									return
								src.DodgeCalculation(M)
								if(M.Dodging)
									M.Dodge()
									return
								if(!src.Never_Noticed_That_Cut)
									M<<"You were slashed by the swift swords!"
								var/Time=1
								if(src.Never_Noticed_That_Cut)
									Time=50
								spawn(Time)
									spawn()
										M.Bloody();M.Bloody()
									if(src.Bloody_Mess)
										M.Bloody();M.Bloody()
									var/damage=rand(5,10)
									damage=damage*0.02
									damage=M.Max_Vitality*damage
									if(src.Never_Noticed_That_Cut)
										damage=damage*2
										if(prob(50))
											damage=damage*2
										spawn()
											M.Bloody();M.Bloody()
									M.DamageProc(damage,"Health",src)
									viewers()<<sound('SFX/Slice.wav',0)
					else
						for(var/mob/M in get_step(src,src.dir))
							if(M.layer!=src.layer||M.Mogu)
								return
							src.DodgeCalculation(M)
							if(M.Dodging)
								M.Dodge()
								return
							if(!src.Never_Noticed_That_Cut)
								M<<"You were slashed by the swift swords!"
							var/Time=1
							if(src.Never_Noticed_That_Cut)
								Time=50
							spawn(Time)
								spawn()
									M.Bloody();M.Bloody()
									if(src.Bloody_Mess)
										M.Bloody();M.Bloody()
								var/damage=rand(5,10)
								damage=damage*0.02
								damage=M.Max_Vitality*damage
								if(src.Never_Noticed_That_Cut)
									damage=damage*2
									if(prob(50))
										damage=damage*2
									spawn()
										M.Bloody();M.Bloody()
								M.DamageProc(damage,"Health",src)
				else
					usr<<"You can't do a Swift Slash with this Weapon!";return
		if(Hand=="Right")
			if(src.WeaponInRightHand!="")
				src<<"You have no Weapon in your Right Hand!";return
			else
				var/obj/Inventory/Weapons/A=usr.WeaponInRightHand

				if(findtext("Slash",A.HowItAttacks))
					if(A.SizeRating>2)
						usr<<"This weapon is too big to do a swift slash with!";return
					if(!src.RightHandSheathe)
						src<<"You'll have to Unsheathe your weapon first!";return
					if(!src.Never_Noticed)
						flick("One-HandedSlash1",src)
						src.firing=1;spawn(15);src.firing=0
					if(src.Quick_Edge)
						for(var/mob/M in oview(1,src))
							spawn()
								if(M.layer!=src.layer||M.Mogu)
									return
								src.DodgeCalculation(M)
								if(M.Dodging)
									M.Dodge()
									return
								if(!src.Never_Noticed_That_Cut)
									M<<"You were slashed by the swift swords!"
								var/Time=1
								if(src.Never_Noticed_That_Cut)
									Time=50
								spawn(Time)
									spawn()
										M.Bloody();M.Bloody()
										if(src.Bloody_Mess)
											M.Bloody();M.Bloody()
									var/damage=rand(5,10)
									damage=damage*0.02
									damage=M.Max_Vitality*damage
									if(src.Never_Noticed_That_Cut)
										damage=damage*2
										if(prob(50))
											damage=damage*2
										spawn()
											M.Bloody();M.Bloody()
									M.DamageProc(damage,"Health",src)
									viewers()<<sound('SFX/Slice.wav',0)
					else
						for(var/mob/M in get_step(src,src.dir))
							if(M.layer!=src.layer||M.Mogu)
								return
							src.DodgeCalculation(M,"Kenjutsu")
							if(M.Dodging)
								M.Dodge()
								return
							if(!src.Never_Noticed_That_Cut)
								M<<"You were slashed by the swift swords!"
							var/Time=1
							if(src.Never_Noticed_That_Cut)
								Time=50
							spawn(Time)
								spawn()
									M.Bloody();M.Bloody()
									if(src.Bloody_Mess)
										M.Bloody();M.Bloody()
								var/damage=rand(5,10)
								damage=damage*0.02
								damage=M.Max_Vitality*damage
								if(src.Never_Noticed_That_Cut)
									damage=damage*2
									if(prob(50))
										damage=damage*2
									spawn()
										M.Bloody();M.Bloody()
								M.DamageProc(damage,"Health",src)


	ImpaleTechnique(Hand)
		if(src.firing)
			return
		if(Hand=="Left")
			if(src.WeaponInLeftHand=="")
				src<<"You have no Weapon in your Left Hand!";return
			else
				var/obj/Inventory/Weapons/A=usr.WeaponInLeftHand

				if(findtext("Slash",A.HowItAttacks))
					if(A.SizeRating>2)
						usr<<"This weapon is too big to do a swift slash with!";return
					if(!src.LeftHandSheathe)
						src<<"You'll have to Unsheathe your weapon first!";return
					flick("Attack2",src)
					for(var/mob/M in get_step(src,src.dir))
						if(M.layer!=src.layer||M.Mogu)
							return
						src.DodgeCalculation(M,"Kenjutsu")
						if(M.Dodging)
							M.Dodge()
							return
						src.firing=1;spawn(15);src.firing=0
						M<<"You were impaled!"
						M.Stun+=rand(3,5)
						spawn() M.Bloody();M.Bloody();M.Bloody();M.Bloody()
						M.Hit_Vitals("Organs",rand(2,4))
						if(prob(25))
							M.Hit_Vitals("Bones",rand(2,4))
							spawn() M.Bloody();M.Bloody();M.Bloody();M.Bloody()
						var/damage=((src.Focus/10)-(src.Buff/10))+rand(1,5)
						if(damage<1) damage=1
						damage=damage*0.01
						damage=M.Max_Vitality*damage
						M.DamageProc(damage,"Health",src)
						//if(prob(1))
						//	spawn(rand(100,200)) M.CBleeding=0
						//	M.CBleeding=1
						M.Stun+=10;viewers()<<sound('SFX/Slice.wav',0)
		else
			if(src.WeaponInRightHand!="")
				src<<"You have no Weapon in your Right Hand!";return
			else
				var/obj/Inventory/Weapons/A=usr.WeaponInRightHand

				if(findtext("Slash",A.HowItAttacks))
					if(A.SizeRating>2)
						usr<<"This weapon is too big to do a swift slash with!";return
					if(!src.RightHandSheathe)
						src<<"You'll have to Unsheathe your weapon first!";return
					flick("Attack1",src)
					for(var/mob/M in get_step(src,src.dir))
						if(M.layer!=src.layer||M.Mogu)
							return
						src.DodgeCalculation(M,"Kenjutsu")
						if(M.Dodging)
							M.Dodge()
							return
						src.firing=1;spawn(15);src.firing=0
						M<<"You were impaled!"
						M.Stun+=rand(3,5)
						spawn() M.Bloody();M.Bloody();M.Bloody();M.Bloody()
						M.Hit_Vitals("Organs",rand(2,4))
						if(prob(25))
							M.Hit_Vitals("Bones",rand(2,4))
							spawn() M.Bloody();M.Bloody();M.Bloody();M.Bloody()
						var/damage=((src.Focus/10)-(src.Buff/10))+rand(1,5)
						if(damage<1) damage=1
						damage=damage*0.01
						damage=M.Max_Vitality*damage
						M.DamageProc(damage,"Health",src)
						//if(prob(1))
						//	spawn(rand(100,200)) M.CBleeding=0
						//	M.CBleeding=1
						M.Stun+=10;viewers()<<sound('SFX/Slice.wav',0)