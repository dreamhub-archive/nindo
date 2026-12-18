obj/Slots
	Skillcards
		Origami_Bird_Projectile
			icon_state="Origami Bird Projectile"
			BunshinAble=0
			Activate(mob/M)
				src.Uses+=1
				M.Origami_Bird_Projectile()
				src.DelayIt(20,M,"Nin")
		Origami_Spider_Projectile
			icon_state="Origami Spider Projectile"
			BunshinAble=0
			Activate(mob/M)
				src.Uses+=1
				M.Origami_Spider_Projectile()
				src.DelayIt(50,M,"Nin")


		Paper_Style_Dance
			icon_state="Paper Style Dance"
			BunshinAble=0
			Deactivate(mob/M)
				M.PaperStyleDance=0
				src.DelayIt(300,M,"Nin")
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses+=1
				M.PaperStyleDance()
		Origami_Shuriken
			icon_state="Origami Shuriken"
			Activate(mob/M)
				src.DelayIt(100,M,"Nin")
				src.Uses+=1
	//			M.Paper_Shuriken()
		Origami_Shuriken_Craft
			icon_state="Origami Shuriken Craft"
			Activate(mob/M)
				src.DelayIt(100,M,"Nin")
				src.Uses+=1
	//			M.Paper_Shuriken()

		Paper_Butterflies
			icon_state="Paper Butterflies"
			var/ButterfliesAreOut=0
			Activate(mob/M)
				src.Uses+=1
		//		M.Paper_Butterflies(src.Uses)
				src.DelayIt(600,M,"Nin")
		Butterfly_Dance
			icon_state="Butterfly Dance"
			var/ButterfliesAreOut=0
			Activate(mob/M)
				src.Uses+=1
		//		M.Butterfly_Dance()
				src.DelayIt(600,M,"Nin")
		Paper_Spear
			name="Paper Spear"
			icon_state="Paper Spear"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M,"Nin")
		//		M.Divine_Spear()