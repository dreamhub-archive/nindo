obj/Slots
	Skillcards
		Create_Samahade
			icon_state="Create Samahade"
			Activate(mob/M)
				for(var/obj/Inventory/Weapons/Swords/Tier_Three/Samahade/D in M.Weapons)
					M<<"You've already created your Samahade.";return
				src.Uses+=1
				src.DelayIt(1200,M)
				M<<"You begin to form the Samahade in your Stomach. It'll take a while."
				spawn(600)
					M<<"The Samahade emits from your mouth! It has been added into your Inventory. This weapon will automatically upgrade with your Passives, without you having to create a new one!"
					var/obj/Inventory/Weapons/Swords/Tier_Three/Samahade/T=new();usr.Weapons+=T
		Samahade_Chakra_Replenish
			icon_state="Samahade Chakra Replenish"
			Deactivate(mob/M)
				M<<"You stop draining Chakra from the Samahade."
				src.TurnedOn=0
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M<<"You begin to drain the Chakra from your Samahade. As long as its equipped and has chakra, you'll drain its Chakra."
				while(src.TurnedOn)
					if(M.Chakra<M.Max_Chakra)
						for(var/obj/Inventory/Weapons/Swords/Tier_Three/Samahade/D in M.Weapons)
							if(D.Equipped)
								if(M.SamahadeAbsorbedChakra>0)
									var/rr=rand(50,200)
									M.Chakra+=rr
									M.SamahadeAbsorbedChakra-=rr
					sleep(20)


