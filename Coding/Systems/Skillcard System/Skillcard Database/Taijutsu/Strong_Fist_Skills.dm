obj/Slots
	Skillcards
		Shadow_of_the_Dancing_Leaf
			icon_state="Shadow Of The Dancing Leaf"
			Target_Required=1
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(200,usr,"Tai")
				src.Uses+=1
				M.Shadow_of_the_Dancing_Leaf()


		Leaf_Gale
			icon_state="Leaf Gale"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(150,usr,"Tai")
				src.Uses+=1
				M.Leaf_Gale()

		Leaf_Whirlwind
			icon_state="Leaf Whirlwind"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(230,usr,"Tai")
				src.Uses+=1
				M.Leaf_Whirlwind()
		Leaf_Great_Whirlwind
			icon_state="Leaf Great Whirlwind"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(450,usr,"Tai")
				src.Uses+=1
				M.Leaf_Whirlwind(1)

		Leaf_Rising_Wind
			icon_state="Leaf Rising Wind"
			Activate(mob/M)

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(230,usr,"Tai")
				src.Uses+=1
				M.Leaf_Rising_Wind()
