obj/Slots
	Skillcards
		Razor_Leaves
			icon_state="Razor Leaves"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(110,M)
				M.kamisoriha()
		Seasonal_Edged_Leaf
			name="Seasonal-Edged Leaf"
			icon_state="Seasonal Edged Leaf"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(210,M)
				M.Seasonal_Edged_Leaf()
		Razor_Leaves_Rotate
			icon_state="Razor Leaves Rotate"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M)
				M.Razor_Leaves_Rotate()
		Flower_Growth
			icon_state="Flower Growth"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(50,M)
				M.Flower_Growth()
		Flower_Chakra_Steal
			icon_state="Flower Chakra Steal"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(100,M)
				M.Flower_Chakra_Steal()



		Ivy_Entanglement
			icon_state="Ivy Entanglement"
			Target_Required=1
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(250,M)
				M.KusaBushi()
		Grass_Knot
			name="Grass-Knot"
			icon_state="Grass Knot"
			Target_Required=1
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(250,M)
				M.Grass_Knot()

		Ivy_Forest
			name="Ivy-Forest"
			icon_state="Ivy Forest"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(1200,M)
				M.Kusahayashi()


		Wood_Cage
			icon_state="Wood Cage"
			Target_Required=1
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(600,M)
				M.Wood_Cage()
		Wood_Barrier
			icon_state="Wood Barrier"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(100,M)
				M.Wood_Barrier()
		Wood_Spikes
			icon_state="Wood Spikes"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(450,M)
				M.WoodSpikes()
		Birth_Of_A_Dense_Woodland
			icon_state="Birth Of A Dense Woodland"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(600,M)
				M.JukaiKoutan()