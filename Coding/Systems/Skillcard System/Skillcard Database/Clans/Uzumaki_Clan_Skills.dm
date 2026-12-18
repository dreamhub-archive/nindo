obj/Slots
	Skillcards
		Hand_Of_Nature
			icon_state="Hand Of Nature"
			Target_Required=1
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M,"Nin")
				src.Uses+=1
				M.LeafBind()