
mob/var/tmp/BeingCarried=0
mob/proc/BeingCarried(mob/ByWhat)
	src.Oicon=src.icon
	src.Overlays=src.overlays.Copy()
	src.overlays=src.overlays.Remove(src.overlays)
	src.icon=null;src.firing=1
	while(src.BeingCarried)
		if(!ByWhat||ByWhat.loc==null)
			src.BeingCarried=0
		src.loc=ByWhat.loc
		sleep(1)
	src.overlays=null
	src.icon=src.Oicon

	src.overlays+=src.HairBase
	src.overlays+=src.HairBangs
	src.overlays+=src.HairTop
	src.overlays+=src.HairBack

	src.overlays+=usr.Overlays
	src.firing=0


mob/var/tmp/ControllingPuppet1=0
mob/var/tmp/ControllingPuppet2=0
mob/Puppet
	Vitality=1500
	Stamina=0
	Chakra=1500
//	Reflex=500
	var
		tmp/Carrying=null
		tmp/ExplodingReturn=0
		PuppetOrigin
		StunResister=0
		ControlType="Keyboard"
		BladedArms=0
		Fast_Return=0
	New()
		spawn()
			while(src)
				if(src.StunResister)
					src.Stun=0
				sleep(100)
	Click()
		if(src.Owner==usr&&usr.PuppetSwap)
			var/turf/A=src.loc
			usr.loc=src.loc
			src.loc=A
			for(var/mob/M in range(15,usr))
				if(M&&usr==M.target)
					M.target=src
					if(M&&M.client)
						for(var/image/x in M.client.images)
							if(x.icon=='target1.dmi'&&x.icon_state!="Number2")
								del(x)
						var/image/I = image('target1.dmi',src)
						M<<I
	Bump(A)
		if(ismob(A))
			var/mob/M = A
			if(M.Kaiten||M.sphere)
				return
			else
		//		if(istype(src,/mob/Puppet/Dragon/))
		//			var/mob/Puppet/Dragon/ASC=src
		//			if(ASC.AdjustableRoom&&!src.Carrying)
		//				spawn()	src.Carrying=1;M.BeingCarried(src)
				if(!src.firing)
					if(src.BladedArms==1&&src.WeaponInRightHand=="")
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/K=new();K.Damage=4;K.Weapon_Delay=4;K.SizeRating=1;src.WeaponInRightHand=K;src.RightHandSheathe=1
					if(src.BladedArms==1&&src.WeaponInLeftHand=="")
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/K=new();K.Damage=4;K.Weapon_Delay=4;K.SizeRating=1;src.WeaponInLeftHand=K;src.LeftHandSheathe=1

					if(src.BladedArms==2&&src.WeaponInRightHand=="")
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/K=new();src.WeaponInRightHand=K;src.RightHandSheathe=1
					if(src.BladedArms==2&&src.WeaponInLeftHand=="")
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/K=new();src.WeaponInLeftHand=K;src.LeftHandSheathe=1

					if(src.BladedArms==1&&src.WeaponInRightHand=="")
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/K=new();K.Damage=10;K.Weapon_Delay=15;K.SizeRating=3;src.WeaponInRightHand=K;src.RightHandSheathe=1
					if(src.BladedArms==1&&src.WeaponInLeftHand=="")
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/K=new();K.Damage=10;K.Weapon_Delay=15;K.SizeRating=3;src.WeaponInLeftHand=K;src.LeftHandSheathe=1

					var/ZX=rand(1,2)
					if(ZX==1)
						src.Left_Hand_Attack()
					if(ZX==2)
						src.Right_Hand_Attack()
					src.firing=1;spawn(10) src.firing=0

	Del()
		if(src.ExplodingReturn)
			var/obj/Jutsu/Explosion/K=new();K.loc=src.loc;K.Owner=src.Owner
		else
			var/obj/Effects/SmokeCloud/S=new();S.loc=src.loc
		var/mob/O=src.Owner
		if(O)
			if(ControlType=="Keyboard")
				O.ControllingPuppet1=0
				O.firing=0;O.controlled=null
			if(ControlType=="Mouse")
				O.ControllingPuppet2=0
		..()
	Dragon
		Vitality=3000
		Max_Physique=300
		Physique=300
		icon='Icons/Puppets/Dragon.dmi'
		var
			tmp/AdjustableRoom=0
			tmp/CanBreatheFire=0
	Hawk
		icon='Icons/Puppets/Hawk.dmi'
		Sprinting=1
		var
			tmp/SpikedHands=0
	Talon
		icon='Icons/Puppets/Talon.dmi'
		ControlType="Mouse"
		Sprinting=1
		var
			tmp/SpikedHands=0

