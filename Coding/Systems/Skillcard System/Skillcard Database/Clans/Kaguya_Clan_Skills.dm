obj/Slots
	Skillcards
		Left_Bone_Blade
			icon_state="Left Bone Blade"
			Deactivate(mob/M)
				src.TurnedOn=0
				src.DelayIt(100,M)
		//		M.ByakuganOn()
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Left_Bone_Blade()
		Right_Bone_Blade
			icon_state="Right Bone Blade"
			Deactivate(mob/M)
				src.TurnedOn=0
				src.DelayIt(100,M)
		//		M.ByakuganOn()
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Right_Bone_Blade()


		Bone_Claw
			icon_state="Bone Claw"
			Deactivate(mob/M)
				src.TurnedOn=0
				src.DelayIt(100,M)
		//		M.ByakuganOn()
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
		//		M.ByakuganOn()



		Iron_Defense
			icon_state="Iron Defense"
			Deactivate(mob/M)
				M.BoneMembrane=0
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Iron_Defense()

		Bone_Spikes
			icon_state="Bone Spikes"
			Deactivate(mob/M)
				src.TurnedOn=0
				src.DelayIt(100,M)
				M.Bone_Spikes=0;M<<"You withdraw the Spikes back into your Body."
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Bone_Spikes=1
				M<<"You cover your Body in Spikes of Bones. While in this form, your Bones can not go over 80."


		Bone_Darts
			icon_state="Bone Darts"
			BunshinAble=0
			Activate(mob/M)
				src.DelayIt(300,M)
				src.Uses+=1
				M.Bone_Darts(src.Uses)
		Bone_Bullets
			icon_state="Bone Bullets"
			BunshinAble=0
			Activate(mob/M)
				if(M.FrozenBind=="Shibari")
					return
				if(!M.Quick_Draw)
					src.DelayIt(100,M)
				src.Uses+=1
				M.Bone_Bullets()


		Dance_Of_The_Seedling_Ferns
			icon_state="Dance Of The Seedling Ferns"
			BunshinAble=0
			Activate(mob/M)
				src.DelayIt(1200,M)
				src.Uses+=1
				M.Dance_Of_The_Seedling_Ferns()