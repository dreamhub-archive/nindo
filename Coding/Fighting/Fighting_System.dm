mob/var/tmp/SamahadeAbsorbedChakra=0
mob/var/tmp
	Deflection=0

	AttackDelay=0
	LeftHandDelay=0
	LeftHandPreoccupied=0
	RightHandDelay=0
	RightHandPreoccupied=0
	KickDelay=0
	KickPreoccupied=0
	AttackFrozen=0

	LeftHandSheathe=0
	RightHandSheathe=0

	CantUnsheatheLeft=0
	CantUnsheatheRight=0

mob/GainedAfterLogIn/verb/A()
	set hidden=1
	if(usr.FrozenBind=="Shibari")
		return
	if(usr.screwed)
		step(src,EAST)
		return
	usr.Left_Hand_Attack()
mob/GainedAfterLogIn/verb/A2()
	set hidden=1
	if(usr.FrozenBind=="Shibari")
		return
	usr.Left_Hand_Throw()
	if(usr.screwed)
		usr.Right_Hand_Attack();return
mob/GainedAfterLogIn/verb/S()
	set hidden=1
	if(usr.FrozenBind=="Shibari")
		return
	if(usr.screwed)
		usr.SheatheR();return
	usr.Right_Hand_Attack()
mob/GainedAfterLogIn/verb/S2()
	set hidden=1
	if(usr.FrozenBind=="Shibari")
		return
	if(usr.screwed)
		usr.Right_Hand_Attack();return
	usr.Right_Hand_Throw()
mob/GainedAfterLogIn/verb/D()
	set hidden=1
	if(usr.FrozenBind=="Shibari")
		return
	if(usr.screwed)
		usr.SheatheL();return
	usr.Kick()
mob/GainedAfterLogIn/verb/LSheath()
	set hidden=1
	if(usr.FrozenBind=="Shibari")
		return
	if(usr.screwed)
		usr.Left_Hand_Throw();return
	usr.SheatheL()
mob/GainedAfterLogIn/verb/RSheath()
	set hidden=1
	if(usr.FrozenBind=="Shibari")
		return
	if(usr.screwed)
		step(src,NORTH)
		return
	usr.SheatheR()


mob/proc
	SheatheL()
		if(src.KBunshinOn||src.TakenOverBody!="")
			usr=src.controlled
		else
			usr=src
		if(src.screwed)
			src.Left_Hand_Attack()
			return

		var/HaveWeapon=0
		if(usr.WeaponInLeftHand!="")
			if(usr.icon_state=="BowHold")
				usr.icon_state=""
			var/obj/Inventory/Weapons/A=usr.WeaponInLeftHand
			HaveWeapon=A.Handed
			if(HaveWeapon==1)
				if(usr.LeftHandSheathe)
					if(A.name=="Bone Sword"||A.name=="Ice Sword"||A.name=="Blood Sword")
						if(findtext("Ice",A.name))
							usr<<"The [A.name] melts away."
						else
							usr<<"You withdraw the [A.name] back into your body."
						if(A.name=="Ice Sword")
							for(var/obj/Slots/Skillcards/Left_Ice_Sword/S in usr.Techniques)
								S.Deactivate(usr)
						if(A.name=="Blood Sword")
							for(var/obj/Slots/Skillcards/Left_Sword_Of_Blood/S in usr.Techniques)
								S.Deactivate(usr)
						if(A.name=="Bone Sword")
							for(var/obj/Slots/Skillcards/Left_Bone_Blade/S in usr.Techniques)
								S.Deactivate(usr)
						usr.LeftHandSheathe=0;usr.overlays-=A.LeftHandOverlay;usr.WeaponInLeftHand=""
						del(A)
					else
						usr<<"You sheath [A.name].";usr.LeftHandSheathe=0;usr.overlays-=A.LeftHandOverlay

				else
					if(usr.CantUnsheatheLeft)
						usr<<"You can't pull out the Weapon!";return
					usr<<"You unsheath [A.name] in your left hand,";usr.LeftHandSheathe=1
					usr.overlays-=A.LeftHandOverlay;usr.overlays+=A.LeftHandOverlay
			if(HaveWeapon==2)
				if(usr.LeftHandSheathe||usr.RightHandSheathe)
					usr<<"You sheath [A.name]";usr.LeftHandSheathe=0;usr.RightHandSheathe=0;usr.overlays-=A.LeftHandOverlay;usr.overlays-=A.RightHandOverlay
					usr.overlays-=A.LeftSheathe;usr.overlays-=A.RightSheathe
					usr.overlays+=A.LeftSheathe;usr.overlays+=A.RightSheathe
				else
					if(usr.CantUnsheatheLeft)
						usr<<"You can't pull out the Weapon!";return
					usr<<"You unsheath [A.name].";usr.LeftHandSheathe=1;usr.RightHandSheathe=1
					usr.overlays-=A.LeftHandOverlay;usr.overlays+=A.LeftHandOverlay;usr.overlays-=A.RightHandOverlay//;usr.overlays+=A.RightHandOverlay
					usr.overlays-=A.LeftSheathe;usr.overlays-=A.RightSheathe

		else
			usr<<"You have no weapon equipped.";return
	SheatheR()
		if(src.KBunshinOn||src.TakenOverBody)
			usr=src.controlled
		else
			usr=src
		var/HaveWeapon=0
		if(usr.WeaponInRightHand!="")
			if(usr.icon_state=="BowHold")
				usr.icon_state=""
			var/obj/Inventory/Weapons/A=usr.WeaponInRightHand
			HaveWeapon=A.Handed
			if(HaveWeapon==1)
				if(usr.RightHandSheathe)
					if(A.name=="Bone Sword"||A.name=="Ice Sword"||A.name=="Blood Sword")
						if(findtext("Ice",A.name))
							usr<<"The [A.name] melts away."
						else
							usr<<"You withdraw the [A.name] back into your body."
						if(A.name=="Bone Sword")
							for(var/obj/Slots/Skillcards/Right_Bone_Blade/S in usr.Techniques)
								S.Deactivate(usr)
						if(A.name=="Blood Sword")
							for(var/obj/Slots/Skillcards/Right_Sword_Of_Blood/S in usr.Techniques)
								S.Deactivate(usr)
						if(A.name=="Ice Sword")
							for(var/obj/Slots/Skillcards/Right_Ice_Sword/S in usr.Techniques)
								S.Deactivate(usr)
						usr.RightHandSheathe=0;usr.overlays-=A.RightHandOverlay;usr.WeaponInRightHand=""
						del(A)
					else
						usr<<"You sheath [A.name].";usr.RightHandSheathe=0
						usr.overlays-=A.RightHandOverlay
				else
					if(usr.CantUnsheatheRight)
						usr<<"You can't pull out the Weapon!";return
					usr<<"You unsheath [A.name] in your left hand,";usr.RightHandSheathe=1
					usr.overlays-=A.RightHandOverlay;usr.overlays+=A.RightHandOverlay
			if(HaveWeapon==2)
				if(usr.LeftHandSheathe||usr.RightHandSheathe)
					usr<<"You sheath [A.name]";usr.LeftHandSheathe=0;usr.RightHandSheathe=0;usr.overlays-=A.LeftHandOverlay;usr.overlays-=A.RightHandOverlay
					usr.overlays-=A.LeftSheathe;usr.overlays-=A.RightSheathe
					usr.overlays+=A.LeftSheathe;usr.overlays+=A.RightSheathe
				else
					if(usr.CantUnsheatheRight)
						usr<<"You can't pull out the Weapon!";return
					usr<<"You unsheath [A.name].";usr.LeftHandSheathe=1;usr.RightHandSheathe=1
					usr.overlays-=A.LeftHandOverlay;usr.overlays+=A.LeftHandOverlay;usr.overlays-=A.RightHandOverlay;usr.overlays+=A.RightHandOverlay
					usr.overlays-=A.LeftSheathe;usr.overlays-=A.RightSheathe
		else
			usr<<"You have no weapon equipped.";return



mob/proc/Target_Cling()
	if(src.target)
		if(src.GateIn=="Wound"||src.GateIn=="Limit"||src.GateIn=="View")
			if(src.Stamina>=src.Max_Stamina*0.1&&src.Vitality>=src.Max_Vitality*0.25)
				flick("zan",src);var/mob/M=src.target
				if(M.z==src.z)
					var/Z=rand(1,4)
					if(Z==1)
						src.loc=locate(M.x,M.y-1,M.z)
					if(Z==2)
						src.loc=locate(M.x,M.y+1,M.z)
					if(Z==3)
						src.loc=locate(M.x-1,M.y,M.z)
					if(Z==4)
						src.loc=locate(M.x+1,M.y,M.z)
		src.dir=get_dir(src,src.target)
