obj/Slots
	Skillcards
		Clone_Jutsu
			icon_state="Clone Jutsu"
			BunshinAble=0
			Activate(mob/M)
				M.Clone_Jutsu()
				src.DelayIt(100,M)
				src.Uses+=1
		Shadow_Clone_Jutsu
			icon_state="Shadow Clone Jutsu"
			BunshinAble=0
			Deactivate(mob/M)
				if(M.KBunshinOn)
					M.firing=0;M.KBunshinOn=0;M.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE
					M.client.eye=M;M.controlled=null
				src.TurnedOn=0
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)
				if(src.Uses<5000) src.DelayIt(350,M)
				src.Uses+=1
				src.TurnedOn=1
				M.Shadow_Clone_Jutsu()
		Multi_Shadow_Clone_Jutsu
			icon_state="Multi Shadow Clone Jutsu"
			BunshinAble=0
			Deactivate(mob/M)
				if(M.KBunshinOn)
					M.firing=0;M.KBunshinOn=0;M.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE
					M.client.eye=M;M.controlled=null
				src.TurnedOn=0
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)
				if(src.Uses<5000) src.DelayIt(350,M)
				src.Uses+=1
				src.TurnedOn=1
				M.Multi_Shadow_Clone()
		Shadow_Shuriken_Jutsu
			icon_state="Shadow Shuriken Jutsu"
			BunshinAble=0
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)
				if(src.Uses<5000) src.DelayIt(350,M)
				src.Uses+=1
				src.TurnedOn=1
				M.Shadow_Shuriken()
		Shadow_Clone_Explosion
			icon_state="Shadow Clone Explosion"
			BunshinAble=0
			Activate(mob/M)
				for(var/mob/A in oview(10))
					if(A.CopyMode) A.SharinganCopy(src.type,src.Uses)

				src.Uses+=1
				M.Shadow_Clone_Explosion()
				src.DelayIt(150,M,"Nin")
