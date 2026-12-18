obj/Slots
	Skillcards
		Suction_Thirst
			icon_state="Suction Thirst"
			Activate(mob/M)
				src.DelayIt(15,M)
				src.Uses+=1
				M.BloodDrain()
		Blood_Shot
			icon_state="Blood Shot"
			Activate(mob/M)
				src.DelayIt(15,M)
				src.Uses+=1
				M.Blood_Shot()
		Blood_Pulse
			icon_state="Blood Pulse"
			Activate(mob/M)
				src.DelayIt(15,M)
				src.Uses+=1
				M.Blood_Pulse()
		Blood_Clone
			icon_state="Blood Clone"
			Activate(mob/M)
				src.DelayIt(15,M)
				src.Uses+=1
				M.Blood_Clone()
		Flow_Of_The_Living_Blood
			icon_state="Flow Of The Living Blood"
			Activate(mob/M)
				src.DelayIt(15,M)
				src.Uses+=1
				M.Flow_Of_The_Living_Blood()

		Left_Sword_Of_Blood
			icon_state="Left Sword Of Blood"
			Deactivate(mob/M)
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Sword_Of_Blood("Left")
		Right_Sword_Of_Blood
			icon_state="Right Sword Of Blood"
			Deactivate(mob/M)
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Sword_Of_Blood("Right")
		Sword_To_Shield_Front
			icon_state="Sword To Shield Front"
			Activate(mob/M)
				src.DelayIt(300,M)
				src.Uses+=1
				M.Sword_To_Shield("Front")
		Sword_To_Shield_Back
			icon_state="Sword To Shield Back"
			Activate(mob/M)
				src.DelayIt(300,M)
				src.Uses+=1
				M.Sword_To_Shield("Back")
		Left_Filling_Sword
			icon_state="Left Filling Sword"
			Deactivate(mob/M)
				for(var/obj/Inventory/Weapons/A in M.WeaponInLeftHand)
					if(A.name=="Blood Sword"&&A.Effect=="Blood Refill")
						M<<"You retract your chakra on your Blood Sword."
				src.TurnedOn=0
				src.DelayIt(300,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Filling_Sword("Left")
		Right_Filling_Sword
			icon_state="Right Filling Sword"
			Deactivate(mob/M)
				for(var/obj/Inventory/Weapons/A in M.WeaponInRightHand)
					if(A.name=="Blood Sword"&&A.Effect=="Blood Refill")
						M<<"You retract your chakra on your Blood Sword."
				src.TurnedOn=0
				src.DelayIt(300,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Filling_Sword("Right")

		First_Seal
			name="1st Seal: Chakra Rejuvication"
			icon_state="1stSeal"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(600,M)
				M.FirstSeal()
		Second_Seal
			name="2nd Seal: Vampire"
			icon_state="2ndSeal"
			Deactivate(mob/M)
				if(usr.Banpaia)
					usr.Banpaia=0
				usr<<"You deactivate the second seal, your muscles tighten up, and your movement returns to normal.."
				src.TurnedOn=0
				src.DelayIt(600,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.SecondSeal()
		Third_Seal
			name="3rd Seal: Blood Waterfall"
			icon_state="3rdSeal"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(600,M)
				M.ThirdSeal()
		Fourth_Seal
			name="4th Seal: Control of One's Blood"
			icon_state="4thSeal"
			Target_Required=1
			Deactivate(mob/M)
				src.TurnedOn=0
				M.KetsuekiDrain=0
				src.DelayIt(1200,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.FourthSeal()


//Fourth Seal Techniques
		Blood_Siphon
			icon_state="Blood Siphon"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.KetsuekiDraind=""
				src.DelayIt(1200,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Blood_Siphon()
		Pressure_Of_The_Depths
			icon_state="Pressure Of The Depths"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(1200,M)
				M.Pressure_Of_The_Depths()