mob/proc/Check_For_Protection()
//	if(M.KagDance=="Karamatsu")
//
	usr<<"Add this in whenever."

	usr<<"Blabla, your attack got canceled."
	return //Testing this in a bit to see if it works enough to stop a whole proc.

mob/GainedAfterLogIn/verb/LeftRelease()
	set hidden=1
	usr.LeftARelease()
mob/GainedAfterLogIn/verb/RightRelease()
	set hidden=1
	usr.RightSRelease()
mob/proc/LeftARelease()

	if(src.icon_state=="BowHold")
		flick("BowRelease",src)
		spawn(3)
			src.icon_state=""
		if(src.ThrowingWeaponInLeftHand==""||src.ThrowingWeaponInLeftHand==null)
			src<<sound('SFX/BowTwang.wav',0,0,0)
			usr<<"You have to use an Arrow.";return
		var/obj/Inventory/Throwable_Weapons/BA=src.ThrowingWeaponInLeftHand
		var/GotArrow=0
		if(findtext(BA.OriginalName,"Arrow"))
			GotArrow=1
		if(!GotArrow)
			src<<sound('SFX/BowTwang.wav',0,0,0)
			usr<<"You have to use an Arrow.";return
//		src.Target_Cling()
//		src.LeftHandDelay=1;src.AttackDelay=1
//		spawn(7-src.Swift_Throw)
//			src.LeftHandDelay=0;src.AttackDelay=0
//		src.Voice("Attack")
		if(BA.Amount<=0)
			src<<sound('SFX/BowTwang.wav',0,0,0)
			src<<"You have no more [BA.OriginalName]'s in your Left Hand!";return
		src<<sound('SFX/BowShoot.wav',0,0,0)

		var/obj/Jutsu/Weapons/A=new();A.Path=BA.Path;A.icon_state=BA.Icon_State_Used;A.SeIconstate=BA.SeIconstate;A.Paper=BA.Paper;A.Clay=BA.Clay;A.Clay_Speed=BA.Clay_Speed
		A.Damage1=BA.Damage1;A.Damage2=BA.Damage2;A.Type=BA.Type;BA.Amount--;BA.Update()
		A.Throwing_Speed=BA.Throwing_Speed;A.Critical_Ratio=BA.Critical_Ratio
		A.Damage1+=src.ArrowCharge;A.Damage2+=src.ArrowCharge
		A.ShotFromBow=1
		if(BA.Poisoned>0)
			A.Poisoned=BA.Poisoned
			A.PoisonResistance=BA.PoisonResistance;A.PoisonTime=BA.PoisonTime;A.PoisonTimer=BA.PoisonTimer
			A.PoisonHealth=BA.PoisonHealth;A.PoisonStamina=BA.PoisonStamina;A.PoisonChakra=BA.PoisonChakraR
			A.PoisonBones=BA.PoisonBones;A.PoisonOrgans=BA.PoisonOrgans;A.PoisonBlood=BA.PoisonBlood;A.Paralyzing_Stun=BA.Paralyzing_Stun
			A.Death_Poison=BA.Death_Poison
		A.loc=src.loc;A.dir=src.dir;A.Owner=src;walk(A,src.dir,(A.Throwing_Speed-(src.Throwing_Speed/10))-src.ArrowCharge,64)
		A.glide_size=32*(src.ArrowCharge/2)

		A.pixel_x=12
		A.pixel_y=12
		if(src.dir==EAST)
			A.pixel_x+=8
		if(src.dir==WEST)
			A.pixel_x-=8

		src.ArrowCharge=0
		return
mob/proc/RightSRelease()

	if(src.icon_state=="BowHold")
		flick("BowRelease",src)
		spawn(3)
			src.icon_state=""
		if(src.ThrowingWeaponInRightHand==""||src.ThrowingWeaponInRightHand==null)
			src<<sound('SFX/BowTwang.wav',0,0,0)
			usr<<"You have to use an Arrow.";return
		var/GotArrow=0
		var/obj/Inventory/Throwable_Weapons/BA=src.ThrowingWeaponInRightHand
		if(findtext(BA.OriginalName,"Arrow"))
			GotArrow=1
		if(!GotArrow)
			src<<sound('SFX/BowTwang.wav',0,0,0)
			usr<<"You have to use an Arrow.";return
//		src.Target_Cling()
//		src.RightHandDelay=1;src.AttackDelay=1
//		spawn(7-src.Swift_Throw)
//			src.RightHandDelay=0;src.AttackDelay=0
//		src.Voice("Attack")
		if(BA.Amount<=0)
			src<<sound('SFX/BowTwang.wav',0,0,0)
			src<<"You have no more [BA.OriginalName]'s in your Right Hand!";return
		src<<sound('SFX/BowShoot.wav',0,0,0)

		var/obj/Jutsu/Weapons/A=new();A.Path=BA.Path;A.icon_state=BA.Icon_State_Used;A.SeIconstate=BA.SeIconstate;A.Paper=BA.Paper;A.Clay=BA.Clay;A.Clay_Speed=BA.Clay_Speed
		A.Damage1=BA.Damage1;A.Damage2=BA.Damage2;A.Type=BA.Type;BA.Amount--;BA.Update()
		A.Throwing_Speed=BA.Throwing_Speed;A.Critical_Ratio=BA.Critical_Ratio
		A.Damage1+=src.ArrowCharge;A.Damage2+=src.ArrowCharge
		A.ShotFromBow=1
		if(BA.Poisoned>0)
			A.Poisoned=BA.Poisoned
			A.PoisonResistance=BA.PoisonResistance;A.PoisonTime=BA.PoisonTime;A.PoisonTimer=BA.PoisonTimer
			A.PoisonHealth=BA.PoisonHealth;A.PoisonStamina=BA.PoisonStamina;A.PoisonChakra=BA.PoisonChakraR
			A.PoisonBones=BA.PoisonBones;A.PoisonOrgans=BA.PoisonOrgans;A.PoisonBlood=BA.PoisonBlood;A.Paralyzing_Stun=BA.Paralyzing_Stun
			A.Death_Poison=BA.Death_Poison
		A.loc=src.loc;A.dir=src.dir;A.Owner=src;walk(A,src.dir,(A.Throwing_Speed-(src.Throwing_Speed/10))-src.ArrowCharge,64)
		A.glide_size=32*(src.ArrowCharge/2)

		A.pixel_x=12
		A.pixel_y=12
		if(src.dir==EAST)
			A.pixel_x+=8
		if(src.dir==WEST)
			A.pixel_x-=8

		src.ArrowCharge=0
		return
mob/var/tmp
	ArrowCharge=0
mob/proc/Left_Hand_Attack()
	if(src.KBunshinOn||src.TakenOverBody!="")
		usr=src.controlled
	else
		usr=src
	if(src.Wood_Cages)
		src.Wood_Cages=0
		return
	if(src.Earth_Cages)
		src.Earth_Cages=0
		return
	if(src.icon_state=="swimming"||src.LeftHandDelay||src.AttackDelay)
		return
	if(src.icon_state=="handseal"||src.icon_state=="Katon"||src.icon_state=="Controlling"||src.Mogu||src.Guarding||src.doingG||src.firing&&!src.Mogu)
		return
	if(src.icon_state=="BowHold")
		return

	if(!src.Mobile_Fighter)
		src.AttackFrozen=1
		spawn(3)
			src.AttackFrozen=0


