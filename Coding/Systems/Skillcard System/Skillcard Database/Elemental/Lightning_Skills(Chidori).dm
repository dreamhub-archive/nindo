obj/Slots
	Skillcards
		Chidori
			icon_state="Chidori"
			Activate(mob/M)
				src.DelayIt(600,M)
				src.Uses+=1
				M.Chidoriz(0)
		Chidori_Nagashi
			icon_state="Chidori Nagashi"
			name = "Chidori Nagashi"
			Activate(mob/M)
				src.DelayIt(500,M)
				src.Uses+=1
				M.ChidoriNagashi()
		Chidori_Needles
			icon_state="Chidori Needles"
			Activate(mob/M)
				if(!M.Chidori_Shape_Mastery&&!M.Chidorion)
					M<<"You need to turn on Chidori to use this technique!";return
				src.DelayIt(150,M)
				src.Uses+=1
				M.ChidoriSenbon()
		Chidori_Spear
			icon_state="Chidori Spear"
			Activate(mob/M)
				if(!M.Chidori_Shape_Mastery&&!M.Chidorion)
					M<<"You need to turn on Chidori to use this technique!";return
				src.DelayIt(650,M)
				src.Uses+=1
				M.ChidoriEisou()
		Raikiri
			icon_state="Raikiri"
			Activate(mob/M)
				src.DelayIt(600,M)
				src.Uses+=1
				M.Chidoriz(1)
		Raikiri_Wolf
			icon_state="Raikiri Wolf"
			Activate(mob/M)
				if(!M.Chidori_Shape_Mastery&&!M.Raikirion)
					M<<"You need to turn on Raikiri to use this technique!";return
				src.DelayIt(380,M)
				src.Uses+=1
				M.RaikiriWolf()