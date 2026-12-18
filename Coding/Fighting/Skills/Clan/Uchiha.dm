obj/ForOverlays
	Sharingan
mob/var/tmp
	Sharingan_Activated=0
	Mangekyo_Activated=0
	CopyMode=0

	GenjutsuCounterMode=0
	SharCounter=0

	SusanooIn=0

	UsingAmaterasu=0

	Phasing=0

obj/Jutsu/Uchiha
	AmatFireStuff
		New()
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/FireSFX.wav',100)
					for(var/mob/M in oview(1,src))
						var/mob/O=src.Owner
						if(M==O&&M.Master_Of_Ama)
							return
						var/damage=round(O.Capacity);M.DamageProc(damage,"Health",O);M.DamageProc(damage,"Stamina",O)

			spawn(600)
				del(src)
	AMA
		icon='Icons/Jutsu/KatonTechniques.dmi'
		icon_state = "Amat Form"
		layer=MOB_LAYER+2
		density = 0
		New()
			flick("Amat Form",src)
			src.icon='Icons/Jutsu/KatonAmat.dmi'
			src.pixel_x+=rand(-6,6);src.pixel_y+=rand(-4,4)
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/FireSFX.wav',100)
					for(var/mob/M in oview(1,src))
						var/mob/O=src.Owner
						if(M==O&&M.Master_Of_Ama)
							return
						var/damage=round(O.Capacity*rand(1,2))
						M.DamageProc(damage,"Health",O);M.DamageProc(damage,"Stamina",O)

			spawn(600)
				del(src)
		Move()
			var/obj/Jutsu/Uchiha/AMATrail/Z=new()
			var/mob/O=src.Owner
			O.SusanooList.Add(Z)
			Z.loc=src.loc;Z.dir=src.dir;Z.Owner=src.Owner
			..()
	AMATrail
		icon='Icons/Jutsu/KatonTechniques.dmi'
		icon_state = "Amat Form"
		layer=MOB_LAYER+2
		density = 0
		New()
			flick("Amat Form",src)
			src.icon='Icons/Jutsu/KatonAmat.dmi'
			src.pixel_x+=rand(-2,2);src.pixel_y+=rand(-3,2)
			..()
			spawn()
				while(src)
					sleep(8)
					src.SoundEngine('SFX/FireSFX.wav',100)
					for(var/mob/M in oview(1,src))
						var/mob/O=src.Owner
						if(M==O&&M.Master_Of_Ama)
							return
						var/damage=round(O.Capacity*rand(1,2));M.DamageProc(damage,"Health",O);M.DamageProc(damage,"Stamina",O)

			spawn(300)
				del(src)
	AMAProjectile
		icon='Icons/Jutsu/KatonTechniques.dmi'
		icon_state = "AmaterasuProjectile"
		layer=MOB_LAYER+2
		density = 1
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(10)
					src.SoundEngine('SFX/FireSFX.wav',100)
			spawn(600)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(O&&M.Master_Of_Ama)
					src.loc=M.loc;return

				var/damage=round(O.Capacity*rand(25,50));M.DamageProc(damage,"Health",O);M.DamageProc(damage,"Stamina",O)

				src.loc=M.loc;del(src)
			if(istype(A,/obj/))
				return 0
		Move()
			src.AmaterasuFire(src.Owner)
			..()
		Del()
			src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner)
			..()
	WhiteAMAProjectile
		icon='Icons/Jutsu/KatonTechniques.dmi'
		icon_state="WhiteAmaProjectile"
		layer=MOB_LAYER+2
		density = 1
		var/Capacity=10
		New()
			..()
			spawn()
				while(src)
					sleep(10)
					src.SoundEngine('SFX/FireSFX.wav',100)

			spawn(600)
				del(src)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(O&&M.Master_Of_Ama)
					src.loc=M.loc;return

				var/damage=round(O.Capacity*rand(50,100))
				M.DamageProc(damage,"Health",O)
				M.DamageProc(damage,"Stamina",O)

				src.loc=M.loc;del(src)
			if(istype(A,/obj/))
				return 0
		Move()
			src.AmaterasuFire(src.Owner)
			..()
		Del()
			src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner);src.AmaterasuFire(src.Owner)
			..()
	Susanoo
		icon='Icons/Jutsu/Susanoo_AuraR.dmi'
		density=0
		layer=MOB_LAYER+3
		var/Color="Red"
		New()
			src.pixel_x=-32
			var/mob/O=src.Owner
			if(O.mangC=="itachi"||O.mangC=="izuna"||O.mangC=="gridlock")
				Color="Red"
			else
				Color="Blue"
			..()
			spawn()
				if(src.Color=="Blue")
					src.icon='Icons/Jutsu/Susanoo_AuraB.dmi'

				while(src)
					src.loc=O.loc
					if(src.Color=="Red")
						for(var/obj/Jutsu/A in oview(1,src))
							if(A.Owner!=src.Owner&&A.JutsuLevel>=1)
								del(A)
						if(prob(50))
							for(var/mob/A in oview(1,src))
								if(A!=src.Owner)
									var/damage=rand(1,500);A.DamageProc(damage/2,"Health",src.Owner);A.DamageProc(damage*rand(1,3),"Stamina",src.Owner)
					if(src.Color=="Blue")
						for(var/mob/A in oview(1,src))
							if(A!=src.Owner)
								var/damage=rand(1,500);A.DamageProc(damage/2,"Health",src.Owner);A.DamageProc(damage*rand(1,3),"Stamina",src.Owner)

						if(prob(50))
							for(var/obj/Jutsu/A in oview(1,src))
								if(A.Owner!=src.Owner&&A.JutsuLevel>=1)
									del(A)
					sleep(10)
	Susanoo_Bones
		icon='Icons/Jutsu/Susanoo_BonesR.dmi'
		density=1
		layer=MOB_LAYER+1
		var/Type="Red"
		New()
			src.pixel_x=-14
			var/mob/O=src.Owner
			if(O.mangC=="itachi"||O.mangC=="izuna"||O.mangC=="gridlock")
				Type="Red"
			else
				Type="Blue"
				src.icon='Icons/Jutsu/Susanoo_BonesB.dmi'
			..()
			spawn()
				while(src)
					src.loc=O.loc
					sleep(1)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				if(src.Owner==M)
					src.loc=M.loc
			if(isobj(A))
				var/obj/M=A
				if(M.name=="Susanoo Armor")
					src.loc=M.loc
	Susanoo_Armor
		icon='Icons/Jutsu/Susanoo_ArmorR.dmi'
		density=1
		layer=MOB_LAYER+4
		var/Type="Red"
		New()
			src.pixel_x=-32
			src.pixel_y=-16
			var/mob/O=src.Owner
			if(O.mangC=="itachi"||O.mangC=="izuna"||O.mangC=="gridlock")
				Type="Red"
			else
				Type="Blue"
				src.icon='Icons/Jutsu/Susanoo_ArmorB.dmi'
			..()
			spawn()
				while(src)
					src.loc=O.loc
					if(src.Type=="Red")
						for(var/obj/Jutsu/A in oview(1,src))
							if(A.Owner!=src.Owner&&A.JutsuLevel>=1)
								del(A)
					if(src.Type=="Blue")
						for(var/mob/A in oview(1,src))
							if(A!=src.Owner)
								var/damage=rand(1,500);A.DamageProc(damage/2,"Health",src.Owner);A.DamageProc(damage*rand(1,3),"Stamina",src.Owner)
					sleep(10)
		Bump(A)
			..()
			if(ismob(A))
				var/mob/M=A
				if(src.Owner==M)
					src.loc=M.loc
			if(ismob(A))
				var/obj/O=A
				if(O.name=="Susanoo Bones")
					src.loc=O.loc
