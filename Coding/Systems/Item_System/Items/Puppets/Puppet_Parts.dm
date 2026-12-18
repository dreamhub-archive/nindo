obj
	Inventory
		Items
			Puppet_Parts
				icon_state="Parts"
				DblClick()
					var/list/PuppetsList=list("")
					for(var/obj/Inventory/Items/Puppets/A in usr.Items)
						PuppetsList+=A
					var/obj/Inventory/Items/Puppets/AC = input("Which Puppet would you like to use this on?") in PuppetsList + list("Cancel")
					if(AC=="Cancel")
						return
					if(AC.Summoned)
						usr<<"You have to unsummon it to work on it.";return

					if(src.name=="Structure Enhancer"||src.name=="Structure Enhancer Lite"||src.name=="Structure Enhancer Gold")
						if(AC.BonusArmor>1000)
							usr<<"You've already reached the cap for enhancing the Structure of your Puppet. Perhaps there's something else you can do.";return

						AC.BonusHealth+=Amount
					if(src.name=="Armor Enhancer"||src.name=="Armor Enhancer Lite"||src.name=="Armor Enhancer Gold")
						if(AC.BonusArmor>1000)
							usr<<"You've already reached the cap for enhancing the Armor of your Puppet. Perhaps there's something else you can do.";return

						if(AC.BonusArmor>100)
							Amount=Amount/2
						if(AC.BonusArmor>200)
							Amount=Amount/2
						if(AC.BonusArmor>300)
							Amount=Amount/2
						if(AC.BonusArmor>400)
							Amount=Amount/2
						if(AC.BonusArmor>500)
							Amount=Amount/2
						if(AC.BonusArmor>600)
							Amount=Amount/2
						if(AC.BonusArmor>700)
							Amount=Amount/2
						if(AC.BonusArmor>800)
							Amount=Amount/2
						if(AC.BonusArmor>900)
							Amount=Amount/2
						if(AC.BonusArmor>1000)
							Amount=Amount/2

						AC.BonusArmor+=Amount
					if(src.name=="Power Enhancer"||src.name=="Power Enhancer Lite"||src.name=="Power Enhancer Gold")
						if(AC.BonusStrength>1000)
							usr<<"You've already reached the cap for enhancing the Strength of your Puppet. Perhaps there's something else you can do.";return

						if(AC.BonusStrength>500)
							AC.BonusStrength+=Amount/4
						if(AC.BonusStrength>200)
							AC.BonusStrength+=Amount/2
						else
							AC.BonusStrength+=Amount

					if(src.name=="Spiked Arms")
						if(istype(AC,/obj/Inventory/Items/Puppets/Hawk/))
							var/mob/Puppet/Hawk/ACC=AC;ACC.SpikedHands=1
						else if(istype(AC,/obj/Inventory/Items/Puppets/Talon/))
							var/mob/Puppet/Talon/ACC=AC;ACC.SpikedHands=1
						else
							usr<<"This Puppet does not support that feature.";return
					if(src.name=="Adjustable Room")
						src<<"Currently disabled, sorry.";return
						if(istype(AC,/obj/Inventory/Items/Puppets/Dragon/))
							var/obj/Inventory/Items/Puppets/Dragon/ACC=AC;ACC.AdjustableRoom=1
						else
							usr<<"This Puppet does not support that feature.";return
					if(src.name=="Light Blade Arms")
						if(istype(AC,/obj/Inventory/Items/Puppets/Hawk/))
							var/obj/Inventory/Items/Puppets/Hawk/ACC=AC;ACC.Blades=1

						if(istype(AC,/obj/Inventory/Items/Puppets/Talon/))
							var/obj/Inventory/Items/Puppets/Talon/ACC=AC;ACC.Blades=1
						else
							usr<<"This Puppet does not support that feature.";return
					if(src.name=="Medium Blade Arms")
						if(istype(AC,/obj/Inventory/Items/Puppets/Hawk/))
							var/obj/Inventory/Items/Puppets/Hawk/ACC=AC;ACC.Blades=2

						if(istype(AC,/obj/Inventory/Items/Puppets/Talon/))
							var/obj/Inventory/Items/Puppets/Talon/ACC=AC;ACC.Blades=2
						else
							usr<<"This Puppet does not support that feature.";return
					if(src.name=="Heavy Blade Arms")
						if(istype(AC,/obj/Inventory/Items/Puppets/Hawk/))
							var/obj/Inventory/Items/Puppets/Hawk/ACC=AC;ACC.Blades=3

						if(istype(AC,/obj/Inventory/Items/Puppets/Talon/))
							var/obj/Inventory/Items/Puppets/Talon/ACC=AC;ACC.Blades=3
						else
							usr<<"This Puppet does not support that feature.";return
					if(src.name=="Fast Return")
						AC.Fast_Return=1
					if(src.name=="Exploding Return")
						AC.ExplodingReturn=1
					if(src.name=="Stun Resister")
						AC.StunResister=1
					usr<<"[AC.BonusHealth] Bonus Health."
					usr<<"[AC.BonusArmor] Bonus Armor."
					usr<<"[AC.BonusStrength] Bonus Strength."
					del(src)

				Structure_Enhancer
					name="Structure Enhancer"
					Amount=50
					Price=10000
				Structure_Enhancer_Lite
					name="Structure Enhancer Lite"
					Amount=100
					Price=50000
				Structure_Enhancer_Gold
					name="Structure Enhancer Gold"
					Amount=500
					Price=100000
				Armor_Enhancer
					name="Armor Enhancer"
					Amount=25
					Price=10000
				Armor_Enhancer_Lite
					name="Armor Enhancer Lite"
					Amount=50
					Price=50000
				Armor_Enhancer_Gold
					name="Armor Enhancer Gold"
					Amount=500
					Price=100000
				Power_Enhancer
					name="Power Enhancer"
					Amount=50
					Price=10000
				Power_Enhancer_Lite
					name="Power Enhancer Lite"
					Amount=100
					Price=50000
				Power_Enhancer_Gold
					name="Power Enhancer Gold"
					Amount=200
					Price=100000
				Spiked_Arms
					Price=50000
				Adjustable_Room
					Price=50000
				Exploding_Return
					Price=50000
				Stun_Resister
					Price=50000
				Fast_Return
					Price=45000
				Light_Blade_Arms
					Price=50000
				Medium_Blade_Arms
					Price=75000
				Heavy_Blade_Arms
					Price=100000
