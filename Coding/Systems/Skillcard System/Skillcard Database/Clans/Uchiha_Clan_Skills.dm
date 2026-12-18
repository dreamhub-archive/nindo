obj/Slots
	Skillcards
		Sharingan
			icon_state="Sharingan"
			Deactivate(mob/M)
				M.Sharingan()
				src.DelayIt(100,M)
				src.TurnedOn=0
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses+=1
				M.Sharingan()
		Mangekyo_Sharingan
			icon_state="Mangekyo Sharingan"
			Deactivate(mob/M)
				M.Mangekyo_Sharingan()
				M.Phasing=0;M.UsingAmaterasu=0;M.SusanooIn=0
				src.DelayIt(100,M)
				src.TurnedOn=0
			Activate(mob/M)
				if(!M.Sharingan_Activated)
					M<<"Sharingan needs to first be activated.";return
				src.TurnedOn=1
				src.Uses+=1
				M.Mangekyo_Sharingan()

		Sharingan_Copy
			icon_state="Sharingan Copy"
			Activate(mob/M)
				src.Uses++
				src.DelayIt(600,M)
				M.Sharingancopy()

		Genjutsu_Counter
			icon_state="Genjutsu Counter"
			BunshinAble=0
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M)
				M.GenjutsuCounter()
		Shackling_Stakes
			name="Demonic Illusion: Shackling Stakes"
			icon_state="Shackling Stakes"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(600,M)
				M.Kasegui()
		Hypnosis
			name="Demonic Illusion: Hypnosis"
			icon_state="Hypnosis"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(600,M)
				M.Konsui()



		Amaterasu
			icon_state="Amaterasu"
			BunshinAble=0
			Deactivate(mob/M)
				src.DelayIt(1200,M)
				M.UsingAmaterasu=0
				src.TurnedOn=0
			Activate(mob/M)
				if(!M.Mangekyo_Activated)
					M<<"Mangekyo Sharingan needs to be on!";return
				src.Uses+=1
				src.TurnedOn=1
				M.Amaterasu()
		Amaterasu_Projectile
			icon_state="Amaterasu"
			BunshinAble=0
			Activate(mob/M)
				if(!M.Mangekyo_Activated)
					M<<"Mangekyo Sharingan needs to be on!";return
				src.DelayIt(1200,M)
				src.Uses+=1
				M.ProjectileAmaterasu()
		White_Amaterasu
			icon_state="White Amaterasu"
			BunshinAble=0
			Activate(mob/M)
				if(!M.Mangekyo_Activated)
					M<<"Mangekyo Sharingan needs to be on!";return
				src.DelayIt(1200,M)
				src.Uses+=1
				M.WhiteProjectileAmaterasu()
		Susanoo
			icon_state="Susanoo"
			BunshinAble=0
			Deactivate(mob/M)
				if(M.SusanooIn)
					M.SusanooIn=0
					for(var/obj/Jutsu/Uchiha/Susanoo/Kx in M.SusanooList)
						del(Kx)
					for(var/obj/Jutsu/Uchiha/Susanoo_Armor/Kx in M.SusanooList)
						del(Kx)
					for(var/obj/Jutsu/Uchiha/Susanoo_Bones/Kx in M.SusanooList)
						del(Kx)
					src.DelayIt(1200,M)
				src.TurnedOn=0
			Activate(mob/M)
				if(!M.Mangekyo_Activated)
					M<<"Mangekyo Sharingan needs to be on!";return
				else
					src.Uses+=1
					src.TurnedOn=1
					M.Susanoo(src.Uses)
		Tsukiyomi
			icon_state="Tsukiyomi"
			Target_Required=1
			BunshinAble=0
			Activate(mob/M)
				if(!M.Mangekyo_Activated)
					M<<"Mangekyo Sharingan needs to be on!";return
				src.DelayIt(600,M)
				src.Uses+=1
				for(var/obj/Slots/Skillcards/Kamui_Warp/A in M.Techniques)
					A.DelayIt(300,M)
				M.Tsukiyomi()
		Kamui_Warp
			icon_state="Kamui Warp"
			Target_Required=1
			BunshinAble=0
			Activate(mob/M)
				if(!M.Mangekyo_Activated)
					M<<"Mangekyo Sharingan needs to be on!";return
				src.DelayIt(600,M)
				src.Uses+=1
				for(var/obj/Slots/Skillcards/Tsukiyomi/A in M.Techniques)
					A.DelayIt(300,M)
				M.Kamui()
		Kamui_Phase
			icon_state="Kamui Phase"
			Activate(mob/M)
				if(!M.Mangekyo_Activated&&!M.Phasing)
					M<<"Mangekyo Sharingan needs to be on!";return
				src.Uses+=1
				M.Phase()


mob/proc/SharinganCopy(Type,Uses)
	if(src.client)
		var/obj/Slots/Skillcards/A = new Type
		if(A)
			for(var/obj/Slots/Skillcards/B in src.Techniques)
				if(A.name==B.name)
					return
			src.Techniques+=A
			A:NonKeepable=1;A:Uses=Uses
			src<<"You have copied [A]!"
			src.CopyMode=0
