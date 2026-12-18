obj/Slots
	Skillcards
		Soap_Bubble_Jutsu
			icon_state="Soap Bubble Jutsu"
			Activate(mob/M)
				src.Uses+=1
				M.Soap_Bubble_Jutsu()
				src.DelayIt(20,M,"Nin")
		Soap_Bubble_Line
			icon_state="Soap Bubble Line"
			Activate(mob/M)
				src.Uses+=1
				M.Soap_Bubble_Jutsu("Line")
				src.DelayIt(30,M,"Nin")
		Soap_Bubble_Range
			icon_state="Soap Bubble Range"
			Activate(mob/M)
				src.Uses+=1
				M.Soap_Bubble_Jutsu("Range")
				src.DelayIt(50,M,"Nin")
		Super_Soap_Bubble
			icon_state="Super Soap Bubble"
			Activate(mob/M)
				src.Uses+=1
				M.Soap_Bubble_Jutsu("Super")
				src.DelayIt(50,M,"Nin")


		Soap_Bubble_Release
			icon_state="Soap Bubble Release"
			Activate(mob/M)
				src.Uses++
				M.Soap_Bubble_Release()
				src.DelayIt(20,M,"Nin")
		Bubble_Dome
			icon_state="Bubble Dome"
			Activate(mob/M)
				src.Uses++
				M.Bubble_Dome()
				src.DelayIt(50,M,"Nin")

		Pressure_Bubble
			icon_state="Pressure Bubble"
			Activate(mob/M)
				src.Uses++
				if(M.Bubble_Type=="Pressure")
					M<<"You arrange your chakra back to normal."
					M.Bubble_Type=""
				else
					M<<"You arrange your Chakra to create Pressure Bombs with your bubble."
					M.Bubble_Type="Pressure"
		Slime_Bubble
			icon_state="Slime Bubble"
			Activate(mob/M)
				src.Uses++
				if(M.Bubble_Type=="Slime")
					M<<"You arrange your chakra back to normal."
					M.Bubble_Type=""
				else
					M<<"You arrange your Chakra to create Slime Bombs with your bubble."
					M.Bubble_Type="Slime"
