obj/Slots
	Skillcards
		Summon_Destruction_Bugs
			icon_state="Summon Destruction Bugs"
			Activate(mob/M)
				src.DelayIt(10,M)
				src.Uses+=1
				M.SummonKonchuu()
		Unsummon_Destruction_Bugs
			name="Dismiss Destruction Bugs"
			icon_state="Unsummon Destruction Bugs"
			Activate(mob/M)
				M.unsummonkonchuu()
		Place_Bug
			icon_state="Place Bug"
			Activate(mob/M)
				src.DelayIt(200,M)
				src.Uses+=1
				M.Placekonchuu()
		UnPlaceBug
			name="Take-Off Bug"
			icon_state="Take-Off Bug"
			Activate(mob/M)
				src.Uses+=1
				M.DestroyKonchuu()
		Destruction_Bug_Tracking
			icon_state="Destruction Bug Tracking"
			Activate(mob/M)
				src.DelayIt(350,M)
				src.Uses+=1
				M.Konchuutracking()
		Destruction_Bug_Drain
			icon_state="Destruction Bug Drain"
			Activate(mob/M)
				src.Uses+=1
				M.KonchuuDrain()



		NanoMite_Burst
			icon_state="NanoBurst"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(50,M,"Clan")
				M.SpecialSwarm(Mode="Health",Controllable=0,Number=1,Line=0,Circle=0,RequiredBugs=20)
		NanoMite_Swarm
			name="NanoMite Swarm"
			icon_state="NanoSwarm"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(250,M,"Clan")
				M.SpecialSwarm(Mode="Health",Controllable=0,Number=1,Line=1,Circle=0,RequiredBugs=200)
		NanoMite_Gathering
			icon_state="NanoGathering"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(650,M,"Clan")
				M.SpecialSwarm(Mode="Health",Controllable=1,Number=1,Line=0,Circle=1,RequiredBugs=4000)
		NanoMite_Omni_Burst
			name="NanoMite Omni Burst"
			icon_state="NanoOmni"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(450,M,"Clan")
				M.SpecialSwarm(Mode="Health",Controllable=0,Number=1,Line=0,Circle=1,RequiredBugs=1600)
		NanoMite_Medic_Swarm
			name="NanoMite Medic Swarm"
			icon_state="NanoSwarmHeal"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(450,M,"Clan")
				M.SpecialSwarm(Mode="Health Heal",Controllable=1,Number=3,Line=0,Circle=0,RequiredBugs=1500)
/*
	KekkaiSheild
		name="Kikaichuu Shield"
		icon_state="KekkaiSheild"
		Activate(mob/M)
			src.Uses+=1
			if(M.UsingBugShield)
				M.UsingBugShield=0
				for(var/mob/Bugs/BugShield/B in world)
					if(B.Owner==usr)
						walk_towards(B,M)
						spawn(40)
							if(B)
								del(B)
				src.DelayIt(300,M)
				return
			if(prob(15))
				M.BugMastery+=0.1;if(M.BugMastery>50) M.BugMastery=50
			if(prob(15))
				if(M.BugMastery>=50)
					M.BugKeeper+=0.1
			M.KonchuuShield()
	MushiDama
		name="Insect Sphere"
		icon_state="MushiDama"
		Activate(mob/M)
			src.Uses+=1
			if(prob(15))
				M.BugMastery+=0.1;if(M.BugMastery>50) M.BugMastery=50
			if(prob(15))
				if(M.BugMastery>=50)
					M.BugKeeper+=0.1
			src.DelayIt(300,M)
			M.MushiDama()
	KekkaiKonchuuBunshin
		name="Insect Clone Jutsu"
		icon_state="MushiBunshin"
		Activate(mob/M)
			if(prob(15))
				M.BugMastery+=0.1;if(M.BugMastery>50) M.BugMastery=50
			if(prob(15))
				if(M.BugMastery>=50)
					M.BugKeeper+=0.1
			src.Uses+=1
			src.DelayIt(300,M)
			M.KekkaiKonchuuBunshinnoJutsu()
	KekkaiArashi
		name="Insect Storm"
		icon_state="KekkaiArashi"
		Activate(mob/M)
			if(prob(15))
				M.BugMastery+=0.1;if(M.BugMastery>50) M.BugMastery=50
			if(prob(15))
				if(M.BugMastery>=50)
					M.BugKeeper+=0.5
			src.Uses+=1
			src.DelayIt(300,M)
			M.KekkaiArashi()*/