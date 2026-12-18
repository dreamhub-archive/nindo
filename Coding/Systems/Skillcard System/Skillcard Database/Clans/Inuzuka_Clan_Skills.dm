obj/Slots
	Skillcards
		Man_Beast_Clone
			icon_state="Man Beast Clone"
			Deactivate(mob/M)
				src.TurnedOn=0
				M.JuujinBunshin()
				src.DelayIt(200,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.JuujinBunshin()
		Passing_Fang
			icon_state="Passing Fang"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(200,M)
				M.Tsuuga()
		Fang_Over_Fang
			icon_state="Fang Over Fang"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M)
				M.Gatsuuga()