obj/Slots
	Skillcards
		Ground_Thorns
			icon_state="Ground Thorns"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(250,M,"Nin")
				src.Uses+=1
				M.Ground_Thorns()


		Double_Suicide_Decapitation
			icon_state="Double Suicide Decapitation"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M,"Nin")
				src.Uses+=1
				M.Double_Suicide_Decapitation()


		Earth_Dumpling
			icon_state="Earth Dumpling"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(250,M,"Nin")
				src.Uses+=1
				M.DotonDoryoDangoz()
		Erupting_Rock_Cannon
			icon_state="Erupting Rock Cannon"
			Activate(mob/M)

				src.DelayIt(250,M,"Nin")
				src.Uses+=1
				M.DotonDoryoDangoz(2)

		Earth_Dragon
			icon_state="Earth Dragon"
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(450,M,"Nin")
				src.Uses+=1
				M.DotonDoryuudanTechnique()
		Hiding_Like_A_Mole
			icon_state="Hiding Mole"
			Activate(mob/M)
				if(M.Mogu)
					M.density=1;M.layer=M.SavedLayer;M.Frozen=0;M.firing=0;M.Mogu=0
					M.CreateCrator();M.Mogu=0;src.DelayIt(450,M);return
				else
					if(M.FrozenBind=="Wire")
						src.DelayIt(150,M)
						return

					src.Uses+=1
					M.Moguragakureno()

		Earth_Flow_River
			icon_state="Earth Flow River"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M)
				src.Uses+=1
				M.DoryuuTaiga()


		Swamp_Of_The_Underworld
			icon_state="Swamp"
			Activate(mob/M)
				src.DelayIt(1200,M)
				src.Uses+=1
				M.DotonYomuNuma(src.Uses)


		Swamp_Brambles
			icon_state="Swamp Brambles"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(300,M)
				src.Uses+=1
				M.SwampBrambles()

		Mass_Rock_Collision_Gathering
			icon_state="Rock Bind"
			Target_Required=1
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(1200,M)
				src.Uses+=1
				M.TsuchiWana()

		Mud_Overturn
			icon_state="Mud Overturn"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(150,M)
				src.Uses+=1
				M.DotonDorukiGaeshi()
		Move_Stopper
			icon_state="Move Stopper"
			Target_Required=1
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M)
				src.Uses+=1
				M.MoveStopper()
		Earth_Protective_Wall
			icon_state="Earth Protective Wall"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(150,M)
				src.Uses+=1
				M.Earth_Protective_Wall()

		Earth_Wall
			icon_state="Earth Wall"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(650,M)
				src.Uses+=1
				M.DotonWall()


		Earth_Cage
			icon_state="Earth Cage"
			Target_Required=1
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M)
				M.Earth_Cage()

		Earth_Cave
			icon_state="Earth Cave"
			Deactivate(mob/M)
				M.DotonDorouDomu()
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(650,M)
				src.Uses+=1
				src.TurnedOn=1
				M.DotonDorouDomu()

		Earth_Crush
			icon_state="Earth Crush"
			Target_Required=1
			BunshinAble=0
			Deactivate(mob/M)
				src.DelayIt(1200,M)
				M.DotonCrush()
			Activate(mob/M)

				//for(var/mob/A in oview(10))
				//	if(A.CopyMode)
				//		A.SharinganCopy(src.type,src.Uses)

				src.Uses+=1
				src.TurnedOn=1
				if(src.TurnedOn)
					src.Deactivate(M);return
				M.DotonCrush()

/*
		Rock_Wall
			icon_state="Mud Overturn"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(150,M)
				src.Uses+=1
				M.RockWall(Uses)

		Rock_Ball
			icon_state="Rockball"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(250,M)
				src.Uses+=1
				M.RockBall(Uses)*/