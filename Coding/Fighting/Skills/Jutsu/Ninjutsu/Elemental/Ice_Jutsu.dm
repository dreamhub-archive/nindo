obj/Jutsu/Elemental/Hyouton
	icon='Icons/Jutsu/HyoutonTechniques.dmi'
	Element="Hyouton"
	var
		IceHealth=100
	Snowball
		density=1
		layer=MOB_LAYER+1
		icon_state="Snowball"
		var
			Capacity=0
		New()
			..()
			var/Time=5
			var/mob/O=src.Owner
			if(O.Long_Lasting_Snowball)
				Time=Time*6
			spawn(Time)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.Owner
				if(M.Kaiten||M.sphere)
					return
				if(M==src.Owner)
					src.loc=M.loc
					return
			//	var/damage=M.Max_Vitality*0.15
				if(O.Hard_Snow)
					var/damage=(src.Capacity*10)*rand(30,100)
					if(src.icon_state=="Giant Snowball")
						damage=damage*2
					damage=damage/(M.Endurance/3)
					M.DamageProc(damage,"Stamina",O)
			//	view(M)<<sound('SFX/Slice.wav',0);spawn()M.Bloody();M.DamageProc(damage,"Health",O);view(M)<<"[M] was hit by the Ice Shard for [damage] damage!!"
				if(src.icon_state=="Giant Snowball")
					spawn(1) M.HitBack(1,src.dir)
				else if(src.icon_state=="Snowball"&&!O.Hard_Snow)
					M<<"Woo...Chilly."
				if(src.icon_state!="Giant Snowball")
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				if(istype(A,/obj/Jutsu/Elemental))
					var/obj/Jutsu/Elemental/Z=A
					var/mob/O = src.Owner
					var/damage=round(src.Capacity)
					Z.DamageProc((damage),"Stamina",O)
					if(istype(Z,/obj/Jutsu/Elemental/Katon/))
						del(Z)
					del(src)
				else
					del(src)

	Ice_Shard
		density=1
		layer=MOB_LAYER+1
		icon_state="Shard"
		var
			Capacity=0
			Splinter=0
		New()
			..()
			spawn(15)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.Owner
				if(M.Kaiten||M.sphere)
					return
				if(M==src.Owner)
					src.loc=M.loc
					return
				var/damage=M.Max_Vitality*((rand(5,12))*0.01)
				if(O.Thick_Ice)
					damage=damage*2

				view(M)<<sound('SFX/Slice.wav',0);spawn()M.Bloody();M.DamageProc(damage,"Health",O);view(M)<<"[M] was hit by the Ice Shard for [damage] damage!!"
				if(src.Splinter)
					src.loc=M.loc
					for(var/turf/T in oview(1,M))
						var/obj/Jutsu/Elemental/Hyouton/ISawarabi/Ar=new/obj/Jutsu/Elemental/Hyouton/ISawarabi(locate(src.x,src.y,src.z))
						Ar.WeakD=1
						var/Z=8
						Ar.Owner=src.Owner;flick("rise[Z]",Ar);Ar.icon_state="Spike[Z]";Ar.density=1


				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				if(istype(A,/obj/Jutsu/Elemental))
					var/obj/Jutsu/Elemental/Z=A
					var/mob/O = src.Owner
					var/damage=round(src.Capacity)
					Z.DamageProc((damage),"Stamina",O)
					if(istype(Z,/obj/Jutsu/Elemental/Katon/))
						del(Z)
					del(src)
				else
					del(src)

	IField
		icon_state="SpikeUnderground2"
		density=0
		Vitality=1500
		New()
			..()
			spawn()
				while(src)
					sleep(2)
					//var/mob/O=src.Owner
					for(var/mob/M in src.loc)
						if(M!=src.Owner)
							sleep(1)
							if(prob(15)&&M.Frozen!=1&&M.Sprinting)
								M.Frozen=1
								spawn() step(M,M.dir)
								flick("hurt",M)
								M<<"You slip on the ice!"
								M.icon_state="Dead"
								spawn(10)
									M.Frozen=0
									M.icon_state=""
									M.Status=""
			spawn(600)
				del(src)
	SpikeUnderground
		icon_state="SpikeUnderground"
		layer = TURF_LAYER
		density=0
		Vitality=500
		mouse_opacity = 0
		New()
			..()
			spawn(600)
				del(src)
	ISawarabi
		icon_state="Spike8"
		layer = MOB_LAYER+99999
		density=1
		Vitality=1500
		var
			WeakD=0
		New()
			..()
			spawn()
				var/mob/O=src.Owner
				for(var/mob/M in src.loc)
					if(M==O)
						return
					var/damage=M.Max_Vitality*0.15
					if(O.Thick_Ice)
						damage=damage*2
					if(WeakD)
						damage=10
					view()<<"[M] has taken [damage] damage from [src]'s Soru Sawarabi!"
					M.SoundEngine('SFX/Slice.wav',10);M.DamageProc(damage,"Health",O)
					spawn()
						M.Bloody();M.Bloody();M.Bloody()
			spawn(600)
				del(src)
	DemonMirror
		icon_state="Mirror"
		density=0
		opacity = 0
		layer=MOB_LAYER+1
		New()
			..()
			spawn()
				src.density=0
				src.opacity=0
				flick("mirrorform",src)
				src.icon_state="Mirror"
				src.density=1
				src.opacity=1



		Click()
			if(usr==src.Owner)
				if(usr.Stun>=1||usr.FrozenBind||usr.Frozen||usr.CastingGenjutsu)
					return
				for(var/mob/M in range(15,usr))
					if(usr==M.target&&!M.Sharingan_Activated&&!M.Akametsuki&&!M.bya)
						if(M&&M.client)
							for(var/image/x in M.client.images)
								if(x.icon=='Icons/HUD/target1.dmi'&&x.icon_state!="Number2")
									del(x)
						M.target=null
				usr.loc=src.loc
				usr.InMirror=1

