obj/Slots
	Skillcards
		Hunger
			icon_state="Hunger"
			Target_Required=1
			Activate(mob/M)
				if(M.CastingGenjutsu)
					return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(350,M,"Gen")
				src.Uses+=1
				M.GenjutsuProc("Kiga","Affect","Target",100,10,10,25,rand(20,40)+M.Control,1)
		Thirst
			icon_state="Thirst"
			Target_Required=1
			Activate(mob/M)
				if(M.CastingGenjutsu)
					return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(350,M,"Gen")
				src.Uses+=1
				M.GenjutsuProc("Nodono Kawaki","Affect","Target",100,10,10,25,rand(20,40)+M.Control,1)
		Daze
			icon_state="Daze"
			Target_Required=1
			Activate(mob/M)
				if(M.CastingGenjutsu)
					return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(350,M,"Gen")
				src.Uses+=1
				M.GenjutsuProc("Gyaku Bijon","Affect","Target",100,10,10,25,rand(20,40)+M.Control,1)
		Bringer_Of_Darkness
			icon_state="Bringer Of Darkness"
			Target_Required=1
			Activate(mob/M)
				if(M.CastingGenjutsu)
					return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M,"Gen")
				src.Uses+=1
				M.GenjutsuProc("Kokuangyo","Affect","Target",500,10,15,25,M.Control,0)

		Blizzard_Storm_Illusion
			icon_state="Blizzard Storm Illusion"
			Target_Required=1
			Activate(mob/M)
				if(M.CastingGenjutsu)
					return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(600,M,"Gen")
				src.Uses+=1
				M.GenjutsuProc("Burizado","Affect","Target",300,10,10,75,M.Control+rand(40,80),1)
		Temple_Of_Nirvana
			icon_state="Temple of Nirvana"
			Target_Required=1
			Activate(mob/M)
				if(M.CastingGenjutsu)
					return

				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.DelayIt(550,M,"Gen")
				src.Uses+=1
				M.GenjutsuProc("Nemurihane",,"Area",250,,,,,)