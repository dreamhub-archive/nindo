obj/Jutsu
	Bones
		icon='Icons/Jutsu/KaguyaTechniques.dmi'
		Bone_Bullets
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
						return
					if(M.Deflection)
						viewers(M)<<sound('SFX/SwordClash.wav',0);M.Deflection=0
						spawn() AttackEfx4(M.x,M.y,M.z,M.dir);AttackEfx4(src.x,src.y,src.z,src.dir)
						src.dir=turn(src.dir,45);walk(src,src.dir);flick("clang",src);sleep(5);return

					var/damage=rand(M.Max_Vitality*0.04,M.Max_Vitality*0.06)
					if(src.icon_state=="Ibara")
						damage+=damage
					else
						damage=50
					M.DamageProc(damage,"Health",O)
					if(src.icon_state=="Ibara")
						view(M)<<output("[M] was hit by Bone Spears!([damage])","Attack")
					else
						view(M)<<output("[M] was hit by Bone Bullets!([damage])","Attack")
					spawn() M.SoundEngine('SFX/Slice.wav',10);M.Bloody()
					if(src.icon_state=="Ibara")
						src.loc=M.loc;M.Stun+=10;src.layer=MOB_LAYER+1;src.icon_state="IbaraInside";walk(src,0)
					if(src.icon_state=="IbaraInside") sleep(10)
					del(src)
				if(istype(A,/turf/))
					var/turf/T = A
					if(T.density)
						del(src)
				if(istype(A,/obj/))
					del(src)
					del(src)
		SawaOverlay
			pixel_y=32
			layer=MOB_LAYER+1
			density=0
		Sawarabi
			icon_state="1"
			density=1
			layer=MOB_LAYER+1
			New()
				..()
				var/DeleteTime=rand(300,600)
				var/iconstatevalue=pick(1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31);src.icon_state="[iconstatevalue]"
				var/obj/Jutsu/Bones/SawaOverlay/AC=new();var/iconstatevalue2=iconstatevalue+1
				AC.icon_state="[iconstatevalue2]";src.overlays+=AC
				spawn()
					spawn()
						src.SoundEngine('SFX/BoneRise.wav',10)
					spawn()
						src.CreateCrator()
					flick("rise[iconstatevalue]",src)
					var/mob/O=src.Owner
					for(var/mob/M in src.loc)
						if(M==O)
							return
						var/damage=M.Max_Vitality*(rand(65,75)*0.01)
						M.SoundEngine('SFX/Slice.wav',10);M.DamageProc(damage,"Health",O)
						spawn()
							M.Bloody();M.Bloody();M.Bloody()
							if(prob(50))
								M.Bloody();M.Bloody();M.Bloody()
				spawn(DeleteTime)
					src.CreateSmoke("Light")
					del(src)
			Click()
				if(usr==src.Owner)
					if(usr.Stun>=1||usr.FrozenBind||usr.Frozen)
						return
					usr.loc=src.loc;usr.Chakra-=25

mob/var/tmp
	BoneMembrane=0
	Bone_Spikes=0
	Column=0


mob/proc/Drain_Bone(Number)
	src.Bone-=Number
	if(!src.Cant_Feel_It)
		src.Stamina-=100;src.Vitality-=5
	src.Bloody()

mob/proc
	Left_Bone_Blade()
		var/HaveAWeapon=0
		for(var/obj/Inventory/Weapons/A in src.WeaponInLeftHand)
			HaveAWeapon=1
		if(HaveAWeapon)
			src<<"There is already a Weapon in your left hand, unequip it first!"
		src.Drain_Bone(1)
		var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/A=new();A.name="Bone Sword"
		A.LeftHandOverlay='Icons/Player/Weapons/Jutsu/Bone_Sword2.dmi'
		src.WeaponInLeftHand=A;src.LeftHandSheathe=1;src.overlays+=A.LeftHandOverlay

		src<<"Sheathe it to withdraw the sword back into your body."



	Right_Bone_Blade()
		var/HaveAWeapon=0
		for(var/obj/Inventory/Weapons/A in src.WeaponInRightHand)
			HaveAWeapon=1
		if(HaveAWeapon)
			src<<"There is already a Weapon in your Right hand, unequip it first!"
		src.Drain_Bone(1)
		var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/A=new();A.name="Bone Sword"
		A.RightHandOverlay='Icons/Player/Weapons/Jutsu/Bone_Sword.dmi'
		src.WeaponInRightHand=A;src.RightHandSheathe=1;src.overlays+=A.RightHandOverlay

		src<<"Sheathe it to withdraw the sword back into your body."







	Iron_Defense()
		src.BoneMembrane=1;src<<"You increase the density of bone under your skin."
		while(src.BoneMembrane)
			src.Endurance=500+(src.Bones_Made_From_Iron*100)//100,000
			if(src.knockedout)
				src.BoneMembrane=0
			sleep(50)
		for(var/obj/Slots/Skillcards/Iron_Defense/A in src.Techniques)
			A.DelayIt(300,src)
		src<<"Your bones soften."

	Bone_Darts()