//Weapon Sequence Here
	if(src.LeftHandSheathe)
		var/obj/Inventory/Weapons/A=src.WeaponInLeftHand
		src.Target_Cling()
		if(!findtext("Bow",A.HowItAttacks))
			spawn()
				var/ZZ=rand(1,3)
				if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
				if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
				if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
			spawn() src.Voice("Attack")

		if(A.HowItAttacks!="Bubble Blows")

			if(A.Effect=="Samahade")
				if(src.Samahade_Chakra_Hunger)
					for(var/mob/M in oview(src.Samahade_Absorbtion+1))
						var/loal=rand(50,235)
						M.Chakra-=loal
						src.SamahadeAbsorbedChakra+=loal
						if(M.Clone&&!M.client)
							M:CallEffect()
						if(M.Kaiten)
							M<<"The chakra for the rotation has been drained?";M.Kaiten=0
			if(findtext("Bow",A.HowItAttacks))
				src.icon_state="BowHold"
				src<<sound('SFX/BowPull.wav',0,0,0)
				src<<"You prepare your Bow. (As you hold A down, it'll increase in damage.) (Use either A or S to shoot Arrows equiped to said Throwing Weapon Slots, press Q/W to sheathe it.)"
				while(src.icon_state=="BowHold")
					if(src.ArrowCharge<A.Damage)
						src.ArrowCharge+=A.Weapon_Delay
					sleep(5)
				return
			if(findtext("Slash",A.HowItAttacks)||findtext("Staff",A.HowItAttacks))
				src.LeftHandDelay=1;src.AttackDelay=1
				if(A.Handed==2)
					src.RightHandDelay=1
				spawn(A.Weapon_Delay-src.Swift_Slash)
					src.LeftHandDelay=0;src.AttackDelay=0
					if(A.Handed==2)
						src.RightHandDelay=0
				if(A.Handed==2)
					flick("Two-HandedSlash2",src)
				else
					flick("One-HandedSlash2",src)
				if(prob(5)&&A.HowItAttacks=="Slash"&&A.SizeRating==2)
					src.PPasives_Add("Weapon/Kenjutsu_Passives/Kenjutsu")
				if(prob(5)&&A.HowItAttacks=="Slash2")
					src.PPasives_Add("Weapon/Kusarigamajutsu_Passives/Kusarigamajutsu")
				if(prob(5)&&A.HowItAttacks=="Staff")
					src.PPasives_Add("Weapon/Bojutsu_Passives/Bojutsu")
				if(prob(5)&&!src.Swift_Slash)
					src.PPasives_Add("Weapon/Kenjutsu_Passives/Swift_Slash")

				if(findtext("Slash",A.HowItAttacks)||A.Effect=="Blade")
					src.Deflection++;spawn(2+src.DeflectionZ)
						src.Deflection--
				if(findtext("Slash",A.HowItAttacks))
					for(var/obj/As in get_step(src,src.dir))
						if(As.density)
							if(!src.Zantetsu)
								spawn() viewers()<<sound('SwordClash.wav',0)
								spawn() AttackEfx4(As.x,As.y,As.z,As.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
								return
							var/GoWo=1
							if(isobj(As,/obj/Jutsu/Elemental/Doton/))
								GoWo=0
								var/obj/Jutsu/Elemental/Doton/C=A
								C.DamageIt((A.Damage+1)*(A.SizeRating+1)*(A.CriticalChance+1)*(A.Handed+1)*(src.Forcive_Slash+1)*(rand(2,8)))
							if(isobj(As,/obj/Jutsu/Elemental/Mokuton/))
								GoWo=0
								var/obj/Jutsu/Elemental/Mokuton/C=A
								C.DamageIt((A.Damage+1)*(A.SizeRating+1)*(A.CriticalChance+1)*(A.Handed+1)*(src.Forcive_Slash+1)*(rand(2,8)))
							if(isobj(As,/obj/Jutsu/Elemental/Hyouton/))
								var/obj/Jutsu/Elemental/Hyouton/C=A
								C.DamageIt((A.Damage+1)*(A.SizeRating+1)*(A.CriticalChance+1)*(A.Handed+1)*(src.Forcive_Slash+1)*(rand(2,8)))
								GoWo=0
							if(GoWo)
								spawn() viewers()<<sound('SwordClash.wav',0)
								spawn() AttackEfx4(As.x,As.y,As.z,As.dir);AttackEfx4(src.x,src.y,src.z,src.dir)

							for(var/mob/M in get_step(src,src.dir))
								if(A.layer>M.layer)
									return
					for(var/mob/M in get_step(src,src.dir))
						if(M.layer!=src.layer&&M.name!="Leaf Prisons"&&M.name!="Rock Prisons"&&M.name!="Sound Prisons"&&M.name!="Rain Prisons"||M.Mogu)
							return
				//		M.Check_For_Protection()

						src.Blade_Attacking(M,A.Damage,A.Type,A.SizeRating,A.CriticalChance,A.StunChance,A.Effect,A.Handed,A.PoisonResistance,A.PoisonTime,A.PoisonTimer,A.PoisonHealth,A.PoisonStamina,A.PoisonChakra,A.PoisonChakraR,A.PoisonBones,A.PoisonOrgans,A.PoisonBlood,A.Paralyzing_Stun,A.Death_Poison,A.Poisoned)
						if(src.Kaguya_Dance=="Camellia"&&src.Furry_Strike)
							if(!src.LeftHandSheathe&&src.RightHandSheathe||src.LeftHandSheathe&&!src.RightHandSheathe)
								if(prob(10))
									src.Blade_Attacking(M,A.Damage,A.Type,A.SizeRating,A.CriticalChance,A.StunChance,A.Effect,A.Handed,A.PoisonResistance,A.PoisonTime,A.PoisonTimer,A.PoisonHealth,A.PoisonStamina,A.PoisonChakra,A.PoisonChakraR,A.PoisonBones,A.PoisonOrgans,A.PoisonBlood,A.Paralyzing_Stun,A.Death_Poison,A.Poisoned)

				if(findtext("Staff",A.HowItAttacks))
					for(var/mob/M in get_step(src,src.dir))
						if(M.layer!=src.layer||M.Mogu)
							return
				//		M.Check_For_Protection()

						src.StaveHit(M,A.Damage,A.Type,)

				return
/////////////////////////////////////////



	src.Target_Cling()
	spawn()
		var/ZZ=rand(1,3)
		if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
		if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
		if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
	spawn() src.Voice("Attack")
	src.LeftHandDelay=1;src.AttackDelay=1
	spawn(7-src.Swift-src.Quicker_Fist+src.BaikaCharged/3)
		src.LeftHandDelay=0;src.AttackDelay=0
	if(src.Jyuuken)
		flick("AttackJyuuken2",src)
		for(var/obj/Jutsu/Spider/web/A in oview(1))
			del(A)
	else
		flick("Attack2",src)
	if(prob(5)&&src.Swift==0)
		src.PPasives_Add("Basic/Attack_Passives/Swift")
	if(prob(20)&&src.Rush==0)
		src.PPasives_Add("Basic/Attack_Passives/Rush")
	if(prob(20)&&src.Mobile_Fighter==0)
		src.PPasives_Add("Basic/Attack_Passives/Mobile_Fighter")
	if(prob(15)&&src.Punch_Back==0)
		src.PPasives_Add("Basic/Attack_Passives/Punch_Back")
	for(var/obj/A in get_step(src,src.dir))
		if(A.density)
			var/GoWo=1
			var/Damage=src.Physique
			if(src.ChargedChakraForPunch)
				Damage+=src.ChargedChakraForPunch*100
			if(isobj(A,/obj/Jutsu/Elemental/Doton/)||isobj(A,/obj/Jutsu/Elemental/Mokuton/)||isobj(A,/obj/Jutsu/Elemental/Hyouton/))
				GoWo=0
				A:DamageIt(Damage)
				viewers()<<sound('SFX/HitMedium.wav',0)
			if(GoWo)
				viewers()<<sound('SFX/Guard.wav',0)
			for(var/mob/M in get_step(src,src.dir))
				if(A.layer>M.layer)
					return
	for(var/mob/M in get_step(src,src.dir))
		if(M.layer!=src.layer||M.Mogu)
			return
//		M.Check_For_Protection()
		src.Attacking(M,"Hands")
mob/proc/Left_Hand_Throw()
	if(src.KBunshinOn||src.TakenOverBody!="")
		usr=src.controlled
	else
		usr=src
	if(src.icon_state=="swimming"||src.LeftHandDelay||src.AttackDelay)
		return
	if(src.icon_state=="handseal"||src.icon_state=="Katon"||src.icon_state=="Controlling"||src.Mogu||src.Guarding||src.doingG||src.firing&&!src.Mogu)
		return
	if(src.ThrowingWeaponInLeftHand!="")
		if(!src.Mobile_Thrower)
			src.AttackFrozen=1
			spawn(3)
				src.AttackFrozen=0
		src.Target_Cling()
		src.LeftHandDelay=1;src.AttackDelay=1
		spawn(7-src.Swift_Throw)
			src.LeftHandDelay=0;src.AttackDelay=0
		var/ZZ=rand(1,3)
		src.Voice("Attack")
		if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
		if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
		if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
		flick("throwL",src)
		var/obj/Inventory/Throwable_Weapons/BA=src.ThrowingWeaponInLeftHand
		if(BA.Amount<=0)
			src<<"You have no more [BA.OriginalName]'s in your Left Hand!";return

		var/obj/Jutsu/Weapons/A=new();A.Path=BA.Path;A.icon_state=BA.Icon_State_Used;A.Paper=BA.Paper;A.Clay=BA.Clay;A.SeIconstate=BA.SeIconstate;A.Clay_Speed=BA.Clay_Speed
		A.Damage1=BA.Damage1;A.Damage2=BA.Damage2;A.Type=BA.Type;BA.Amount--;BA.Update()
		A.Throwing_Speed=BA.Throwing_Speed-(src.Throwing_Speed/10);A.Critical_Ratio=BA.Critical_Ratio

		A.loc=src.loc;A.dir=src.dir;A.Owner=src;walk(A,src.dir)
		if(BA.Poisoned>0)
			A.Poisoned=BA.Poisoned
			A.PoisonResistance=BA.PoisonResistance;A.PoisonTime=BA.PoisonTime;A.PoisonTimer=BA.PoisonTimer
			A.PoisonHealth=BA.PoisonHealth;A.PoisonStamina=BA.PoisonStamina;A.PoisonChakra=BA.PoisonChakraR
			A.PoisonBones=BA.PoisonBones;A.PoisonOrgans=BA.PoisonOrgans;A.PoisonBlood=BA.PoisonBlood;A.Paralyzing_Stun=BA.Paralyzing_Stun
			A.Death_Poison=BA.Death_Poison

		A.pixel_x=16
		A.pixel_y=16
		if(src.dir==NORTH)
			A.pixel_x=24
		if(prob(5)&&src.Swift_Throw==0)
			src.PPasives_Add("Weapon/Throwing_Passives/Swift_Throw")
		if(prob(5)&&!src.Mobile_Thrower==0)
			src.PPasives_Add("Weapon/Throwing_Passives/Mobile_Thrower")
		if(prob(5)&&!src.Throwing_Speed==0)
			src.PPasives_Add("Weapon/Throwing_Passives/Throwing_Speed")
		if(prob(5)&&!src.Speed_Keep==0)
			src.PPasives_Add("Weapon/Throwing_Passives/Speed_Keep")
mob/proc/Right_Hand_Throw()
	if(src.KBunshinOn||src.TakenOverBody!="")
		src=src.controlled
	else
		src=src
	if(src.icon_state=="swimming"||src.RightHandDelay||src.AttackDelay)
		return
	if(src.icon_state=="handseal"||src.icon_state=="Katon"||src.icon_state=="Controlling"||src.Mogu||src.Guarding||src.doingG||src.firing&&!src.Mogu)
		return
	if(src.ThrowingWeaponInRightHand!="")
		if(!src.Mobile_Thrower)
			src.AttackFrozen=1
			spawn(3)
				src.AttackFrozen=0
		src.Target_Cling()
		src.RightHandDelay=1;src.AttackDelay=1
		spawn(7-src.Swift_Throw)
			src.RightHandDelay=0;src.AttackDelay=0
		var/ZZ=rand(1,3)
		src.Voice("Attack")
		if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
		if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
		if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
		flick("throwR",src)
		var/obj/Inventory/Throwable_Weapons/BA=src.ThrowingWeaponInRightHand
		if(BA.Amount<=0)
			src<<"You have no more [BA.OriginalName]'s in your Right Hand!";return


		var/obj/Jutsu/Weapons/A=new();A.Path=BA.Path;A.icon_state=BA.Icon_State_Used;A.SeIconstate=BA.SeIconstate;A.Paper=BA.Paper;A.Clay=BA.Clay;A.Clay_Speed=BA.Clay_Speed
		A.Damage1=BA.Damage1;A.Damage2=BA.Damage2;A.Type=BA.Type;BA.Amount--;BA.Update()
		A.Throwing_Speed=BA.Throwing_Speed;A.Critical_Ratio=BA.Critical_Ratio
		if(BA.Poisoned>0)
			A.Poisoned=BA.Poisoned
			A.PoisonResistance=BA.PoisonResistance;A.PoisonTime=BA.PoisonTime;A.PoisonTimer=BA.PoisonTimer
			A.PoisonHealth=BA.PoisonHealth;A.PoisonStamina=BA.PoisonStamina;A.PoisonChakra=BA.PoisonChakraR
			A.PoisonBones=BA.PoisonBones;A.PoisonOrgans=BA.PoisonOrgans;A.PoisonBlood=BA.PoisonBlood;A.Paralyzing_Stun=BA.Paralyzing_Stun
			A.Death_Poison=BA.Death_Poison
		A.loc=src.loc;A.dir=src.dir;A.Owner=src;walk(A,src.dir,A.Throwing_Speed-(src.Throwing_Speed/10))


		A.pixel_x=16
		A.pixel_y=16
		if(src.dir==NORTH)
			A.pixel_x=24

		if(prob(5)&&src.Swift_Throw==0)
			src.PPasives_Add("Weapon/Throwing_Passives/Swift_Throw")
		if(prob(5)&&!src.Mobile_Thrower==0)
			src.PPasives_Add("Weapon/Throwing_Passives/Mobile_Thrower")
		if(prob(5)&&!src.Throwing_Speed==0)
			src.PPasives_Add("Weapon/Throwing_Passives/Throwing_Speed")
		if(prob(5)&&!src.Speed_Keep==0)
			src.PPasives_Add("Weapon/Throwing_Passives/Speed_Keep")


mob/proc/Right_Hand_Attack()
	if(src.KBunshinOn||src.TakenOverBody!="")
		src=src.controlled
	else
		src=src
	if(src.icon_state=="swimming"||src.RightHandDelay||src.AttackDelay)
		return
	if(src.icon_state=="handseal"||src.icon_state=="Katon"||src.icon_state=="Controlling"||src.Mogu||src.Guarding||src.doingG||src.firing&&!src.Mogu)
		return
	if(!src.Mobile_Fighter)
		src.AttackFrozen=1
		spawn(3)
			src.AttackFrozen=0



//Weapon Sequence Here
	if(src.RightHandSheathe)
		var/obj/Inventory/Weapons/A=src.WeaponInRightHand
		src.Target_Cling()
		if(!findtext("Bow",A.HowItAttacks))
			spawn()
				var/ZZ=rand(1,3)
				if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
				if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
				if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
			spawn() src.Voice("Attack")
		if(A.HowItAttacks!="Bubble Blows")
			if(A.Effect=="Samahade")
				if(src.Samahade_Chakra_Hunger)
					for(var/mob/M in oview(src.Samahade_Absorbtion+1))
						var/loal=rand(50,235)
						M.Chakra-=loal
						src.SamahadeAbsorbedChakra+=loal
						if(M.Clone&&!M.client)
							M:CallEffect()
						if(M.Kaiten)
							M<<"The chakra for the rotation has been drained?";M.Kaiten=0
			if(findtext("Bow",A.HowItAttacks))
				src.icon_state="BowHold"
				src<<sound('SFX/BowPull.wav',0,0,0)
				src<<"You prepare your Bow. (As you hold A down, it'll increase in damage.) (Use either A or S to shoot Arrows equiped to said Throwing Weapon Slots, press Q/W to sheathe it.)"
				while(src.icon_state=="BowHold")
					if(src.ArrowCharge<A.Damage)
						src.ArrowCharge+=A.Weapon_Delay
					sleep(5)
				return
			if(findtext("Slash",A.HowItAttacks)||findtext("Staff",A.HowItAttacks))
				src.RightHandDelay=1;src.AttackDelay=1
				if(A.Handed==2)
					src.LeftHandDelay=1
				spawn(A.Weapon_Delay-src.Swift_Slash)
					src.RightHandDelay=0;src.AttackDelay=0
					if(A.Handed==2)
						src.LeftHandDelay=0
				if(A.Handed==2)
					flick("Two-HandedSlash1",src)
				else
					flick("One-HandedSlash1",src)
				if(prob(5)&&A.HowItAttacks=="Slash"&&A.SizeRating==2)
					src.PPasives_Add("Weapon/Kenjutsu_Passives/Kenjutsu")
				if(prob(5)&&A.HowItAttacks=="Slash2")
					src.PPasives_Add("Weapon/Kusarigamajutsu_Passives/Kusarigamajutsu")
				if(prob(5)&&A.HowItAttacks=="Staff")
					src.PPasives_Add("Weapon/Bojutsu_Passives/Bojutsu")
				if(prob(5)&&!src.Swift_Slash)
					src.PPasives_Add("Weapon/Kenjutsu_Passives/Swift_Slash")

				if(findtext("Slash",A.HowItAttacks)||A.Effect=="Blade")
					src.Deflection++;spawn(2+src.DeflectionZ)
						src.Deflection--
				if(findtext("Slash",A.HowItAttacks))
					for(var/obj/As in get_step(src,src.dir))
						if(As.density)
							if(!src.Zantetsu)
								spawn() viewers()<<sound('SwordClash.wav',0)
								spawn() AttackEfx4(As.x,As.y,As.z,As.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
								return
							var/GoWo=1
							if(isobj(As,/obj/Jutsu/Elemental/Doton/))
								GoWo=1
								var/obj/Jutsu/Elemental/Doton/C=A
								C.DamageIt((A.Damage+1)*(A.SizeRating+1)*(A.CriticalChance+1)*(A.Handed+1)*(src.Forcive_Slash+1)*(rand(2,8)))
							if(isobj(As,/obj/Jutsu/Elemental/Mokuton/))
								GoWo=1
								var/obj/Jutsu/Elemental/Mokuton/C=A
								C.DamageIt((A.Damage+1)*(A.SizeRating+1)*(A.CriticalChance+1)*(A.Handed+1)*(src.Forcive_Slash+1)*(rand(2,8)))
							if(isobj(As,/obj/Jutsu/Elemental/Hyouton/))
								GoWo=1
								var/obj/Jutsu/Elemental/Hyouton/C=A
								C.DamageIt((A.Damage+1)*(A.SizeRating+1)*(A.CriticalChance+1)*(A.Handed+1)*(src.Forcive_Slash+1)*(rand(2,8)))
							if(GoWo)
								spawn() viewers()<<sound('SwordClash.wav',0)
								spawn() AttackEfx4(As.x,As.y,As.z,As.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
							for(var/mob/M in get_step(src,src.dir))
								if(A.layer>M.layer)
									return
					for(var/mob/M in get_step(src,src.dir))
						if(M.layer!=src.layer||M.Mogu)
							return
				//		M.Check_For_Protection()


						src.Blade_Attacking(M,A.Damage,A.Type,A.SizeRating,A.CriticalChance,A.StunChance,A.Effect,A.Handed,A.PoisonResistance,A.PoisonTime,A.PoisonTimer,A.PoisonHealth,A.PoisonStamina,A.PoisonChakra,A.PoisonChakraR,A.PoisonBones,A.PoisonOrgans,A.PoisonBlood,A.Paralyzing_Stun,A.Death_Poison,A.Poisoned)
						if(src.Kaguya_Dance=="Camellia"&&src.Furry_Strike)
							if(!src.LeftHandSheathe&&src.RightHandSheathe||src.LeftHandSheathe&&!src.RightHandSheathe)
								if(prob(10))
									src.Blade_Attacking(M,A.Damage,A.Type,A.SizeRating,A.CriticalChance,A.StunChance,A.Effect,A.Handed,A.PoisonResistance,A.PoisonTime,A.PoisonTimer,A.PoisonHealth,A.PoisonStamina,A.PoisonChakra,A.PoisonChakraR,A.PoisonBones,A.PoisonOrgans,A.PoisonBlood,A.Paralyzing_Stun,A.Death_Poison,A.Poisoned)

				if(findtext("Staff",A.HowItAttacks))
					for(var/mob/M in get_step(src,src.dir))
						if(M.layer!=src.layer||M.Mogu)
							return
				//		M.Check_For_Protection()
						src.StaveHit(M,A.Damage,A.Type)
				return

	src.Target_Cling()
	spawn()
		var/ZZ=rand(1,3)
		if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
		if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
		if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
	spawn() src.Voice("Attack")
	src.RightHandDelay=1;src.AttackDelay=1
	spawn(7-src.Swift-src.Quicker_Fist+src.BaikaCharged/3)
		src.RightHandDelay=0;src.AttackDelay=0
	if(src.Jyuuken)
		flick("AttackJyuuken",src)
		for(var/obj/Jutsu/Spider/web/A in oview(1))
			del(A)
	else
		flick("Attack1",src)
	if(prob(5)&&src.Swift==0)
		src.PPasives_Add("Basic/Attack_Passives/Swift")
	if(prob(20)&&src.Rush==0)
		src.PPasives_Add("Basic/Attack_Passives/Rush")
	if(prob(20)&&src.Mobile_Fighter==0)
		src.PPasives_Add("Basic/Attack_Passives/Mobile_Fighter")
	if(prob(15)&&src.Punch_Back==0)
		src.PPasives_Add("Basic/Attack_Passives/Punch_Back")
	for(var/obj/A in get_step(src,src.dir))
		if(A.density)
			var/GoWo=1
			var/Damage=src.Physique
			if(src.ChargedChakraForPunch)
				Damage+=src.ChargedChakraForPunch*100
			if(isobj(A,/obj/Jutsu/Elemental/Doton/)||isobj(A,/obj/Jutsu/Elemental/Mokuton/)||isobj(A,/obj/Jutsu/Elemental/Hyouton/))
				GoWo=0
				A:DamageIt(Damage)
				viewers()<<sound('SFX/HitMedium.wav',0)
			if(GoWo)
				viewers()<<sound('SFX/Guard.wav',0)
			for(var/mob/M in get_step(src,src.dir))
				if(A.layer>M.layer)
					return
	for(var/mob/M in get_step(src,src.dir))
		if(M.layer!=src.layer||M.Mogu)
			return
//		M.Check_For_Protection()
		src.Attacking(M,"Hands")
		return



mob/proc/Kick(Effect="")
	if(src.KBunshinOn||src.TakenOverBody!="")
		src=src.controlled
	else
		src=src
	if(src.icon_state=="BowHold"||src.FrozenBind=="Spider Web")
		return
	if(src.icon_state=="swimming"||src.KickDelay||src.AttackDelay)
		return
	if(src.icon_state=="handseal"||src.icon_state=="Katon"||src.icon_state=="Controlling"||src.Mogu||src.Guarding||src.doingG||src.firing&&!src.Mogu)
		return
	src.Target_Cling()
	src.KickDelay=1;src.AttackDelay=1
	if(!src.Mobile_Fighter)
		src.AttackFrozen=1
		spawn(4)
			src.AttackFrozen=0
	spawn(9-src.Swift-src.Quicker_Leg)
		src.KickDelay=0;src.AttackDelay=0
	var/ZZ=rand(1,3)
	src.Voice("Attack")
	if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
	if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
	if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
	flick("Attack",src)
	if(Effect=="Fireball Kick")
		var/obj/Jutsu/Elemental/Katon/katonG/F=new(src);F.loc=src.loc;F.Owner=src;F.dir=src.dir;F.Capacity=src.Capacity;F.dir=src.dir;walk(F,F.dir)
	if(Effect=="Flameline Flick")
		var/Distance=3
		for(var/turf/T in range(Distance,src))
			if(src.dir==NORTH||src.dir==SOUTH)
				if(T.y==src.y)
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/A=new();A.name="[src]";A.Owner=src;A.Capacity=src.Capacity*2;A.JutsuLevel=src.Capacity;A.loc=T;A.dir=src.dir;walk(A,src.dir)
			if(src.dir==WEST||src.dir==EAST)
				if(T.x==src.x)
					var/obj/Jutsu/Elemental/Katon/Goukakyuu/A=new();A.name="[src]";A.Owner=src;A.Capacity=src.Capacity*2;A.JutsuLevel=src.Capacity;A.loc=T;A.dir=src.dir;walk(A,src.dir)

	if(Effect=="Ring Of Fire")
		var/obj/Jutsu/Elemental/Katon/katonG/F=new(src);F.icon_state="Fire Ring";F.loc=src.loc;F.Owner=src;F.dir=src.dir;F.Capacity=src.Capacity;F.dir=src.dir;walk(F,F.dir)

	if(prob(5)&&src.Swift==0)
		src.PPasives_Add("Basic/Attack_Passives/Swift")
	if(prob(20)&&src.Rush==0)
		src.PPasives_Add("Basic/Attack_Passives/Rush")
	if(prob(20)&&src.Mobile_Fighter==0)
		src.PPasives_Add("Basic/Attack_Passives/Mobile_Fighter")
	if(prob(15)&&src.Punch_Back==0)
		src.PPasives_Add("Basic/Attack_Passives/Punch_Back")
	if(prob(20)&&src.Followthrough==0)
		src.PPasives_Add("Basic/Attack_Passives/Followthrough")
	for(var/obj/A in get_step(src,src.dir))
		if(A.density)
			var/GoWo=1
			var/Damage=src.Physique
			if(src.ChargedChakraForKick)
				Damage+=src.ChargedChakraForKick*5
			if(isobj(A,/obj/Jutsu/Elemental/Doton/)||isobj(A,/obj/Jutsu/Elemental/Mokuton/)||isobj(A,/obj/Jutsu/Elemental/Hyouton/))
				GoWo=0
				A:DamageIt(Damage)
				viewers()<<sound('SFX/HitMedium.wav',0)
			if(GoWo)
				viewers()<<sound('SFX/Guard.wav',0)
			for(var/mob/M in get_step(src,src.dir))
				if(A.layer>M.layer)
					return
	for(var/mob/M in get_step(src,src.dir))
		if(M.layer!=src.layer||M.Mogu)
			return
//		M.Check_For_Protection()
		src.Attacking(M,"Kick",Effect)



mob/var/tmp/RushLimitz=0
mob/var/tmp/BuffetGain=0
mob/proc/Hoshigaki_Skin_Rip(mob/M)
	if(src.Sharp_Skin)
		if(prob(25))
			spawn()src.Bloody()
			M.Vitality-=10

//////////
mob/proc
	Attacking(mob/M,Fist="Hands",Effect,Bonus_Damage,Potential_Pushback,Pushback)
//Calculations
		if(src.Chidorion&&Fist=="Hands"||src.Raikirion&&Fist=="Hands")
			if(!M)
				return
			var/damage=src.ChidoriD+src.Capacity
			if(M.sphere)
				view() << "<i><font size = 2>[src] has pierced through [M]'s defence!</font></i>"
				M.Frozen2=0;M.firing=0;M.sphere=0;M.usingS=0
				M.overlays -= /obj/Jutsu/Sand/Sphere
			if(M.RaiArmor)
				src<<output("[M] absorbs the shock!","Attack");M<<output("[M] absorbs the shock!","Attack");src.overlays-='Icons/Jutsu/Chidori.dmi';src.ChidoriD=0;src.Chidorion=0;src.Raikirion=0;return
			if(src.Chidorion)
				if(damage>1200)
					damage=1200
			if(src.Raikirion)
				if(damage>1500)
					damage=1500
			view()<<"<i><font size = 2>[src] hit [M] with their Chidori for [damage] damage!</font></i>"
			M.DamageProc(damage,"Health",src)
			M.Bloody();viewers()<<sound('SFX/Slice.wav',0)
			if(damage>=1200&&!M.knockedout&&prob(25))
				M.Bloody();M.Bloody();M.Bloody();M.Bloody();M.Bloody()
			src.overlays-='Icons/Jutsu/Chidori.dmi'
			src.ChidoriD=0;damage=0
			src.Chidorion=0;src.Raikirion=0;src.firing=0
		if(src.Rasenganon&&Fist=="Hands")
			if(!M)
				return
			var/damage=src.RasenganD*rand((src.Capacity+src.Control),round((src.Capacity+src.Control)*1.4))
			src.Rasenganon=0
			if(M.sphere)
				view() << "<i><font size = 2>[src] has pierced through [M]'s defence!</font></i>"
				M.Frozen2=0;M.firing=0;M.sphere=0;M.usingS=0
				M.overlays -= /obj/Jutsu/Sand/Sphere
			damage=(damage/M.Endurance)
			if(damage>5000)
				damage=5000
			if(src.RasenganType==0.5||src.RasenganType==1.5)
				damage=damage*2
			view() << "<i><font size = 2>[src] hit [M] with their Rasengan for [damage] damage!</font></i>"
			M.dir=src.dir
			if(src.RasenganType==0)
				var/image/I = image('Icons/Jutsu/Rasengan.dmi',M,"overlay")
				for(var/mob/P in range(10,M))
					P << I
					spawn(25) del(I)
			if(src.RasenganType==1)
				M.DamageProc(200+src.Capacity,"Health",src)
				M.Status="Burn"
				M.StatusEffected=rand(30,60)
				var/image/I = image('Icons/Jutsu/KatonRasengan.dmi',M,"overlay")
				for(var/mob/P in range(10,M))
					P << I
					spawn(25) del(I)
			M.Stun=0
			spawn() M.DamageProc(damage/100,"Stamina",src)
			spawn() M.DamageProc(damage/100,"Stamina",src)
			spawn() M.DamageProc(damage/100,"Stamina",src)
			spawn() M.DamageProc(damage/100,"Stamina",src)
			M.Sprinting=1
			M.icon_state = "rasenganhit";M.HitBack(rand(10,20),src.dir)
			src.overlays-='Icons/Jutsu/Rasengan.dmi'
			src.overlays-='Icons/Jutsu/KatonRasengan.dmi'
			M.DamageProc(damage,"Stamina",src)
			damage=0
			src.Rasenganon=0;src.firing=0
			spawn(25)
				var/random=rand(1,5)
				if(random<=2)
					viewers(M)<<"The rasengan did extensive damage to [M]!"
					M.deathcount++
					damage=rand(300,500)
					M.DamageProc(damage,"Health",src)
					damage=0
			src.RasenganD=0
		else
			var/YourPhysique=src.Physique
			YourPhysique=YourPhysique*100
			var/Damage=YourPhysique/M.Endurance
	//Muscles added here
	//		var/Muscles=src.Muscle
	//		Muscles=Muscles*0.01
	//		Damage=Damage*Muscles
			var/RandomModifier=rand(80,120)
			RandomModifier=RandomModifier*0.01
			Damage=Damage*RandomModifier

			Damage+=Bonus_Damage
			if(src.ChargedChakraForPunch&&Fist=="Hands")
				Damage+=src.ChargedChakraForPunch*1.5
			if(src.ChargedChakraForKick&&Fist=="Kick")
				Damage+=src.ChargedChakraForKick*1.5
			if(src.Sharingan_Activated||src.Mangekyo_Activated)
				if(src.Sharingan_Taijutsu)
					Damage+=Damage*0.25
			if(src.BaikaCharged>0)
				Damage=Damage*src.BaikaCharged
			if(src.RushLimitz<src.Rush)
				Damage=Damage+(Damage*(0.25+src.RushLimitz*0.01))
	/////////////
			for(var/mob/Sand/SunaNoTate/A in M.loc)
				viewers()<<sound('SFX/Guard.wav',0)
				if(prob(1))
					del(M)
				else
					return
			if(src.scalpel&&Fist=="Hands")
				var/dramage=0.1
				dramage+=(src.Chakra_Scalpel_Precision*0.1)

				viewers()<<sound('SFX/Slice.wav',0)

				M.DamageProc(dramage,"Health",src)

				if(src.Scalpel_Bone&&prob(20))
					M.Hit_Vitals("Bone",3)
				if(src.Scalpel_Wound)
					spawn() M.Bloody();M.Bloody()
				else
					if(prob(5))
						spawn() M.Bloody()


			if(src.Jyuuken&&Fist!="Kick"||src.Chakra_Point_Kick)
				if(M.JC>0)
					viewers()<<sound('SFX/JyukenClash.wav',0)
					M.dir=get_dir(M,src);var/a=pick("AttackJyuuken","AttackJyuuken2");flick(a,M)
					spawn() AttackEfx3(M.x,M.y,M.z,M.dir)
					M.JC--
					return
			if(M.NenkinOn||M.FrozenBind=="DoBind"||M.intank)
				viewers()<<sound('SFX/Guard.wav',0);return
			if(M.Kaiten)
				src<<output("[M]'s rotation shot you back!","Attack");M<<output("Your rotation shot [src] back!","Attack");step(M,src.dir);sleep(1);step(M,src.dir);src.DamageProc(rand(1,Damage),"Health",M);M.RushLimitz=0
				if(M.Buffet>=1)
					M.BuffetGain+=1
				return
			if(M.Auto_Protection&&M.Guarding&&M.Sand_On_Body>0||M.Being_Protected&&M.Sand_On_Body>0)
				src<<output("The sand blocks your attack!","Attack")
				viewers()<<sound('SFX/Guard.wav',0)
				usr.overlays-='Sshushin.dmi';usr.overlays+='Sshushin.dmi'
				spawn(6)
					usr.overlays-='Sshushin.dmi'
				M.Sand_On_Body-=rand(5,10)
				src.Sand_On_Body+=rand(5,10)
				return

			if(M.ingat)
				src<<output("[M]'s spiral shot you back!","Attack");M<<output("Your spiral shot [src] back!","Attack");step(M,src.dir);sleep(1);step(M,src.dir);src.DamageProc((src.Max_Vitality*0.01),"Health",M);M.RushLimitz=0
			else
				if(src.ManBeastClaws&&Fist=="Hands")
					src<<"You slash [M] with your claws!"
					M.Hoshigaki_Skin_Rip(src)
					if(Damage>50)
						Damage=50
					M<<output("[src] slashes you with their claws!","Attack")
					if(prob((src.Focus+1)/(M.Buff+1))*10)
						src<<output("Critical Hit!","Attack")
						M<<output("You were critically hit!","Attack");spawn()M.Bloody()
						M.DamageProc(Damage,"Health",src)
					viewers()<<sound('SFX/Slice.wav',0)
					src<<output("You slash [M]!","Attack")
					if(prob(50)&&M)
						spawn()M.Bloody()
					M.DamageProc(Damage,"Health",src)
					M.RushLimitz=0
					src.RushLimitz++
					if(M.Buffet>=1)
						M.BuffetGain+=1
					return
				else
					if(Fist=="Hands"&&src.Sensitive_Touch)
						Damage=Damage/2
					spawn()
						if(M&&!M.Guarding)
							if(src.Jyuuken&&Fist!="Kick"||src.Chakra_Point_Kick)
								spawn()JyuukenEfx(M.x,M.y,M.z)
							else
								spawn()AttackEfx(M.x,M.y,M.z)
					if(M.Stun>10)
						M.Stun=10
					M.Hoshigaki_Skin_Rip(src)
					if(M.Guarding)
						viewers()<<sound('SFX/Guard.wav',0)
					else
						if(Fist=="Hands")
							if(src.Sound_Fist&&prob(25))
								Damage=Damage*2
						if(Fist=="Kick")
							if(src.Sound_Leg&&prob(50))
								Damage=Damage*2
							if(Effect=="Flame Kick")
								if(src.Suicidal_Flame_Kick)
									var/obj/Jutsu/Explosion/KK=new();KK.loc=M.loc;KK.Owner=src
								else
									var/obj/Jutsu/Elemental/Katon/Goukakyuu/KK=new();KK.loc=M.loc;KK.Capacity=src.Capacity*0.5;KK.Owner=src;KK.icon_state="5";KK.JutsuLevel=src.Capacity/4

						if(Damage<25)
							viewers()<<sound('SFX/HitWeak.wav',0)
						if(Damage>=25&&Damage<100)
							viewers()<<sound('SFX/HitMedium.wav',0)
						if(Damage>=100)
							viewers()<<sound('SFX/HitStrong.wav',0)

					if(src.Jyuuken&&Fist!="Kick"||src.Chakra_Point_Kick)
						if(src.Gentle_Fist_Retalliate)
							src.JC++
						Damage=Damage/10
					if(src.RaiArmor)
						if(src.Potency_Shock>0)
							Damage=Damage+(Damage*(src.Potency_Shock/5))
						if(src.Vibrative_Strike)
							Damage=Damage*2
					if(Fist=="Hands"&&src.Razor_Hand||Fist=="Kick"&&src.Razor_Feet)
						M.DamageProc(25,"Health",src)
						spawn() M.Bloody()
						spawn() M.Bloody()

					else
						M.DamageProc(Damage,"Stamina",src)
						M<<output("[src] hit you for [Damage] Damage!","Attack")
						src<<output("[M] has been hit for [Damage] Damage!","Attack")

						if(src.Bone_Breaking_Attacks)
							var/UltimateProb=5+(src.Bone_Breaking_Attack_Level_Two)+(src.Bone_Breaking_Attack_Level_Three)+(src.Bone_Breaking_Attack_Level_Four)+(src.Bone_Breaking_Attack_Level_Five+2)
							if(prob(UltimateProb))
								var/Damaffge=1+(src.Bone_Crushing_Attacks)+(src.Bone_Crushing_Attack_Level_Two)+(src.Bone_Crushing_Attack_Level_Three)+(src.Bone_Crushing_Attack_Level_Four)+(src.Bone_Crushing_Attack_Level_Five)
								M.Hit_Vitals("Bones",Damaffge)

					if(istype(src,/mob/Puppet/Hawk/))
						var/mob/Puppet/Hawk/A=src
						if(A.SpikedHands)
							M.DamageProc(rand(50,100),"Health",src)
							spawn()M.Bloody()
					if(istype(src,/mob/Puppet/Talon/))
						var/mob/Puppet/Talon/A=src
						if(A.SpikedHands)
							M.DamageProc(rand(50,100),"Health",src)
							spawn()M.Bloody()

					if(M.RaiArmor||M.InfernoBody)
						src.DamageProc(200,"Health",M);src.HitBack(1,(src.dir-4))
						if(M&&M.RaiArmor)
							if(prob((M.Paralyzation)+50-(src.DeStatic)))
								src.Shock_Effect()
					if(src&&src.RaiArmor==2)
						if(M&&!M.RaiArmor&&src.Vibrative_Strike)
							M.DamageProc(rand(25,40),"Health",src)
							if(prob((M.Paralyzation)+50-(src.DeStatic)))
								src.Shock_Effect()
							if(!M){return}
							spawn() M.Bloody()
							spawn() M.Bloody()


					src.RushLimitz+=1
					if(src.RushLimitz>=src.Rush)
						src.RushLimitz=0

				var/HitBack=0
				HitBack=round(Damage/100)
				if(Potential_Pushback==-1)
					HitBack=0
				if(prob(Potential_Pushback))
					HitBack=Pushback
				if(Fist=="Hands"&&src.Pressure_Hand||Fist=="Kick"&&src.Pressure_Feet)
					HitBack=5

				if(HitBack>0&&HitBack<5)
					spawn() M.HitBack(HitBack,src.dir)
				if(Damage>500||src.GateIn=="View"||src.GateIn=="Limit"||src.BubunBaika)
					spawn()BangAttackEfx(M.x,M.y,M.z)
					M.Stun=0
					spawn() M.HitBack(5,src.dir)

				M.RushLimitz=0
				if(M.Buffet>=1)
					M.BuffetGain+=1

				spawn()
					if(src.Punch_Back)
						if(prob(20))
							step(M,src.dir)
							if(src.Followthrough)
								step(src,src.dir)

				if(Fist=="Kick"&&Effect=="Heat Kick"||Fist=="Hands"&&src.Fire_Hand)
					M.Status="Burn"
					M.StatusEffected=rand(30,60)
				if(Fist=="Kick"&&Effect=="Ifrit Foot")
					spawn(50)
						if(src)
							for(var/turf/T in oview(4,M))
								var/obj/Jutsu/Elemental/Katon/Goukakyuu/K=new();K.loc=T;K.Capacity=src.Capacity;K.Owner=src.Owner



				spawn(100)
					if(src.Jyuuken&&Fist!="Kick"||src.Chakra_Point_Kick)
						if(M&&!M.knockedout)
							if(src.Tenketsu_Memory||src.bya)
								if(prob(10+src.Tenketsu_Accuracy))
									var/ChakraBonusLoss=src.Chakra_Percision*10
									M.Chakra-=M.Max_Chakra*0.03+ChakraBonusLoss
									M.Vitality-=M.Max_Vitality*pick(0.001*(src.Tenketsu_Accuracy/10),0.001*src.Tenketsu_Accuracy)
									if(prob(src.Tenketsu_Accuracy*2)&&M)
										M.Vitality-=M.Max_Vitality*0.06;spawn()M.Bloody();spawn()M.Bloody()
	Blade_Attacking(mob/M,Damage,Type,SizeRating,CriticalChance,StunChance,Effect,HandedSword,Resistance,Time,Timer,Health,Stamina,Chakra,ChakraR,Bones,Organs,Bloods,Stun,Death_Poison,Poisoned=0)
//Returns
		for(var/mob/Sand/SunaNoTate/A in M.loc)
			viewers()<<sound('SFX/Guard.wav',0)
			if(prob(1))
				del(M)
			else
				return
		if(M.NenkinOn||M.intank)
			viewers()<<sound('SFX/SwordClash.wav',0)
			spawn() AttackEfx4(M.x,M.y,M.z,M.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
			return
		if(M.Auto_Protection&&M.Guarding&&M.Sand_On_Body>0||M.Being_Protected&&M.Sand_On_Body>0)
			src<<output("The sand blocks your attack!","Attack")
			viewers()<<sound('SFX/Guard.wav',0)
			usr.overlays-='Sshushin.dmi';usr.overlays+='Sshushin.dmi'
			spawn(6)
				usr.overlays-='Sshushin.dmi'
			M.Sand_On_Body-=rand(5,10)
			src.Sand_On_Body+=rand(5,10)
			return
		if(M.sphere||M.FrozenBind=="DoBind")
			viewers()<<sound('SFX/Guard.wav',0);return
		if(M.Kaiten)
			src<<"[M]'s rotation shot you back!";M<<"Your rotation shot [src] back!"
			step(src,M.dir);sleep(1);step(src,M.dir)
			src.DamageProc(rand(1,Damage*20),"Health",M)
			return
		if(M.ingat)
			src<<"[M]'s spiral shot you back!";M<<"Your spiral shot [src] back!"
			step(src,M.dir);sleep(1);step(src,M.dir)
			src.DamageProc(src.Max_Vitality*0.01,"Health",M)
			return
		if(M.Bone_Spikes)
			viewers(M,7)<<sound('SwordClash.wav',0)
			spawn() AttackEfx4(M.x,M.y,M.z,M.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
			return
//Deflection
		if(M.Deflection||M.Quick_Deflect&&prob(30))
			var/PerformDeflection=1
			if(src.Kaguya_Dance=="Camellia"&&src.Deflection_Break)
				if(!src.LeftHandSheathe&&src.RightHandSheathe||src.LeftHandSheathe&&!src.RightHandSheathe)
					var/Nevermind=0
					for(var/obj/Inventory/Weapons/Ar in src.WeaponInLeftHand)
						if(Ar.SizeRating<3)
							Nevermind=1
					if(!Nevermind)
						PerformDeflection=0
						M<<output("Your deflection was slashed past?!","Attack");src<<output("You slash past the opponent's deflection!","Attack");viewers()<<sound('SwordClash.wav',0);M.Deflection=0;src.Deflection=0
						spawn() AttackEfx4(M.x,M.y,M.z,M.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
			if(SizeRating==3&&!M.Size_VS_Quality)
				for(var/obj/Inventory/Weapons/Ar in src.WeaponInLeftHand)
					if(Ar.SizeRating>2)
						PerformDeflection=1
			if(PerformDeflection)
				M.Deflection=0;src.Deflection=0
				M<<output("Your weapons deflect each other!","Attack");src<<output("Your weapons deflect each other!","Attack");viewers()<<sound('SwordClash.wav',0);M.Deflection=0;src.Deflection=0
				spawn() AttackEfx4(M.x,M.y,M.z,M.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
				return
		var/ArmorAddUpForM=0
		if(SizeRating!=3)
			for(var/obj/Inventory/Gear/A in M.contents)
				if(A.Equipped)
					ArmorAddUpForM+=A.ArmorAddOn

			if(src.Kaguya_Dance=="Camellia"&&src.Leave_No_Defense)
				if(!src.LeftHandSheathe&&src.RightHandSheathe||src.LeftHandSheathe&&!src.RightHandSheathe)
					ArmorAddUpForM-=10
			if(src.Sharingan_Activated||src.Mangekyo_Activated)
				if(src.Sharingan_Swordplay)
					ArmorAddUpForM-=15
		if(SizeRating==3)
			ArmorAddUpForM=0
		if(Effect=="Armor Cutter")
			ArmorAddUpForM=0
		if(prob(ArmorAddUpForM-(src.Armor_Cut_Through*20)))
			viewers()<<sound('SFX/SwordClash.wav',0)
			spawn() AttackEfx4(M.x,M.y,M.z,M.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
			return
///////////////////////////////////////////
		else
//Before Effects
			if(Effect=="Electric Boost")
				Damage=Damage*2
				CriticalChance=CriticalChance*2
				StunChance=StunChance*2
			if(src.Sharingan_Activated||src.Mangekyo_Activated)
				if(src.Sharingan_Samurai)
					if(CriticalChance<=0)
						CriticalChance=10
					else
						CriticalChance=CriticalChance*2
///////////////////////////////////////////////////////

			var/Xaa=src.BuffetGain*0.01            //Reflex Bonus Damage + Bonus Damage for Yotsuki Passive
			Damage=Damage*0.01                      // Percentile Damage Var of the Weapon
			var/damage=M.Max_Vitality*(Damage+Xaa) //Add that into one percentile and find the amount of health to take.
			var/s=damage*(src.Forcive_Slash*0.01)

			damage+=s
	//		if(damage>M.Max_Vitality*Damage)
	//			damage=M.Max_Vitality*Damage
			if(SizeRating==3)
				damage=src.Physique/M.Physique+Damage
				//damage=damage*0.01
				damage=damage*0.01
				damage=M.Max_Vitality*damage
			if(damage>M.Max_Vitality*(Damage+Damage))
				damage=M.Max_Vitality*(Damage+Damage)
			damage=(damage*(src.BuffetGain*0.1))+damage
	//		if(src.LightningBreakerStyle&&SizeRating==1&&HandedSword=="One")
	//			damage=damage*((rand(11,22))/10)
			damage=damage/3
			M<<output("[src] slashes you!","Attack")
			src<<output("You slash [M]!","Attack")
			viewers()<<sound('SFX/Slice.wav',0)

			if(Poisoned>0)
				M.PoisonAdd(src,Resistance,Time,Timer,Health,Stamina,Chakra,ChakraR,Bones,Organs,Bloods,Stun,Death_Poison)



			if(prob(StunChance))
				M.Stun+=rand(5,10)

//After Effects
			if(Effect=="Blood Refill")
				if(M.Blood<M.Max_Blood)
					var/dd=M.Max_Blood-M.Blood
					var/percentiles=dd*0.01
					M.Vitality-=M.Max_Vitality*percentiles
					M<<"You feel your body giving everything it has to replenish your Blood."
					M.Blood=M.Max_Blood


			if(Effect=="Daze")
				if(prob(15))
					var/randz=rand(1,4)
					if(randz==1) M.client:dir=NORTH
					if(randz==2) M.client:dir=SOUTH
					if(randz==3) M.client:dir=WEST
					if(randz==4) M.client:dir=EAST
					spawn(50)
						M.client:dir=NORTH
			if(Type=="Chakra")
				M.Chakra-=rand(50,150)
///////////////////////////////////////////////////////

			if(M.RaiArmor)
				if(!src.RaiArmor)
					src.Shock_Effect()
				else
					if(prob((M.Paralyzation)+50-(src.DeStatic)))
						src.Shock_Effect()


			src.BuffetGain=0
			if(prob((src.Focus+CriticalChance)/(M.Buff+1))*10)
				if(CriticalChance>0)
					src<<output("Critical Hit!","Attack");M<<output("You were critically hit!","Attack")
					if(src.Bone_Cut)
						M.Hit_Vitals("Bone",rand(1,2))
				spawn()M.Bloody();M.DamageProc(damage,"Health",src)

			spawn() M.DamageProc(damage,"Health",src)
			spawn()M.Bloody()
			if(SizeRating==3)
				spawn() M.DamageProc(damage,"Stamina",src)
			if(M)
				M.RushLimitz=0;M.BuffetGain+=1
			return
mob/proc
	StaveHit(mob/M,Damage,Type,Effect)
		var/A=src.Physique*rand(175,285)
		var/damage=A
//		var/RushLimit = round(src.Rush/3)
//		var/DamagePlus=rand(50,80)
		damage=damage/(M.Endurance+1)
	//	if(damage>Cap)
//			damage=Cap
		if(src.BaikaCharged)
			Damage=Damage*src.BaikaCharged
		if(M.sphere||M.FrozenBind=="DoBind"||M.intank||M.NenkinOn)
			viewers()<<sound('SFX/Guard.wav',0);return
		if(M.Kaiten)
			src<<"[M]'s rotation shot you back!";M<<"Your rotation shot [src] back!"
			step(src,M.dir);sleep(1);step(src,M.dir)
			src.DamageProc(rand(1,damage),"Health",M)
			return
		if(M.ingat)
			src<<"[M]'s spiral shot you back!";M<<"Your spiral shot [src] back!"
			step(src,M.dir);sleep(1);step(src,M.dir)
			src.DamageProc(src.Max_Vitality*0.01,"Health",M)
			return
		else
			if(M.Bone_Spikes)
				viewers(M,7)<<sound('SwordClash.wav',0)
				spawn() AttackEfx4(M.x,M.y,M.z,M.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
				return
			M<<output("[src] hits you with the Staff!","Attack")
			if(prob((src.Focus+1)/(src.Buff+1))*10)
				src<<output("Critical Hit!","Attack");M<<output("You were critically hit!","Attack");M.DamageProc(damage,"Stamina",src)
			src<<output("You hit [M]!","Attack")
			viewers()<<sound('SFX/HitStrong.wav',0)
			if(M.RaiArmor)
				src.Stun+=10;src.Death(M)
			M.DamageProc(damage,"Stamina",src)
			M.RushLimitz=0;M.BuffetGain+=1
			var/HitBack=0
			HitBack=round(Damage/100)
			if(HitBack<5)
				spawn() M.HitBack(HitBack,src.dir)
			if(Damage>500||src.GateIn=="View"||src.GateIn=="Limit"||src.BubunBaika)
				spawn()BangAttackEfx(M.x,M.y,M.z)
				M.Stun=0
				spawn() M.HitBack(5,src.dir)
			return