mob/proc/PuppetMasterJutsu()
	var/list/PuppetsList=list("")
	for(var/obj/Inventory/Items/Puppets/A in src.contents)
		PuppetsList+=A
	var/obj/Inventory/Items/Puppets/AC = input("Which Puppet would you like to Summon?") in PuppetsList + list("Cancel")
	if(AC=="Cancel")
		return
	if(AC.BonusArmor>1000)
		AC.BonusStrength=1000
	if(AC.BonusStrength>1000)
		AC.BonusStrength=1000
	if(AC.BonusHealth>1000)
		AC.BonusHealth=1000
	if(AC.Delay)
		src<<"This Puppet has a delay before being summoned again.";return
	if(AC.Summoned)
		src<<"That puppet is already summoned.";return

	if(AC.PuppetControlType==1&&src.ControllingPuppet1)
		src<<"You're already controlling a Puppet utilizing the Keyboard.";return

	if(AC.PuppetControlType==2&&src.ControllingPuppet2)
		src<<"You're already controlling a Puppet utilizing the Mouse.";return

	if(AC.PuppetControlType==1)
		src.ControllingPuppet1=1
	if(AC.PuppetControlType==2)
		src.ControllingPuppet2=1

	if(istype(AC,/obj/Inventory/Items/Puppets/Hawk))
		AC.Summoned=1;var/obj/Inventory/Items/Puppets/Hawk/C=AC
		var/mob/Puppet/Hawk/A=new();A.Owner=src;A.loc=src.loc;A.PuppetOrigin=AC
		var/obj/Effects/SmokeCloud/S=new();S.loc=src.loc;src.controlled=A;src.firing=1
		if(C.SpikedHands)
			A.SpikedHands=1
		if(C.ExplodingReturn)
			A.ExplodingReturn=1
		if(C.StunResister)
			A.StunResister=1
		if(C.Blades)
			A.BladedArms=C.Blades
		A.Max_Physique+=AC.BonusStrength/10;A.Physique=A.Max_Physique
		A.Max_Vitality+=AC.BonusHealth;A.Vitality=A.Max_Vitality
		A.MEndurance+=AC.BonusArmor;A.Endurance=A.MEndurance;A.Max_Running_Speed=src.Chakra_Strings
		A.name=AC.name
	else if(istype(AC,/obj/Inventory/Items/Puppets/Talon))
		AC.Summoned=1;var/obj/Inventory/Items/Puppets/Talon/C=AC
		var/mob/Puppet/Talon/A=new();A.Owner=src;A.loc=src.loc;A.PuppetOrigin=AC
		var/obj/Effects/SmokeCloud/S=new();S.loc=src.loc
		if(C.SpikedHands)
			A.SpikedHands=1
		if(C.ExplodingReturn)
			A.ExplodingReturn=1
		if(C.StunResister)
			A.StunResister=1
		if(C.Blades)
			A.BladedArms=C.Blades
		A.Max_Physique+=AC.BonusStrength/10;A.Physique=A.Max_Physique
		A.Max_Vitality+=AC.BonusHealth;A.Vitality=A.Max_Vitality
		A.MEndurance+=AC.BonusArmor;A.Endurance=A.MEndurance;A.Max_Running_Speed=src.Chakra_Strings
		A.name=AC.name
	else if(istype(AC,/obj/Inventory/Items/Puppets/Dragon))
		AC.Summoned=1;var/obj/Inventory/Items/Puppets/Dragon/C=AC
		var/mob/Puppet/Dragon/A=new();A.Owner=src;A.loc=src.loc;A.PuppetOrigin=AC
		var/obj/Effects/SmokeCloud/S=new();S.loc=src.loc;src.controlled=A;src.firing=1
		if(C.FireBreathing)
			A.CanBreatheFire=1
		if(C.AdjustableRoom)
			A.AdjustableRoom=1
		if(C.ExplodingReturn)
			A.ExplodingReturn=1
		if(C.StunResister)
			A.StunResister=1
		A.Max_Physique+=AC.BonusStrength/10;A.Physique=A.Max_Physique
		A.Max_Vitality+=AC.BonusHealth;A.Vitality=A.Max_Vitality
		A.MEndurance+=AC.BonusArmor;A.Endurance=A.MEndurance
		A.name=AC.name;A.Max_Running_Speed=src.Chakra_Strings
	else
//		src.ControllingPuppet2=0;src.ControllingPuppet1=0
		src<<"That puppet is not a Puppet Summoning type? You've encoutered an error, please post this on the forums with the Puppet specifically attempted to be summoned.";return
mob/var/tmp/PuppetSwap=0
mob/proc/PositionSwap()
	src<<"Click the Puppet you'd like to swap with."
	src.PuppetSwap=1
mob/proc/PuppetView()
	if(src.client.eye!=src)
		src.client.eye=src
	var/list/PuppetsList=list("")
	for(var/mob/Puppet/A in world)
		if(A.Owner==src)
			PuppetsList+=A
	var/mob/Puppet/AC = input("Which Puppet would you like to view?") in PuppetsList + list("Cancel")
	if(AC=="Cancel")
		return
	if(!AC)
		return
	src.client.eye=AC
mob/proc/PuppetReturn()
	if(src.knockedout)
		return
	if(src.client.eye!=src)
		src.client.eye=src
	var/list/PuppetsList=list("")
	for(var/mob/Puppet/A in world)
		if(A.Owner==src)
			PuppetsList+=A
	var/mob/Puppet/AC = input("Which Puppet would you like to return?") in PuppetsList + list("Cancel")
	if(AC=="Cancel")
		return
	if(!AC)
		return
	AC.loc=src.loc


mob/proc/ReturnPuppet(WhichOne="Keyboard")
	if(WhichOne=="Keyboard")
		src.ControllingPuppet1=0
	if(WhichOne=="Mouse")
		src.ControllingPuppet2=0
	for(var/mob/Puppet/A in world)
		if(A.ControlType==WhichOne&&A.Owner==src)
			var/obj/Inventory/Items/Puppets/AC=A.PuppetOrigin;AC.Summoned=0
			AC.Delay=1
			var/Time=500
			if(A.Fast_Return)
				Time=250
			spawn(Time)
				AC.Delay=0
			del(A)