obj/Inventory
	Items
		Puppets
			icon_state="Scroll"
			var
				BonusHealth=0
				BonusArmor=0
				BonusStrength
				tmp/Summoned=0
				tmp/Delay=0
				StunResister=0
				ExplodingReturn=0
				PuppetControlType=1
				Fast_Return=0
			verb/Rename()
				NamingPuppet
				var/characterfirstname=input(usr,"What would you like to rename your Puppet?","Name")
				if(length(characterfirstname)<1)
					alert(usr,"It must be longer than 1 letter!")
					goto NamingPuppet
				if(length(characterfirstname)>15)
					alert(usr,"It must be shorter than 15 letters!")
					goto NamingPuppet
				src.name=characterfirstname


//The actual Puppet Models below.
			Dragon
				Description="The Dragon Puppet Model. This Puppet is designed to be quite the beast."
				Price=100000
				var
					AdjustableRoom=0
					FireBreathing=0
					Spikes=0
			Hawk
				Description="A very versatile Puppet, designed very much like the Talon but controlled differently."
				Price=10000
				var
					SpikedHands=0
					Blades=0
			Talon
				Description="A very versatile Puppet, designed very much like the Hawk but controlled differently."
				PuppetControlType=2
				Price=25000
				var
					SpikedHands=0
					Blades=0