mob
	NPC
		proc
			GiveFightingSpecs(FightingStyle="")
				src.Max_Physique=20;src.Physique=20
				src.Max_Capacity=20;src.Capacity=20
				src.Max_Control=20;src.Control=20
				if(FightingStyle!="")

					if(FightingStyle=="Kaji")
						src.Fire_Bending_Stance=1
					if(FightingStyle=="Fuzei")
						src.Wind_Bending_Stance=1
					if(FightingStyle=="Gogyou")
						src.Water_Bending_Stance=1
					if(FightingStyle=="Yochi")
						src.Earth_Bending_Stance=1

					if(FightingStyle=="Hyuuga")
						src.Max_Physique=src.Physique*2
						src.Physique=src.Max_Physique
						src.bya=1
						src.Jyuuken=1;src.Spinstill=1
						src.Tenketsu_Accuracy=10
						src.Chakra_Percision=rand(5,20);src.Gentle_Fist_Retalliate=1
						src.Organ_Strike=1;src.Chakra_Point_Kick=1
					//	src.Give_Skillcard("Rotation")
						if(src.rank=="Jounin"||src.rank=="ANBU")
							src.Tenketsu_Memory=1
							src.Give_Skillcard("Rokujuu")
					if(FightingStyle=="Kusakin")
						src.Solid_Wood=rand(5,100)
						src.Razor_Leaf_Supply=5
						src.Give_Skillcard("Razor_Leaves")
						src.Give_Skillcard("Seasonal_Edged_Leaf")
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Grass_Knot")
						if(src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Wood_Barrier")
							src.Give_Skillcard("Wood_Spikes")
						if(src.rank=="ANBU")
							src.Give_Skillcard("Birth_Of_A_Dense_Woodland")
					if(FightingStyle=="Shiroi")
						src.Max_Capacity=src.Capacity*1.5
						src.Capacity=src.Max_Capacity
						src.Max_Physique=src.Physique/1.5
						src.Physique=src.Max_Physique
						src.Long_Lasting_Snowball=1;src.Hard_Snow=1;src.Thick_Ice=1;src.Ice_Field_Range=4;src.Crystal_Ice_Mirrors_Range=3
						src.Give_Skillcard("Ice_Shard")
						if(src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Crystal_Ice_Mirrors")


					if(FightingStyle=="Kumojin")
						src.Max_Capacity=src.Capacity*1.5
						src.Capacity=src.Max_Capacity
						src.Max_Physique=src.Physique/1.5
						src.Physique=src.Max_Physique
						src.Salivia_Lasting=1;src.Chakra_Filled_Web=1
						src.Reloading_Web=1;src.Sticky_Armor=1;src.Spit_Speed=2

						src.Give_Skillcard("Spider_Bind")
						src.Give_Skillcard("Spider_Cobweb_Flower")
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Armor_Of_Sticky_Gold")
							src.Give_Skillcard("Sticky_Wall")
							src.Give_Skillcard("Spider_Cacoon")
						if(src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Golden_Dagger")
							src.Give_Skillcard("Spider_Web_Unrolling")
							src.Give_Skillcard("Golden_Spit")



					if(FightingStyle=="Taijutsu")
						src.Max_Physique=src.Physique*3
						src.Physique=src.Max_Physique
						src.Max_Capacity=src.Capacity/3
						src.Capacity=src.Max_Capacity
						if(src.Village=="Leaf"&&src.Clan!="Hyuuga")
							src.Give_Skillcard("Leaf_Whirlwind")

							src.Bone_Strike=1;src.Bone_Deal=1
							src.Bone_Breaking_Attacks=1;src.Bone_Breaking_Attack_Level_Two=1
							src.Bone_Crushing_Attacks=1;src.Bone_Crushing_Attack_Level_Two=1
							src.Leaf_Pushing_Gale=1;src.Rising_Disarm=1
							src.Leaf_Combo_Advancement=1;src.Shadow_Of_The_Dancing_Whirlwind=1

							if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
								src.Bone_Breaking_Attack_Level_Three=1;src.Bone_Crushing_Attack_Level_Three=1
								src.Give_Skillcard("Shadow_of_the_Dancing_Leaf")
								src.Give_Skillcard("Leaf_Rising_Wind")
							if(src.rank=="Jounin"||src.rank=="ANBU")
								src.Bone_Breaking_Attack_Level_Four=1;src.Bone_Breaking_Attack_Level_Five=1;src.Bone_Crushing_Attack_Level_Four=1;src.Bone_Crushing_Attack_Level_Five=1

								src.Give_Skillcard("Leaf_Great_Whirlwind")
						if(prob(33)&&src.WeaponInLeftHand==""&&src.WeaponInRightHand==""&&src.Clan!="Hyuuga")
							var/obj/Inventory/Weapons/Staff/Tier_Two/Standard_Bo_Staff/A=new()
							src.WeaponInLeftHand=A;src.WeaponInRightHand=A
							src.overlays+=A.LeftSheathe;src.overlays+=A.LeftStrap
							src.LeftHandSheathe=1;src.RightHandSheathe=1;src.overlays+=A.LeftHandOverlay

					if(FightingStyle=="Sword")
						src.Max_Physique=src.Physique*2
						src.Physique=src.Max_Physique
						if(prob(50))
							if(src.WeaponInLeftHand=="")
								var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/A=new()
								src.WeaponInLeftHand=A
								src.overlays+=A.LeftSheathe;src.overlays+=A.LeftStrap
								src.LeftHandSheathe=1;src.overlays+=A.LeftHandOverlay
								if(prob(50)&&src.WeaponInRightHand=="")
									var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/AB=new()
									src.WeaponInRightHand=AB
									src.overlays+=AB.RightSheathe;src.overlays+=AB.RightStrap
									src.RightHandSheathe=1;src.overlays+=AB.RightHandOverlay
						else
							if(src.WeaponInRightHand=="")
								var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/A=new()
								src.WeaponInRightHand=A
								src.overlays+=A.RightSheathe;src.overlays+=A.RightStrap
								src.RightHandSheathe=1;src.overlays+=A.RightHandOverlay
								if(prob(50)&&src.WeaponInLeftHand=="")
									var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/AB=new()
									src.WeaponInLeftHand=AB
									src.overlays+=AB.LeftSheathe;src.overlays+=AB.LeftStrap
									src.LeftHandSheathe=1;src.overlays+=AB.LeftHandOverlay

					if(FightingStyle=="Fire")
						src.Max_Capacity=src.Capacity*2
						src.Capacity=src.Max_Capacity
						src.Max_Physique=src.Physique/2
						src.Physique=src.Max_Physique
						if(prob(1))
							src.Magma=1
						if(prob(1))
							if(src.rank=="Jounin"||src.rank=="ANBU")
								src.Blue_Fire=1
						if(src.rank=="Jounin"||src.rank=="ANBU")
							Blazing=1

						src.Fire_Resistance=rand(10,50);src.Heated_Soul=rand(10,50)
						Burning_Passion=rand(10,50);src.Flame_Defense=rand(10,50)
						src.Overheat=rand(10,50);src.Burn_Baby=rand(10,50)

						if(prob(50))
							usr.Give_Skillcard("Fire_Trick")
							src.Fire_Trick_Range=rand(1,3)
							if(prob(50))
								usr.Give_Skillcard("Fire_Blast")
						usr.Give_Skillcard("Fireball_Jutsu")
						usr.Give_Skillcard("Phoenix_Fire")
						src.Fireball_Range=rand(1,3)
						src.Fireball_Multi=rand(1,3)
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							usr.Give_Skillcard("Dragon_Fire")
						if(usr.rank=="Jounin"||src.rank=="ANBU")
							usr.Give_Skillcard("Fire_Dragon_Flame_Projectile")
					if(FightingStyle=="Earth")
						src.Max_Capacity=src.Capacity*2
						src.Capacity=src.Max_Capacity
						src.Max_Physique=src.Physique/2
						src.Physique=src.Max_Physique
						src.Mountain=rand(50,100)

						src.Give_Skillcard("Earth_Dumpling")
						src.Easy_Lifting=1
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Mass_Rock_Collision_Gathering")
							src.Give_Skillcard("Double_Suicide_Decapitation")
							src.Underground_Faster=1
						if(src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Mass_Rock_Collision_Gathering")
					if(FightingStyle=="Wind")
						src.Max_Capacity=src.Capacity*2
						src.Capacity=src.Max_Capacity
						src.Max_Physique=src.Physique/2
						src.Physique=src.Max_Physique
						src.Wind_Step=1
						if(prob(50)||src.rank=="Jounin"||src.rank=="ANBU")
							src.Heavy_Wind=1
							src.Current=1
						src.Gust=1
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							src.Whirlwind=1;src.Storm=1
						if(src.rank=="Jounin"||src.rank=="ANBU")
							src.Tornado=1
						if(src.rank=="ANBU")
							src.Hurricane=1

						src.Give_Skillcard("Wind_Trick")
						src.Wind_Trick_Range=4;src.Wind_Trick_Force=5
						src.Give_Skillcard("Gale_Wind_Palm")
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Great_Breakthrough")
						if(src.rank=="Jounin"||src.rank=="ANBU")
							if(prob(50))
								src.Give_Skillcard("Drilling_Air_Projectile")
							else
								src.Give_Skillcard("Vacuum_Sphere")
								src.Give_Skillcard("Vacuum_Wave")
								if(src.rank=="ANBU")
									src.Give_Skillcard("Great_Windcutter")
									if(prob(50))
										src.Give_Skillcard("Giant_Windcutter")
					if(FightingStyle=="Water")
						src.Max_Capacity=src.Capacity*2
						src.Capacity=src.Max_Capacity
						src.Max_Physique=src.Physique/2
						src.Physique=src.Max_Physique
						src.Water_Pressure_Level_One=1
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							src.Water_Pressure_Level_Two=1;src.Water_Pressure_Level_Three=1
						if(src.rank=="Jounin"||src.rank=="ANBU")
							src.Water_Pressure_Level_Four=1
						if(src.rank=="ANBU")
							src.Water_Pressure_Level_Five=1
						if(prob(10))
							src.WaterSpawn=1

						src.Give_Skillcard("Violent_Water_Wave")
						src.Give_Skillcard("Water_Bullet")
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							if(prob(50))
								src.Give_Skillcard("Starch_Syrup_Capture_Field")
								if(prob(25))
									src.Give_Skillcard("Starch_Syrup_Capture_Ball")
					if(FightingStyle=="Lightning")
						src.Max_Capacity=src.Capacity*2
						src.Capacity=src.Max_Capacity
						src.Max_Physique=src.Physique/2
						src.Physique=src.Max_Physique
						src.Paralyzation=rand(5,10)
						src.DeStatic=rand(5,10)
						src.Vibration_Chakra=rand(10,20)
						src.Give_Skillcard("Electric_Wave")
						if(src.rank=="Chuunin"||src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Lightning_Bolt_Fang")
						if(src.rank=="Jounin"||src.rank=="ANBU")
							src.Give_Skillcard("Lightning_Armor")
							if(prob(50))
								src.Armor_Absorbtion=rand(10,20)
								if(prob(10))
									src.Potency_Shock=1
									if(prob(10))
										src.Vibrative_Strike=1

					src.Max_Vitality=1500;src.Vitality=src.Max_Vitality
					src.Max_Stamina=src.Max_Physique*150
					if(src.Max_Stamina>7000)
						src.Max_Stamina=7000
					if(src.Max_Stamina<1500)
						src.Max_Stamina=1500
					src.Stamina=src.Max_Stamina
					src.Max_Chakra=src.Capacity*200
					if(src.Max_Chakra>10000)
						src.Max_Chakra=10000
					src.Chakra=src.Max_Chakra

mob/NPC
	proc/Commence_AI()
		set background = 1
		if(src.client||src.NPC_Type==""||src.NPC_Type=="Merchants")
			return
		else
			if(src.NPC_Type=="Talkers")
				var/mob/NPC/Generic_Talkers/A=src
				while(A.AARandom_Walker||A.AARandom_Direction)
					var/SleepTime=rand(10,300)
					if(src:AAAuto_Talker&&prob(25)&&!src.alreadytalkingtohim)
						for(var/mob/M in src.view)
							M<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [src:AAAuto_Talk]</font></b>"
					if(src.attacker==null)
						if(prob(rand(1,100)))
							src.dir=rand(1,8)
						if(prob(rand(1,100)))
							step(src,src.dir)
					else
						SleepTime=50
						var/mob/M=src.attacker
						if(M.z==src.z)
							step_away(src,M,6)
						else
							src.attacker=null
					sleep(SleepTime)
			if(src.NPC_Type=="Ninja Guard"||src.NPC_Type=="Ninja")
				var
					list/piv
				var
					FightingStyle=""
					FightingStyle2=""

					random=rand(-10,15)

				FightingStyle=pick("Fire","Water","Wind","Lightning","Earth","Taijutsu","Sword")
				if(src.Clan!=null&&src.Clan!="")
					FightingStyle=src.Clan
				src.Handseal_Mastery=3
				src.Handseal_Speed=10
				if(src.rank=="Chuunin")
					src.Handseal_Speed=20
				if(src.rank=="Jounin")
					src.Handseal_Speed=30
				if(src.rank=="ANBU")
					src.Handseal_Speed=40
					src.GiveFightingSpecs("Sword")
				src.GiveFightingSpecs(FightingStyle)
				if(FightingStyle=="Kaji")
					FightingStyle2="Fire"
				if(FightingStyle=="Gogyou")
					FightingStyle2="Water"
				if(FightingStyle=="Fuzei")
					FightingStyle2="Wind"
				if(FightingStyle=="Yochi")
					FightingStyle2="Yochi"
				if(FightingStyle=="Hyuuga")
					FightingStyle2="Taijutsu"
				if(FightingStyle=="")
					if(src.rank=="Jounin"||src.rank=="ANBU")
						pickAgain
						FightingStyle2=pick("Fire","Water","Wind","Lightning","Earth","Taijutsu","Taijutsu","Sword","Sword")
						if(FightingStyle==FightingStyle)
							goto pickAgain
				if(FightingStyle2!="")
					src.GiveFightingSpecs(FightingStyle2)
				var/obj/Inventory/Throwable_Weapons/Kunai/Standard_Ninja_Knife/Dx=new();Dx.Amount=9999
				src.ThrowingWeaponInLeftHand=Dx
				var/obj/Inventory/Throwable_Weapons/Shuriken/Standard_Shuriken/Dd=new();Dd.Amount=9999
				src.ThrowingWeaponInRightHand=Dd
				while(src.Vitality>0)
					Target
					piv = list()
					while(piv.len==0)
						sleep(50+random)
						if(src.attacker==null&&src.FrozenBind==""&&src.Stun<=0&&!src.Frozen)
							if(prob(rand(1,100)))
								src.dir=rand(1,8)
							if(prob(rand(1,100)))
								step(src,src.dir)
						if(src.target)
							piv+=src.target
							break
						if(src.attacker)
							piv+=src.attacker
							break
						if(src.Village!="Missing"&&src.Village!="None"&&src.Village!="")
							for(var/mob/M in oview(9,src))//Scouting for bounties
								if(src.Village=="Leaf")
									if(M.Leaf_bounty>0)
										piv+=M
								//		var/Dialect=pick("I've found [M]! Attack!","Hey you, [M]! Freeze!")
								//		src.SayP("[Dialect]",1)
							//			break
								if(src.Village=="Rain")
									if(M.Rain_bounty>0)
										piv+=M
							//			break
								if(src.Village=="Rock")
									if(M.Rock_bounty>0)
										piv+=M
							//			break
								if(src.Village=="Sound")
									if(M.Sound_bounty>0)
										piv+=M
							//			break
					if(piv.len>0)
						src.attacker=pick(piv)
		//			if(src.attacker&&src.attacker:Village==src.Village)
		//				piv=list()
		//				src.Attacker=null
		//				src.attacker=null
					while(src.attacker&&src.attacker:z==src.z&&get_dist(src.attacker,src)<=src.view&&!src.attacker:knockedout&&!src.attacker:Dead&&!src.Dead)//if its in src's view
						if(src.FrozenBind==""&&!src.Frozen&&!src.Frozen2)
							if(src.Stamina>50)
								src.Sprinting=1;src.icon_state="Running"
							else
								src.Sprinting=0
							if(src.target&&src.target!=src.attacker)
								src.SayP("I got you targetted!",0)
								src.attacker=src.target
							if(src.Stun>0)
								src.Stun--;sleep(1)
							if(src.Stamina<0)
								var/Drain=abs(src.Stamina)
								src.Stamina=0
								src.Vitality-=Drain
							if(src.Vitality<0)
								src.Vitality=0
							if(src.ImmuneToDeath)
								src.Vitality+=500
								src.Stamina+=1000
							if(!src.knockedout&&prob(5))
								if(src.Chakra<src.Max_Chakra) src.Chakra+=rand(1,2)
								if(src.Stamina<src.Max_Stamina) src.Stamina+=rand(1,4)
							else if(src.rank=="ANBU"&&prob(35))
								src.Chakra+=rand(10,20)
								src.Stamina+=rand(30,40)
								src.Vitality+=rand(15,25)
								if(prob(2))
									var/ranom=rand(1,3)
									if(ranom==1)
										src.Physique*=1.5
									if(ranom==2)
										src.Capacity*=1.5
									if(ranom==3)
										src.Vitality+=300
							for(var/obj/Jutsu/O in view(2,src))
								if(O.JutsuLevel>0&&O.Owner!=src&&src.FrozenBind==""&&src.Stun<=0&&!src.Frozen&&!(istype(O,/obj/Jutsu/Elemental/Suiton/Owater)))
									step_away(src,O,2)

							var/TaijutsuMastery=10
							if(FightingStyle=="Taijutsu")
								TaijutsuMastery=100
							if(src.Vitality>src.Max_Vitality/4&&src.Stamina>src.Max_Stamina/5&&!src.knockedout&&src.Status!="Asleep")
								if(get_dist(src,src.attacker)==1&&prob(60))
									if(prob(50))
										src.dir=(get_dir(src,src.attacker))
										src.Right_Hand_Attack()
										if(prob(80))
											src.Left_Hand_Attack()
										if(prob(40))
											src.Kick()
										sleep(1)
									else if(prob(5+TaijutsuMastery)&&src.FrozenBind==""&&src.Stun<=0&&!src.Frozen)
										src.FaceAtom(src.attacker)
										var/R=pick(-45,45);var/D=turn(src.dir,R)
										src.dir=D;step(src,src.dir);src.FaceAtom(src.attacker)
										sleep(1)
									else
										src.dir=(get_dir(src,src.attacker))
										src.Left_Hand_Attack()
								else
									if(prob(65)&&src.FrozenBind==""&&src.Stun<=0&&!src.Frozen)
										if(prob(20))
											step_towards(src,src.attacker)
										else
											step_to(src,src.attacker)
									else if(src.x==src.attacker:x||src.y==src.attacker:y||(src.x-src.attacker:x)==(src.y-src.attacker:y)||(src.attacker:x-src.x)==(src.attacker:y-src.y))
										if(prob(10))
											var/OkToThrow=1
											for(var/mob/M in getline(src,src.attacker))
												if(M!=src.attacker&&M!=src) OkToThrow=0
											if(OkToThrow)
												src.FaceAtom(src.attacker)
												if(prob(50))
													src.Left_Hand_Throw()
												else
													src.Right_Hand_Throw()
										else if(src.rank=="Chuunin")
											src.FaceAtom(src.attacker)
											for(var/obj/Slots/Skillcards/S in src.Techniques)
												if(!S.Delay)
													S.Activate(src)
													break
										else if(src.rank=="Jounin")
											if(prob(10))
												var/OkToThrow=1
												for(var/mob/M in getline(src,src.attacker))
													if(M!=src.attacker&&M!=src) OkToThrow=0
												if(OkToThrow)
													if(prob(80))
														var/b=rand(3,5)
														while(b>0)
															src.FaceAtom(src.attacker)
															if(prob(50))
																src.Left_Hand_Throw()
															else
																src.Right_Hand_Throw()
															b--
															sleep(1)
											else
												src.FaceAtom(src.attacker)
												for(var/obj/Slots/Skillcards/S in src.Techniques)
													if(!S.Delay)
														S.Activate(src)
														if(prob(50))
															break
										else if(src.rank=="ANBU")
											if(prob(20))
												var/OkToThrow=1
												for(var/mob/M in getline(src,src.attacker))
													if(M!=src.attacker&&M!=src) OkToThrow=0
												if(OkToThrow)
													if(prob(50))
														var/b=rand(3,5)
														while(b>0)
															src.FaceAtom(src.attacker)
															if(prob(50))
																src.Left_Hand_Throw()
															else
																src.Right_Hand_Throw()
															b--
															sleep(1)
											else
												src.FaceAtom(src.attacker)
												for(var/obj/Slots/Skillcards/S in src.Techniques)
													if(!S.Delay)
														S.Activate(src)
														if(prob(50))
															break
									else
										if(prob(25)&&get_dist(src,src.attacker)>5&&src.rank=="Chuunin"||prob(40)&&get_dist(src,src.attacker)>9&&src.rank=="Chuunin")
											src.Shushin_Near(src.attacker)
										else if(prob(35)&&get_dist(src,src.attacker)>5&&src.rank=="Jounin"||prob(55)&&get_dist(src,src.attacker)>9&&src.rank=="Jounin")
											if(prob(50))
												src.Shushin_Near(src.attacker)
											else if(prob(25))
												src.Shushin_Behind(src.attacker)
										else if(prob(39)&&get_dist(src,src.attacker)>5&&src.rank=="ANBU"||prob(55)&&get_dist(src,src.attacker)>9&&src.rank=="ANBU")
											if(prob(50))
												src.Shushin_Near(src.attacker)
											else if(prob(25))
												src.Shushin_Behind(src.attacker)
										else if(src.rank=="ANBU"&&get_dist(src,src.attacker)>25)
											src.loc=initial(src.loc)
											src.Vitality=initial(src.Vitality)
											src.Stamina=initial(src.Stamina)
											src.Chakra=initial(src.Chakra)
											src.attacker=null
											src.target=null
										else if(prob(20))
											step_towards(src,src.attacker)
										else
											step_to(src,src.attacker)
							else if(!src.knockedout&&!src.Dead)
								if(prob(1)&&src.rank=="Chuunin"&&!src.firing||prob(10)&&src.rank=="Jounin"&&!src.firing)
									spawn() src.Subsitution_Jutsu()
									step_away(src,src.attacker,4)
								else if(prob(9)&&src.rank=="ANBU")
									spawn(10)
										src.Vitality+=rand(500,700)
										src.Stamina+=src.Max_Stamina/2
								else if(prob(90)&&src.FrozenBind==""&&src.Stun<=0&&!src.Frozen)
									if(prob(30))
										if(prob(60))
											step_towards(src,src.attacker)
										else
											step_to(src,src.attacker)
										if(get_dist(src,src.attacker)==1)
											if(prob(50))
												src.FaceAtom(src.attacker)
												var/R=pick(-45,45);var/D=turn(src.dir,R)
												src.dir=D;step(src,src.dir);src.FaceAtom(src.attacker)
												sleep(1)
											src.Right_Hand_Attack()
											if(prob(80))
												src.Left_Hand_Attack()
											if(prob(40))
												src.Kick()
									else if(prob(45)&&src.Chakra>50&&src.rank!="Genin")
										for(var/obj/Slots/Skillcards/S in src.Techniques)
											if(!S.Delay)
												S.Activate(src)
												break
									else
										var/blah
										src.dir=turn(get_dir(src,src.attacker),pick(45,-45))
										for(blah=rand(3,6), blah>3, blah--)
											step(src,src.dir)
											sleep(1)


							else
								src.Struggle+=pick(1,1.5)
								if(src.rank=="ANBU")
									src.Struggle++
								if(src.Vitality<0)
									src.Vitality=0
								if(src.Stamina<0)
									src.Stamina=0
						sleep(1)
					if(src.Dead)
						return
					if(src.attacker:Dead)
						piv.Remove(src.attacker)
						if(piv.len>0)
							src.attacker=pick(piv)
						else
							src.loc=initial(src.loc)
							src.Vitality=initial(src.Vitality)
							src.Stamina=initial(src.Stamina)
							src.Chakra=initial(src.Chakra)
							src.attacker=null
					if(src.Status=="Asleep")
						if(prob(1))	viewers(src)<<"<font color = green>*[src.name] snores..</font>"
						spawn(100)
							src.Status=""
					if(!src.attacker||get_dist(src,src.attacker)>=src.view||src.attacker:z!=src.z)
						if(src.rank=="ANBU"&&get_dist(src,src.attacker)>25)
							src.loc=initial(src.loc)
							src.Vitality=initial(src.Vitality)
							src.Stamina=initial(src.Stamina)
							src.Chakra=initial(src.Chakra)
							src.attacker=null
						src.target=null
						goto Target
					if(!src.knockedout&&src.attacker:knockedout&&src.attacker:StruggleAgainstDeath<=0)
						src.dir=(get_dir(src,src.attacker))
						src.Left_Hand_Attack()




			if(src.NPC_Type=="Animal")
				var
					list/piv
					attack

				var/Tamerr=0
				if(src.Owner)
					var/mob/O=src.Owner
					if(O.Controlled_Taming)
						Tamerr=1
				while(src.Vitality>0&&!Tamerr)
					Roam
					sleep(5)
					piv = list()
					while(piv.len<=0)
						if(src.FrozenBind==""||src.FrozenBind==null)
							step_rand(src)
							sleep(25)
							if(src.attacker!=null)
								piv+=src.attacker
							if(src:Fear_Level==4)
								for(var/mob/NPC/Animals/m in view(src))
									piv+=m
								for(var/mob/NPC/Ninja/m in view((src.view/2),src))
									piv+=m
							if(src:Fear_Level==3)
								for(var/mob/NPC/Animals/m in view((src.view/2),src))
									if(m.Fear_Level<2&&m.name!=src.name)
										piv+=m
								for(var/mob/NPC/Ninja/m in view((src.view/2),src))
									piv+=m
							if(src:Fear_Level>=3||src:Fear_Level<=1)
								for(var/mob/m in oview(src))
									if(m.client&&m.key)
										piv+=m
						else
							sleep(50)
					var/A=pick(piv)
					if(src.Overriding_Target)
						A=src.Overriding_Target
					src.attacker=A
					while(get_dist(src.attacker,src)<=src.view&&!src.attacker:knockedout&&!src.attacker:Dead)
						var/SleepTimez=1
						if(src:Fear_Level==3)
							SleepTimez=11
						sleep(SleepTimez)
						if(src.Stun>0) src.Stun--;sleep(1)
						if(src.Stun>0)
							src.Stun--
							sleep(1)
						if(src.Stamina<0)
							var/Drain=abs(src.Stamina)
							src.Stamina=0
							src.Vitality-=Drain
						if(src:Fear_Level>2||src.Vitality<src.Max_Vitality*0.25)
							walk_away(src,src.attacker,20,2)
						if(src:Fear_Level<=2&&src.Vitality>src.Max_Vitality*0.25)
							if(get_dist(src,src.attacker)==1)
								if(prob(10))
									src.FaceAtom(src.attacker)
									src.Right_Hand_Attack()
									if(src:Fear_Level<2||prob(30))
										src.Left_Hand_Attack()
								var/random=rand(1,60)
								if(random>50)
									var/R=pick(-45,45,-90,90)
									var/D=turn(src.dir,R)
									src.dir=D
									if(src.FrozenBind==""||src.FrozenBind==null)
										step(src,src.dir)
							else
								if(src.FrozenBind==""||src.FrozenBind==null)
									step_to(src,src.attacker,1)
					if(src.attacker:Dead||src.attacker:z!=src.z)
						src.attacker=null
					goto Roam


//Here they are
//These are used in the loop procs above
//Since AI cant "click"
mob/proc
	Shushin_Behind(mob/M)
		if(M.z==20)
			return
		if(src.Frozen||src.FrozenBind!=""||src.Stun>0||src.Kumosenkyuu||src.Dodging||src.knockedout)
			return 0
		if(src.useshushin) return
		if(src.z!=M.z) return
		if(src.knockedout) return
		src.dir=get_dir(src,M)
		if(M.dir==NORTH)
			var/turf/T = locate(M.x,M.y-1,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==SOUTH)
			var/turf/T = locate(M.x,M.y+1,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==WEST)
			var/turf/T = locate(M.x-1,M.y,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==EAST)
			var/turf/T = locate(M.x+1,M.y,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==NORTHWEST)
			var/turf/T = locate(M.x-1,M.y+1,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==NORTHEAST)
			var/turf/T = locate(M.x+1,M.y+1,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==SOUTHWEST)
			var/turf/T = locate(M.x-1,M.y-1,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==SOUTHEAST)
			var/turf/T = locate(M.x+1,M.y-1,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		src.dir=get_dir(src,M)
	Shushin_Far_Behind(mob/M)
		if(M.z==20)
			return
		if(src.Frozen||src.FrozenBind!=""||src.Stun>0||src.Kumosenkyuu||src.Dodging||src.knockedout)
			return 0
		if(src.useshushin) return
		if(src.z!=M.z) return
		if(src.knockedout) return
		src.dir=get_dir(src,M)
		if(M.dir==NORTH)
			var/turf/T = locate(M.x,M.y-7,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==SOUTH)
			var/turf/T = locate(M.x,M.y+7,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==WEST)
			var/turf/T = locate(M.x-7,M.y,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==EAST)
			var/turf/T = locate(M.x+7,M.y,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==NORTHWEST)
			var/turf/T = locate(M.x-7,M.y+7,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==NORTHEAST)
			var/turf/T = locate(M.x+7,M.y+7,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==SOUTHWEST)
			var/turf/T = locate(M.x-7,M.y-7,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		if(M.dir==SOUTHEAST)
			var/turf/T = locate(M.x+7,M.y-7,M.z)
			if(T.density) return
			src.loc = T
			src.overlays-='Icons/Jutsu/Shushin.dmi'
			src.overlays+='Icons/Jutsu/Shushin.dmi'
			src.useshushin=1
			spawn(10)
				src.useshushin=0
				src.shunshin=0
				src.overlays-='Icons/Jutsu/Shushin.dmi'
		src.dir=get_dir(src,M)
	Shushin_Near(mob/M)
		var/list/Turfs=list()
		for(var/turf/T in oview(2,M))
			if(!T.density&&get_dist(M,T)!=0)
				Turfs.Add(T)
		usr.loc=pick(Turfs)
		usr.dir=get_dir(usr,M)
		flick("zan",usr)
		usr.overlays+='Icons/Jutsu/Shushin.dmi'
		spawn(6)
			usr.overlays-='Icons/Jutsu/Shushin.dmi'
	Get_Behind(mob/M)
		if(M.z==20)
			return
		if(src.Frozen||src.FrozenBind!=""||src.Stun>0||src.Kumosenkyuu||src.Dodging||src.knockedout)
			return 0
		if(src.z!=M.z) return
		if(src.knockedout) return
		if(M.dir==NORTH)
			src.loc = locate(M.x,M.y-1,M.z)
		if(M.dir==SOUTH)
			src.loc = locate(M.x,M.y+1,M.z)
		if(M.dir==WEST)
			src.loc = locate(M.x-1,M.y,M.z)
		if(M.dir==EAST)
			src.loc = locate(M.x+1,M.y,M.z)
		if(M.dir==NORTHWEST)
			src.loc = locate(M.x-1,M.y+1,M.z)
		if(M.dir==NORTHEAST)
			src.loc = locate(M.x+1,M.y+1,M.z)
		if(M.dir==SOUTHWEST)
			src.loc = locate(M.x-1,M.y-1,M.z)
		if(M.dir==SOUTHEAST)
			src.loc = locate(M.x+1,M.y-1,M.z)
		src.dir=get_dir(src,M)

	FaceAtom(atom/M)
		src.dir=get_dir(src,M)





