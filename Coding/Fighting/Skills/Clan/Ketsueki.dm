mob/var/tmp
	feasting=0
	Banpaia=0
	KetsuekiDrain=0
	BeingKetsuekiDrained=0
	KetsuekiDraind=0
	BeingKetsuekiDrainedd=0

	BloodShot=0
	BloodClone=0
	FlowOfBlood=0
	Pressured_Depths=0
	GainedBlood=0
obj/Jutsu
	Blood
		icon='Icons/Jutsu/KetsuekiTechniques.dmi'
		var
			BloodOwner
			RealDensity=0
			AcidicProperties=0
		Blood_Whatever
			icon_state = "Bullets"
			density=1
			New()
				..()
				spawn(45)
					del(src)
			Bump(A)
				..()
				if(ismob(A))
					var/mob/M=A;var/mob/O=src.Owner
					if(M.Kaiten||M.sphere)
						del(src)
					if(M.Deflection)
						viewers(M)<<sound('SFX/SwordClash.wav',0);M.Deflection=0
						spawn() AttackEfx4(M.x,M.y,M.z,M.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
						del(src)

					if(src.AcidicProperties>0)
						if(BloodOwner)
							var/mob/N=src.BloodOwner
							if(M==N)
								del(src)
						if(M.Blood<M.Max_Blood)
							if(prob(10))
								M<<"You feel the blood enter into your body!"
							M.PoisonAdd(O,Resistance=0,Time=10,Timer=0,src.AcidicProperties*2,src.AcidicProperties*4,Chakra=0,ChakraR=0,Bones=0,Organs=0,Bloods=0,Stun=0,DeathPoison=0)
					del(src)
				if(istype(A,/turf/))
					var/turf/T = A
					if(T.density)
						del(src)
				if(istype(A,/obj/))
					del(src)
			Del()
				if(BloodOwner)
					var/mob/M=BloodOwner
					Blood(src.x,src.y,src.z,M)
				..()
mob/proc
	BloodDrain()
		if(src.firing||src.feasting)
			return
		for(var/mob/M in get_step(usr,usr.dir))
			if(src.client.address==M.client.address)
				src<<"You can not suck the blood of yourself!";return
			if(!M.knockedout)
				src<<"They need to be knocked out first!";return
			else
				src<<"You begin to suck [M]'s blood."
				src.firing=1;src.Frozen=1;src.feasting=1
				spawn(50)
					if(src.feasting)
						src.firing=0;src.feasting=0;M.firing=0;src.Frozen=0;src<<"You finish sucking [M]'s blood."
				while(src.feasting&&M)
					if(M.knockedout)
						src.thirst-=10
						if(src.thirst<0)
							src.thirst=0
							if(M.client)
								if(src.Stamina<src.Max_Stamina*1.5){src.Stamina+=rand(5,10)}
							src.calories+=30
					else
						src<<"[M] woke up, stopping you from sucking their blood!";src.feasting=0
					sleep(1)
				src.firing=0;M.firing=0;src.Frozen=0
	Blood_Shot()
		src.ChakraDrain(10000)
		src.Handseals(5)
		if(src.HandsSlipped) return
		src<<"Click a pool of Blood and it will be shot in the direction you're facing!"
		src.BloodShot=1
	Blood_Clone()
		src.ChakraDrain(10000)
		src.Handseals(5)
		if(src.HandsSlipped) return
		src.BloodClone++
		src<<"Double click up to [src.BloodClone] pools of Blood and turn them into clones!"
	Blood_Pulse()
		src.ChakraDrain(5000)
		src.Pressured_Depths=0
		src.DamageProc(100,"Vitality",src)
		if(src.Status=="Asleep")
			src.StatusEffected=0
	Flow_Of_The_Living_Blood()
		src.ChakraDrain(1000)
		src.FlowOfBlood=1
		var/Bonus=src.Max_Physique*5
		src.Physique+=Bonus
		spawn(30)
			src.Physique-=Bonus
			src.FlowOfBlood=0

	FirstSeal()
		src.Handseals(1)
		if(src.HandsSlipped) return
		src<<"You release the seal in your body, converting energy in the blood all throughout your body, rejuvanating your chakra completely!"
		var/BloodCost=((src.Max_Chakra-src.Chakra)/200)
		src.Chakra=src.Max_Chakra
		spawn(100)
			src<<"The seal has made you tired, taking up a lot of your blood supply.";src.thirst+=BloodCost*0.5
	SecondSeal()
		var/ChakraLost=350
		src.Handseals(1)
		if(src.HandsSlipped) return
		if(src.thirst>=80)
			src<<"You attempt to open the second seal, but you're too thirsty.."
			return
		src.Chakra-=ChakraLost;src<<"You open the second seal inside your body, and generate chakra all through your body, relaxing your muscles!";src.Banpaia=1
		spawn(200)
			src.Banpaia=0
	ThirdSeal()
		src.Handseals(10)
		if(src.HandsSlipped) return
		src<<"You open the 3rd seal, forcing blood to evacuate from your body!";src.thirst+=(40)
		for(var/turf/T in oview(6))
			Blood(T.x,T.y,T.z,src)
			src.Vitality-=2
	FourthSeal()
		var/mob/M=src.target
		if(!M.client||M.client.address==src.client.address)
			src<<"The 4th seal refuses to open."
			return
		if(src.Banpaia)
			src<<"You try to open the 4th seal, but it failed?!"
			sleep(20)
			src<<"Try closing the second seal first.."
			return
		if(M.BeingKetsuekiDrained!="")
			M<<"Their blood is already being controlled by another!";return
		if(src.KetsuekiDrain) return
		else
			src.Handseals(50);if(src.HandsSlipped) return
			M.BeingKetsuekiDrained="[src]";src.KetsuekiDrain="[M]"
			src<<"You activate the fourth seal allowing control over the enemy's blood! While this is on, it'll increase your thirst rapidly but also you can only concentrate on one target!"
			while(src.KetsuekiDrain)
				if(!M)
					src.KetsuekiDrain=0
				src.ChakraDrain(5000)
				sleep(10)
			src<<"You end the technique.";src.KetsuekiDrain="";src.KetsuekiDraind=""
			if(M)
				M.BeingKetsuekiDrained=""
				M.BeingKetsuekiDrainedd=""




mob/proc
	Blood_Siphon()
		if(usr.KetsuekiDrain=="")
			usr<<"You must first have someone's blood under control."
			return
		else
			var/mob/M=usr.KetsuekiDrain
			if(M.Blood>99)
				M<<"They must have an open wound on their body for you to be able to bleed."
			src.Handseals(50);if(src.HandsSlipped) return
			spawn(600)
				if(M&&M.BeingKetsuekiDrainedd)
					M.BeingKetsuekiDrainedd=null
				src.KetsuekiDraind=null
			M.BeingKetsuekiDrainedd="[src]";src.KetsuekiDraind="[M]"
			M<<"Your blood is being drained by [usr]!";src<<"You begin draining your target's blood!"
			while(src.KetsuekiDraind=="[M]"&&M)
				for(M in view)
					if(src.KetsuekiDraind&&M.BeingKetsuekiDrainedd&&!M.knockedout)
						if(M.Blood>0)
							M.Blood-=1
							if(src.Blood<99)
								src.Blood+=1
							else
								if(src.Vitality<src.Max_Vitality)
									src.Vitality+=rand(10,20)
								else
									if(src.Chakra<src.Max_Chakra)
										src.Chakra+=rand(50,100)
									else
										if(src.ChakraResevoir<src.MaxChakraResevoir)
											src.ChakraResevoir+=rand(100,200)
							if(prob(20))
								M<<"You feel your Blood draining from your body."
								M.Vitality-=rand(10,20)
						else
							M.BeingKetsuekiDrainedd=""
				sleep(5)
			src.KetsuekiDraind=""
			if(M)
				M.BeingKetsuekiDrainedd=""
	Pressure_Of_The_Depths()
		var/mob/M=usr.KetsuekiDrain
		src.Handseals(30);if(src.HandsSlipped) return
		if(M.Pressured_Depths)
			M<<"Their Blood Pressure is already insanely high.";return
		M.Pressured_Depths=1
		spawn(30)
			if(M.Pressured_Depths)
				M.Pressured_Depths=0
		M<<"You feel a deep pull internally.";src<<"You increase their Blood Pressure greatly, their blood will begin to clot if they're regenerating!"

	Sword_Of_Blood(Hand)
		var/HaveAWeapon=0
		if(Hand=="Left")
			for(var/obj/Inventory/Weapons/A in src.WeaponInLeftHand)
				HaveAWeapon=1
		if(Hand=="Right")
			for(var/obj/Inventory/Weapons/A in src.WeaponInRightHand)
				HaveAWeapon=1
		if(HaveAWeapon)
			src<<"There is already a Weapon in your [Hand] hand, unequip it first!"

		var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/A=new();A.name="Blood Sword"
		A.LeftHandOverlay='Icons/Player/Weapons/Jutsu/Blood_Sword2.dmi'
		A.RightHandOverlay='Icons/Player/Weapons/Jutsu/Blood_Sword.dmi'
		if(Hand=="Left")
			src.WeaponInLeftHand=A;src.LeftHandSheathe=1;src.overlays+=A.LeftHandOverlay
		if(Hand=="Right")
			src.WeaponInRightHand=A;src.RightHandSheathe=1;src.overlays+=A.RightHandOverlay

		A.Poisoned=1;A.PoisonResistance=0;A.PoisonTime=10;A.PoisonTimer=0

		A.PoisonHealth=src.Acid_Blood
		A.PoisonStamina=src.Acid_Blood*2

		src<<"Sheathe it to withdraw the sword back into your body."
	Sword_To_Shield(Side="Front")
		var/CanDoIt=0
		for(var/obj/A in src.WeaponInRightHand)
			if(A.name=="Blood Sword")
				CanDoIt=1
		for(var/obj/A in src.WeaponInLeftHand)
			if(A.name=="Blood Sword")
				CanDoIt=1
		if(!CanDoIt)
			src<<"You need to have Blood Sword in one of your hands.";return
		var/WhichAngle=0
		if(src.dir==NORTHEAST||src.dir==SOUTHEAST)
			src.dir=EAST
		if(src.dir==NORTHWEST||src.dir==SOUTHWEST)
			src.dir=WEST
		if(Side=="Front")
			for(var/obj/Blood/A in usr.view)
				if(WhichAngle==5)
					return
				var/turf/T
				if(WhichAngle==0)
					T=step(src,src.dir)
				if(WhichAngle==1)
					T=step(src,turn(src.dir,45))
				if(WhichAngle==2)
					T=step(src,turn(src.dir,-45))
				if(WhichAngle==3)
					if(src.dir==EAST||src.dir==WEST)
						T=locate(src.x,src.y-1,src.z)
					if(src.dir==NORTH||src.dir==SOUTH)
						T=locate(src.x-1,src.y,src.z)
				if(WhichAngle==4)
					if(src.dir==EAST||src.dir==WEST)
						T=locate(src.x,src.y+1,src.z)
					if(src.dir==NORTH||src.dir==SOUTH)
						T=locate(src.x+1,src.y,src.z)
				A.Destination=T;A.FormWall()
				walk_towards(A,T)
				WhichAngle++
		if(Side=="Back")
			for(var/obj/Blood/A in usr.view)
				if(WhichAngle==5)
					return
				var/turf/T
				if(WhichAngle==0)
					T=step(src,turn(src.dir,180))
				if(WhichAngle==1)
					T=step(src,turn(src.dir,135))
				if(WhichAngle==2)
					T=step(src,turn(src.dir,-135))
				if(WhichAngle==3)
					if(src.dir==EAST||src.dir==WEST)
						T=locate(src.x,src.y-1,src.z)
					if(src.dir==NORTH||src.dir==SOUTH)
						T=locate(src.x-1,src.y,src.z)
				if(WhichAngle==4)
					if(src.dir==EAST||src.dir==WEST)
						T=locate(src.x,src.y+1,src.z)
					if(src.dir==NORTH||src.dir==SOUTH)
						T=locate(src.x+1,src.y,src.z)
				A.Destination=T;A.FormWall()
				walk_towards(A,T)
				WhichAngle++
	Filling_Sword(Hand="Left")
		if(Hand=="Left")
			for(var/obj/Inventory/Weapons/A in src.WeaponInLeftHand)
				if(A.name=="Blood Sword")
					A.Effect="Blood Refill"
					src<<"You fill the sword with manipulating chakra. Upon your next slash, you will replenish the enemy's blood using their vitality."


		if(Hand=="Right")
			for(var/obj/Inventory/Weapons/A in src.WeaponInRightHand)
				if(A.name=="Blood Sword")
					A.Effect="Blood Refill"
					src<<"You fill the sword with manipulating chakra. Upon your next slash, you will replenish the enemy's blood using their vitality."