//		if(src.AttackDelay)
//			return
		if(src.Bone>10)
			src.Drain_Bone(10)
		else
			src<<"Not enough Bones.";return
		var/ZZ=rand(1,3)
		src.Voice("Attack")
		if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
		if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
		if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
		var/WillDoIt=1
		if(src.FrozenBind=="Shibari")
			WillDoIt=0
		if(WillDoIt)
			src.icon_state="Power"
			spawn(10)
				src.icon_state=""

		var/obj/Jutsu/Bones/Bone_Bullets/A=new();A.loc=src.loc;A.name="[src]";A.Owner=src;walk(A,NORTH);A.icon_state="Ibara";var/obj/Jutsu/Bones/Bone_Bullets/B=new();B.loc=src.loc;B.name="[src]";B.Owner=src;walk(B,SOUTH);B.icon_state="Ibara"
		var/obj/Jutsu/Bones/Bone_Bullets/C=new();C.loc=src.loc;C.name="[src]";C.Owner=src;walk(C,WEST);C.icon_state="Ibara";var/obj/Jutsu/Bones/Bone_Bullets/D=new();D.loc=src.loc;D.name="[src]";D.Owner=src;walk(D,EAST);D.icon_state="Ibara"

//		if(src.BoneMastery>=75)
		var/obj/Jutsu/Bones/Bone_Bullets/E=new();E.loc=src.loc;E.name="[src]";E.Owner=src;walk(E,NORTHWEST);E.icon_state="Ibara";var/obj/Jutsu/Bones/Bone_Bullets/F=new();F.loc=src.loc;F.name="[src]";F.Owner=src;walk(F,SOUTHEAST);F.icon_state="Ibara"
		var/obj/Jutsu/Bones/Bone_Bullets/G=new();G.loc=src.loc;G.name="[src]";G.Owner=src;walk(G,SOUTHWEST);G.icon_state="Ibara";var/obj/Jutsu/Bones/Bone_Bullets/K=new();K.loc=src.loc;K.name="[src]";K.Owner=src;walk(K,NORTHEAST);K.icon_state="Ibara"


	Bone_Bullets()
		if(src.AttackDelay)
			return
		if(src.Bone>5)
			src.Drain_Bone(5)
		else
			src<<"Not enough Bones.";return

		src.Frozen=1;spawn(5)
			src.Frozen=0

		var/Hand=pick("Right","Left")
		if(Hand=="Left")
			if(src.LeftHandDelay)
				return
		else
			if(src.RightHandDelay)
				return
		var/ZZ=rand(1,3)
		src.Voice("Attack")
		if(ZZ==1) src.SoundEngine('SFX/AttackSwish1.wav',10,2)
		if(ZZ==2) src.SoundEngine('SFX/AttackSwish2.wav',10,2)
		if(ZZ==3) src.SoundEngine('SFX/AttackSwish3.wav',10,2)
		if(prob(50))
			Hand="Right"
			flick("throwR",src)
		else
			flick("throwL",src)
		src.Drain_Bone(5)
		if(src.target)
			src.dir=get_dir(src,src.target)
		var/obj/Jutsu/Bones/Bone_Bullets/K=new();K.loc=src.loc;K.name="[src]";K.Owner=src;K.dir=src.dir;walk(K,K.dir)


	Bone_Column()
		src<<"You force Bones out of the back of your Flesh, increasing your dance movements!";src.Column=1
		src.overlays-='Icons/Jutsu/KagTessenka.dmi';src.overlays+='Icons/Jutsu/KagTessenka.dmi'
		while(src.Column)
			src.Chakra-=50
			if(src.knockedout)
				src.Column=0
			sleep(100)
		src.overlays-='Icons/Jutsu/KagTessenka.dmi'
		src<<"You retract the bones back into your flesh!"
		src.overlays-='Icons/Jutsu/KagTessenka.dmi'


	Dance_Of_The_Seedling_Ferns()
		if(src.firing) // If the mob's firing var is one...
			return
		src.Chakra-=2000;src.Frozen=1;src.firing=1;src.icon_state="Block";src<<"Release X to stop the Bones!";var/SawaOn=1
		var/Uses=rand(0,300)
		while(src.icon_state=="Block")
			if(Uses<200)
				if(SawaOn>=8)
					src.icon_state=""
			else
				if(SawaOn>=10)
					src.icon_state=""
			if(SawaOn==1)
				for(var/turf/T in oview(1,src))
					var/obj/Jutsu/Bones/Sawarabi/S=new();S.Owner=usr;S.loc=T
			else
				for(var/turf/T in oview(SawaOn,src))
					if(!(T in oview(SawaOn-1,src))&&!T.density)
						var/obj/Jutsu/Bones/Sawarabi/S=new();S.Owner=usr;S.loc=T
			SawaOn++;sleep(5)
		src.Frozen=0;src.firing=0