obj/proc/AmaterasuFire(mob/M)
	var/obj/Jutsu/Uchiha/AmatFireStuff/A=new()
	A.loc=src.loc;A.pixel_x+=rand(1,8)
	A.pixel_y+=rand(1,8)
	A.icon='Icons/Jutsu/KatonTechniques.dmi'
	A.icon_state="AmatFire"
	if(src.icon_state=="WhiteAmaProjectile")
		A.icon_state="WhiteAmatFire"
	A.Owner=M



mob/proc
	Sharingan()
		if(src.Sharingan_Activated)
			src<<"You deactivate your Sharingan.";src.overlays-='REyes.dmi'
			src.Sharingan_Activated=0
			src.Mangekyo_Activated=0
			src.see_invisible=0;src.GenjutsuCounterMode=0;src.SharCounter=0;src.CopyMode=0;src.ChakraSight(0)
		else
			src<<"You activate your Sharingan."
			src.Sharingan_Activated=1;src.see_invisible=99
			src.ChakraSight(1)
			src.overlays-='REyes.dmi';src.overlays+='REyes.dmi'
			var/ChakraDrain=20
			for(var/obj/Passives/Clans/Uchiha/Sharingan_Adept/ar in src.Passives)
				ChakraDrain=0
			while(src.Sharingan_Activated)
				if(src.Sharingan_Controlling>0)
					if(src.Control<(src.Max_Control+(src.Max_Control*(src.Sharingan_Controlling/20))))
						src.Control=src.Max_Control+(src.Max_Control*(src.Sharingan_Controlling/20))

				if(src.Sharingan_Intensity>0)
					if(src.Capacity<(src.Max_Capacity+(src.Max_Capacity*(src.Sharingan_Intensity/20))))
						src.Capacity=src.Max_Capacity+(src.Max_Capacity*(src.Sharingan_Intensity/20))
				src.Chakra-=ChakraDrain
				sleep(rand(10,50))

	Mangekyo_Sharingan()
		if(src.Mangekyo_Activated)
			src<<"You deactivate your Mangekyo Sharingan.";src.overlays-='REyes.dmi'
			src.Mangekyo_Activated=0
			src.Sharingan_Activated=0
			src.see_invisible=0;src.GenjutsuCounterMode=0;src.SharCounter=0;src.CopyMode=0;src.ChakraSight(0)
		else
			if(src.Sharingan_Activated)
				src<<"Your eyes change into the legendary Mangekyo Sharingan."
				src.Mangekyo_Activated=1
				src.see_invisible=99
				src.overlays-='REyes.dmi';src.overlays+='REyes.dmi'
				var/ChakraDrain=50
				var/StaminaDrain=50
				var/VitalityDrain=50
				for(var/obj/Passives/Clans/Uchiha/Mangekyo_Stabilizer/ar in src.Passives)
					StaminaDrain=0
					VitalityDrain=0
				while(src.Mangekyo_Activated)
					src.Chakra-=ChakraDrain
					src.Stamina-=StaminaDrain
					src.Vitality-=VitalityDrain
					sleep(rand(10,50))

	Sharingancopy()
		if(!src.Sharingan_Activated)
			src<<"You need Sharingan on!";return
		else
			src<<"The next attack done by any ninja will be copied by you!";src.CopyMode=1
	GenjutsuCounter()
		if(!src.Sharingan_Activated)
			src<<"You need Sharingan on!";return
		else

			var/TimeLimit=100+(src.Genjutsu_Counter_Time);src<<"You have the ability to counter genjutsu for [TimeLimit/10] seconds.";src.GenjutsuCounterMode=1
			spawn(TimeLimit)
				src.GenjutsuCounterMode=0
	Konsui()
		if(!src.Sharingan_Activated)
			src<<"You need Sharingan on!";return
		if(src.firing||src.Frozen)
			return
		for(var/mob/M in get_step(src,src.dir))
			if(M.dir==(get_dir(M,src))&&usr.dir==(get_dir(src,M)))
				if(M.knockedout)
					src<<"They're currently knocked out!";return
				M<<"[src] looks deeply into your eyes, their eyes spinning rapidly!";src<<"You look deeply into [M]'s eyes!";var/SleepingCount=30
				while(SleepingCount>0)
					if(SleepingCount>10&&M.gencounter)
						view()<<"[M] uses Genjutsu Release to prevent [src]'s attack from working!";M.gencounter=0;SleepingCount=0;return
					if(SleepingCount==20)
						M<<"You feel rather tired."
					if(SleepingCount==10)
						M<<"You feel like you're going to collapse."
					if(SleepingCount<=10)
						M.Sprinting=0
					if(SleepingCount==1)
						M<<"You are way too tired, you are collapsing."
						M.Status="Asleep";M.icon_state="dead"
						M.StatusEffected=rand(25,60)
					SleepingCount-=1
					sleep(10)
			else
				usr<<"You need to make eye contact!";return
	Kasegui()
		if(!src.Sharingan_Activated)
			src<<"You need Sharingan on!";return
		if(src.firing)
			return
		if(src.Frozen)
			return

		var/Damage=src.Control
		var/mob/ST   //Specified Target     I defined these variables so that the mob or turf is not lost in runtime
											//By movement or other things
		var/Distance=1+src.Genjutsu_Eyes_Reach
		if(Distance<1) Distance=1
		var/turf/DM = get_steps(src,src.dir,Distance)  //Distance Marker
		var/a=0
		while(a<Distance&&!ST)
			a++
			DM = get_steps(src,src.dir,a)
			for(var/mob/M in DM)
				if(M!=src&&M.dir==(get_dir(M,src))&&src.dir==(get_dir(src,M))&&M.FrozenBind==""&&!M.knockedout)
					ST=M   //Catch the first mob in the line. If he makes eyecontact then he's caught
					//If not, then the jutsu ends because anyone behind him wouldn't make eyecontact period.
					break
		if(!ST)
			src<<"You couldn't make eye contact with anyone.";return
		ST.FrozenBind="Sharingan"
	//	var/b=(ST.GenjutsuSight+(ST.GenjutsuKnowledge/10))
	//	if(b<1) b=1
	//	Damage=(Damage/b)+src.Max_Control
		var/StartHealth=ST.Vitality
		var/image/A=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);A.icon_state="1";var/image/B=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);B.icon_state="2"
		var/image/C=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);C.icon_state="3";var/image/D=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);D.icon_state="4"
		var/image/E=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);E.icon_state="5";var/image/F=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);F.icon_state="6"
		var/image/G=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);G.icon_state="7";var/image/H=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);H.icon_state="8";var/image/I=image('Icons/Jutsu/GenjutsuTechniques.dmi',ST);I.icon_state="9"
		src<<A;src<<B;src<<C;src<<D;src<<F;src<<G;src<<H;src<<I
		if(ST.client) ST<<A;ST<<B;ST<<C;ST<<D;ST<<F;ST<<G;ST<<H;ST<<I
		sleep(18)
		ST.Stamina-=Damage
		src<<output("[ST] was hurt by the genjutsu!([Damage])","Attack")
		while(ST&&src&&ST.FrozenBind=="Sharingan")
			if(ST.Vitality>(StartHealth-100)&&src.Sharingan_Activated&&src.dir==(get_dir(src,ST)))
				var/ChakraDrain=100;src.Chakra-=ChakraDrain;ST.FrozenBind="Sharingan";src<<E;ST<<E;ST.firing=1;sleep(10)
				if(prob(10))
					ST.Stamina-=Damage/10;src<<output("[ST] was hurt by the genjutsu!([Damage/10])","Attack")
				if(src.Chakra<ChakraDrain)
					src<<"The bind on [ST] breaks!"
					ST.FrozenBind="";src.UnableToChargeChakra=0;step(src,ST.dir)
					for(var/image/x in src.client.images)
						if(x.icon=='Icons/Jutsu/GenjutsuTechniques.dmi')
							del(x)
					if(ST.client)
						for(var/image/c in ST.client.images)
							if(c.icon=='Icons/Jutsu/GenjutsuTechniques.dmi')
								del(c)
			else
				for(var/image/x in src.client.images)
					if(x.icon=='Icons/Jutsu/GenjutsuTechniques.dmi')
						del(x)
				if(ST.client)
					for(ST in src.view)
						for(var/image/x in ST.client.images)
							if(x.icon=='Icons/Jutsu/GenjutsuTechniques.dmi')
								del(x)
				src<<"You break the bind!";ST.firing=0;src.UnableToChargeChakra=0;ST.FrozenBind=""
	Mind_Genjutsu()
		usr.Target()
		if(usr.ntarget)
			return
		else
			var/mob/M=usr.target
			var/A=input(usr,"What do you want to make [M] think that they are hearing?",) as text
			var/B=input(usr,"Who is going to say it?",) as text
			M<<"<font face=trebuchet MS><b><font color=red>[B]<font color=white> Says: [html_encode(A)]</font></b>"
			usr<<"<font face=trebuchet MS><b><font color=red>[B]<font color=white> Says: [html_encode(A)]</font></b>"


	Amaterasu()
		src.Chakra-=1000;src.Stamina-=rand(100,250);src.Vitality-=rand(50,250)
		src.Handseals(50)
		if(src.HandsSlipped) return
		src.UsingAmaterasu=1;var/obj/Jutsu/Uchiha/AMA/K=new();K.loc=src.loc;K.dir=src.dir;K.name="[src]";K.Owner=src
		src.SusanooList.Add(K)
		while(src.UsingAmaterasu)
			src.Chakra-=100;src.Vitality-=100;src.Stamina-=100;sleep(100)
		src.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;src.client.eye=src;del(K)
	AmaterasuFire()
		var/obj/Jutsu/Uchiha/AmatFireStuff/A=new();A.loc=src.loc;A.pixel_x+=rand(1,8);A.pixel_y+=rand(1,8);A.icon='Icons/Jutsu/KatonTechniques.dmi';A.icon_state="AmatFire";A.Owner=src
		if(src.icon_state=="WhiteAmaProjectile")
			A.icon_state="WhiteAmatFire"
	ProjectileAmaterasu()
		src.Chakra-=1000;src.Stamina-=rand(500,1000);
		src.Handseals(50)
		if(src.HandsSlipped) return
		var/obj/Jutsu/Uchiha/AMAProjectile/K=new();K.loc=src.loc;K.dir=src.dir;K.name="[src]";K.Owner=src;walk(K,src.dir)
	WhiteProjectileAmaterasu()
		src.Chakra-=1000;src.Stamina-=rand(500,1000)
		src.Handseals(50)
		if(src.HandsSlipped) return
		var/obj/Jutsu/Uchiha/WhiteAMAProjectile/K=new();K.loc=src.loc;K.dir=src.dir;K.name="[src]";K.Owner=src;walk(K,src.dir)
	Tsukiyomi()
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		src.Handseals(10)
		if(src.HandsSlipped) return
		if(M.FrozenBind!="")
			M<<"They're already binded right now.";return
		if(M in oview(4))
			M<<"You're suddenly caught in a Genjutsu!";M.FrozenBind="Tsukiyomi"
			spawn(1)
				var/i=rand(80,100)
				while(i>0)
					sleep(1);M<<output("[src] slashes you!","Attack");M<<sound('SFX/Slice.wav',0);i--
			M.sight |= (SEE_SELF|BLIND);var/obj/A=new();A.icon='Icons/Jutsu/sharinganthing.dmi';A.screen_loc="10,10";A.layer=MOB_LAYER+1;M.client.screen+=A
			A.icon_state=src.mangC
			spawn(100)
				M.FrozenBind="";M.sight &= ~(SEE_SELF|BLIND)
				for(var/obj/C in M.client.screen)
					if(C.icon=='Icons/Jutsu/sharinganthing.dmi')
						del(C)
	Phase()
		src.Phasing=1;src<<"You begin to phase out of reality, things will shoot past you except close up attacks."
		while(src.Phasing)
			src.density=0;src.firing=1;src.Chakra-=75;sleep(50)
		src.density=1;src.firing=0
	Kamui()
		src.Target()
		if(src.ntarget)
			return
		var/mob/M=src.target
		if(get_dist(src,M)<=8)
			src.firing=1;src.Vitality-=rand(250,450);src<<"Your eyes feel strained.";M<<"<i>~Watch out! [src] is targetting you with his Mangekyou Sharingan!~</i>";src<<"You begin targeting [M] with your sharingan!";sleep(40)
			if(src.knockedout||src.Dead||!src.Mangekyo_Activated)
				return
			if(get_dist(src,M)<=2)
				if(!M.density)
					src<<"For some reason, they're not effected!?";return
				oview(src)<<"[src] uses his warp ability to blow a hole in [M]'s body!";M.CBleeding=1;M.Vitality=0;M.deathcount=100;M.Death(src)
			else
				view(src)<<"[src] missed hitting [M] with his warp ability!";var/recoile = round(src.Max_Vitality/4);src.Stamina-=recoile;src.Chakra-=recoile;sleep(10);src.firing=0
	Susanoo(Uses)
		if(Uses<100)
			src.Chakra-=1000;src.Stamina-=rand(500,800)
		src.Handseals(1)
		if(src.HandsSlipped) return
		var/obj/Jutsu/Uchiha/Susanoo/K=new()
		K.name="[src]";K.Owner=src;src.SusanooIn=1;K.loc=src.loc
		src.SusanooList.Add(K)
		walk_towards(K,src)
//		if(src.mangekyouC=="itachi") K.Type="Itachi"
//		if(src.mangekyouC=="sasuke") K.Type="Sasuke"
		while(src.SusanooIn)
			if(src.Capacity<src.Max_Capacity*2)
				src.Capacity+=rand(src.Max_Capacity*0.1,src.Max_Capacity*0.4)
			src.Chakra-=100;src.Stamina-=100;src.Sprinting=0
			if(prob(10))
				src.Bloody();src.Vitality-=250
			if(src.knockedout)
				src.SusanooIn=0
			sleep(100)
		for(var/obj/Jutsu/Uchiha/Susanoo/Kx in src.SusanooList)
			del(Kx)
		for(var/obj/Jutsu/Uchiha/Susanoo_Armor/Kx in src.SusanooList)
			del(Kx)
		for(var/obj/Jutsu/Uchiha/Susanoo_Bones/Kx in src.SusanooList)
			del(Kx)
mob/var/tmp/list/SusanooList=new