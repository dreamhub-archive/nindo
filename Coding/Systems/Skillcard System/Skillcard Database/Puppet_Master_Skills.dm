obj/Slots
	Skillcards
		Puppet_Master
			name="Puppet Master"
			icon_state="Puppet Master"
			Activate(mob/M)
				src.Uses+=1
				M.PuppetMasterJutsu()
		Unsummon_Puppet_One
			name="Unsummon Puppet(1)"
			icon_state="Unsummon Puppet(1)"
			Activate(mob/M)
				src.Uses+=1
				M.ReturnPuppet("Keyboard")
		Unsummon_Puppet_Two
			name="Unsummon Puppet(2)"
			icon_state="Unsummon Puppet(2)"
			Activate(mob/M)
				src.Uses+=1
				M.ReturnPuppet("Mouse")


		Puppet_Body_Swap
			name="Body/Puppet Swap"
			icon_state="Body/Puppet Swap"
			Activate(mob/M)
				src.Uses+=1
				M.PositionSwap()
		Puppet_Body_View
			name="Body/Puppet View"
			icon_state="Body/Puppet View"
			Activate(mob/M)
				src.Uses+=1
				M.PuppetView()
		Puppet_Return
			icon_state="Puppet Return"
			Activate(mob/M)
				src.Uses+=1
				M.PuppetReturn()
