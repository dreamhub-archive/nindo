obj/Slots
	Skillcards
		Chakra_To_Feet
			icon_state="Chakra To Feet"
			Activate(mob/M)
				src.TurnedOn=1
				src.Uses+=1
				M.Chakra_To_Feet()
			Deactivate(mob/M)
				M.ChakraToFeet=0
				src.DelayIt(10,M)
				src.TurnedOn=0

		Body_Flicker_Jutsu
			icon_state="Body Flicker Jutsu"
			Activate(mob/M)
				if(M.icon_state=="JyuukenStance")
					return
				if(!M.ChakraToFeet)
					M<<"You must first put Chakra to your Feet.";return
				M.Body_Flicker_Jutsu()
				if(!M.Speeding)
					src.DelayIt(30,M)
				else
					src.DelayIt(18,M)
				M.Body_Flicker_Jutsu()
				src.Uses+=1
		Leaf_Flicker
			icon_state="Leaf Flicker"
			Activate(mob/M)
				if(!M.ChakraToFeet)
					M<<"You must first put Chakra to your Feet.";return
				M.Leaf_Body_Flicker()
				if(!M.Speeding)
					src.DelayIt(25,M)
				else
					src.DelayIt(18,M)
				src.Uses+=1

		Transformation_Jutsu
			icon_state="Transformation Jutsu"
			Target_Required=1
			Deactivate(mob/M)
				M.Exit_Henge()
				src.DelayIt(100,M)
			Activate(mob/M)
				M.Transformation_Jutsu()
				src.Uses+=1
				src.TurnedOn=1
		Subsitution_Jutsu
			icon_state="Subsitution Jutsu"
			Deactivate(mob/M)
				if(M.invisibility>0)
					M.invisibility=0
					M.firing=0
			Activate(mob/M)
				M.Subsitution_Jutsu()
				src.DelayIt(100,M)
				src.Uses+=1


		Sense_Of_Smell
			icon_state="Sense Of Smell"
			Activate(mob/M)
				M.Sense_Of_Smell()
				src.DelayIt(100,M)
				src.Uses+=1
		Wolf_Nose
			icon_state="Wolf Nose"
			Target_Required=1
			Activate(mob/M)
				M.Wolf_Nose()
				src.DelayIt(50,M)
				src.Uses+=1
		Man_Beast_Claws
			icon_state="Cat Claws"
			Deactivate(mob/M)
				M.Man_Beast_Claws()
				src.DelayIt(100,M)
				src.TurnedOn=0
			Activate(mob/M)
				M.Man_Beast_Claws()
				src.TurnedOn=1
				src.Uses+=1
		Four_Legged_Technique
			icon_state="Four Legged Technique"
			Deactivate(mob/M)
				M.Four_Legged_Technique()
				src.DelayIt(100,M)
				src.TurnedOn=0
			Activate(mob/M)
				M.Four_Legged_Technique()
				src.TurnedOn=1
				src.Uses+=1
		Howl_Of_The_Beast
			icon_state="Howl Of The Beast"
			Activate(mob/M)
				M.Howl_Of_The_Beast()
				src.DelayIt(250,M)
				src.Uses+=1
		Roar_Of_The_Beast
			icon_state="Roar Of The Beast"
			Activate(mob/M)
				M.Howl_Of_The_Beast()
				src.DelayIt(250,M)
				src.Uses+=1

		Toad_Oil_Create
			icon_state="Toad Oil Create"
			Activate(mob/M)
				M.Toad_Oil_Create()
				src.DelayIt(50,M)
				src.Uses+=1
		Toad_Oil_Spit
			icon_state="Toad Oil Spit"
			Activate(mob/M)
				if(M.ToadOil<1)
					M<<"You don't have enough Toad Oil Produced!";return
				M.Toad_Oil_Spit()
				src.DelayIt(100,M)
				src.Uses+=1