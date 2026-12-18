obj/Slots
	Skillcards
		Morning_Peacock
			icon_state="Morning Peacock"
			BunshinAble=0
			Deactivate(mob/M)
				M.Morning_Peacock()
				src.DelayIt(100,M)
				src.TurnedOn=0
			Activate(mob/M)
				M.Morning_Peacock()
				src.TurnedOn=1
				src.Uses+=1

		Morning_Star
			icon_state="Morning Star"
			BunshinAble=0
			Activate(mob/M)
				if(!M.KujakuMyouhouon&&!M.Peacock_Technique_Mastery)
					M<<"You must have Morning Peacock on!";return

				src.DelayIt(100,M)
				src.Uses+=1
				M.Morning_Star()
		Star_Bind
			icon_state="Star Bind"
			NonKeepable=1
			BunshinAble=0
			Activate(mob/M)
				if(!M.KujakuMyouhouon&&!M.Peacock_Technique_Mastery)
					M<<"You must have Morning Peacock on!";return

				src.DelayIt(300,M)
				src.Uses+=1
				M.Star_Bind()
		Peacock_Feathers
			icon_state="Peacock Feathers"
			NonKeepable=1
			BunshinAble=0
			Activate(mob/M)
				if(!M.KujakuMyouhouon&&!M.Peacock_Technique_Mastery)
					M<<"You must have Morning Peacock on!";return

				src.DelayIt(350,M)
				src.Uses+=1
				M.Peacock_Feathers()
		Star_Wall
			icon_state="Star Wall"
			NonKeepable=1
			BunshinAble=0
			Activate(mob/M)
				if(!M.KujakuMyouhouon&&!M.Peacock_Technique_Mastery)
					M<<"You must have Morning Peacock on!";return

				src.DelayIt(450,M)
				M.Star_Wall()
		Peacock_Capture
			icon_state="Peacock Capture"
			NonKeepable=1
			BunshinAble=0
			Target_Required=1
			Activate(mob/M)
				if(!M.KujakuMyouhouon&&!M.Peacock_Technique_Mastery)
					M<<"You must have Morning Peacock on!";return

				src.DelayIt(450,M)
				M.Peacock_Capture()