mob/var/tmp/Frozen_Solid=0
mob/proc/FrozenSolid(StruggleAgainstIce=50)
	src<<"You've become Frozen Solid! Struggle and you can break out of it!"

	while(src.Frozen_Solid&&StruggleAgainstIce>0)
		StruggleAgainstIce--
		if(src.Struggle>=StruggleAgainstIce)
			src.Frozen_Solid=0
		src.overlays-='HyoutonTechniques.dmi'
		src.overlays+='HyoutonTechniques.dmi'
		src.FrozenBind="Ice";src.Frozen=1;src.Frozen2=1;src.firing=1
		src.Hit_Vitals("Organs",1)
		if(src.knockedout)
			src.Frozen_Solid=0
		sleep(25)
	src.overlays-='HyoutonTechniques.dmi'
	src<<"You break out of the Ice!";src.Frozen=0;src.Frozen2=0;src.FrozenBind="";src.firing=0

mob/proc
	Cold_Touch(Frozen_Touch=0)
		src.ChakraDrain(10000*(Frozen_Touch+1))
		src.Handseals(5,"Hyouton")
		if(src.HandsSlipped) return
		for(var/mob/M in get_step(src,src.dir))
			if(!M.knockedout)
				if(Frozen_Touch==1)
					M<<"A shocking cold was sent throughout your body!"
				if(Frozen_Touch==2)
					M<<"You feel your body beginning to freeze!"
					M.Frozen_Solid=1
					M.FrozenSolid()
				M<<"A cold shiver was sent down your spine."
				M.DamageProc(1,"Health",src)
				var/Damages=0
				var/proba=10
				if(Frozen_Touch>1)
					proba=100
					Damages+=5
				if(prob(proba))
					M.Hit_Vitals("Organs",1*(Frozen_Touch+1+Damages))

	Snowball()
		src.ChakraDrain(20000)
		src.Handseals(20,"Hyouton")
		if(src.HandsSlipped) return
		src.icon_state="blast";src.firing=1;src.Frozen=1
		spawn(4)
			src.icon_state="";src.firing=0;src.Frozen=0
		var/obj/Jutsu/Elemental/Hyouton/Snowball/A=new();A.loc=src.loc;A.Owner=src;A.JutsuLevel=src.Capacity
		flick("form",A)
		spawn(4)
			walk(A,src.dir)
	Giant_Snowball()
		src.ChakraDrain(20000)
		src.Handseals(5,"Hyouton")
		if(src.HandsSlipped) return
		for(var/obj/Jutsu/Elemental/Hyouton/Snowball/A in world)
			if(A.Owner==src)
				A.icon_state="Giant Snowball"
	Ice_Shard(Splinter=0)
		src.ChakraDrain(20000)
		src.Handseals(20,"Hyouton")
		if(src.HandsSlipped) return
		src.icon_state="Controlling";src.firing=1;src.Frozen=1
		spawn(6)
			src.icon_state="";src.firing=0;src.Frozen=0
		var/obj/Jutsu/Elemental/Hyouton/Ice_Shard/A=new();A.loc=src.loc;A.Owner=src;A.JutsuLevel=src.Capacity
		flick("form",A)
		A.Splinter=Splinter
		spawn(4)
			walk(A,src.dir)

	Ice_Field()
		if(usr.firing||usr.knockedout)
			return
		else
			src.ChakraDrain(20000)
			var/B=5+src.Ice_Field_Range
			if(B>=10)
				B=10
			src.icon_state="beastman"
			oview(B)<<"It starts to get very cold...."
			sleep(15)
			for(var/turf/T in view(B,src))
				if((locate(/obj/Jutsu/Elemental/Suiton/Owater) in T))
					var/obj/Jutsu/Elemental/Hyouton/IField/AA=new/obj/Jutsu/Elemental/Hyouton/IField(locate(T.x,T.y,T.z))
					AA.layer=T.layer
			src.icon_state=""
	Sharp_Ice_Field()
		if(src.firing||src.knockedout)
			return
		else
			src.ChakraDrain(25000)
			var/B=5+src.Ice_Field_Range
			if(B>10)
				B=10
			if(src.WaterCheck())
				var/HowFarItGoes=1
				if(src.Ice_Field_Range)
					HowFarItGoes=2

				for(var/turf/T in oview(HowFarItGoes,src))
					var/obj/Jutsu/Elemental/Hyouton/SpikeUnderground/AB=new/obj/Jutsu/Elemental/Hyouton/SpikeUnderground(locate(T.x,T.y,T.z))
					spawn(15)
						var/obj/Jutsu/Elemental/Hyouton/ISawarabi/A=new/obj/Jutsu/Elemental/Hyouton/ISawarabi(locate(AB.x,AB.y,AB.z))
						A.Owner=src;flick("rise",A);A.icon_state="Spike8"
				sleep(1)
				var/num=1
				StartSpikes
				sleep(1)
				for(var/atom/T in oview(B,src))
					if(!(ismob(T)))
						if(istype(T,/turf/Landscape/Water)||istype(T,/obj/Jutsu/Elemental/Suiton/Owater))
							if(prob(40))
								var/obj/Jutsu/Elemental/Hyouton/SpikeUnderground/AB=new/obj/Jutsu/Elemental/Hyouton/SpikeUnderground(locate(T.x,T.y,T.z))
								AB.layer=T.layer
								spawn(15)
									var/obj/Jutsu/Elemental/Hyouton/ISawarabi/A=new/obj/Jutsu/Elemental/Hyouton/ISawarabi(locate(AB.x,AB.y,AB.z))
									var/Z=rand(1,7)
									A.Owner=src;flick("rise[Z]",A);A.icon_state="Spike[Z]";A.density=rand(0,1)
				num++
				if(num<7)
					goto StartSpikes
			else
				usr<<"You need a water source!"

mob/proc
	Ice_Sword(Hand)
		var/HaveAWeapon=0
		if(Hand=="Left")
			for(var/obj/Inventory/Weapons/A in src.WeaponInLeftHand)
				HaveAWeapon=1
		if(Hand=="Right")
			for(var/obj/Inventory/Weapons/A in src.WeaponInRightHand)
				HaveAWeapon=1
		if(HaveAWeapon)
			src<<"There is already a Weapon in your [Hand] hand, unequip it first!"

		var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/A=new();A.name="Ice Sword"
		A.LeftHandOverlay='Icons/Player/Weapons/Jutsu/Ice_Sword2.dmi'
		A.RightHandOverlay='Icons/Player/Weapons/Jutsu/Ice_Sword.dmi'
		if(Hand=="Left")
			src.WeaponInLeftHand=A;src.LeftHandSheathe=1;src.overlays+=A.LeftHandOverlay
		if(Hand=="Right")
			src.WeaponInRightHand=A;src.RightHandSheathe=1;src.overlays+=A.RightHandOverlay

		src<<"Sheathe it to withdraw the sword back into your body."