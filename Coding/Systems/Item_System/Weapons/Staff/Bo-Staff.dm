//Tier 1 consists of medium Katana like weapons, or any Sword in this range.
//Swords and Katanas are all Level 2.


obj/Inventory/Weapons
	Staff/Tier_Two
		SizeRating=2
		HowItAttacks="Staff"
		icon_state="Bo Staff"//Most of them have this icon_state anyways... >>
////////////////////////////////////////
		Standard_Bo_Staff
			name="Standard Round Bo-Staff"
			Path="Staff/Tier_Two/Standard_Bo_Staff"
			Price=24000
			Description="The average Bo Staff is a very versatile weapon, capable of dealing heavy and quick damage on an opponent."


			Damage=200
			Weapon_Delay=11

			//Standard Weapons have no specialties.
			CriticalChance=0
			StunChance=0
			Effect=""
			Type=""

			Handed=2


//Boring Icon Shit
			LeftHandOverlay='Icons/Player/Weapons/Staff/Bo-Staff.dmi'
			LeftStrap='Icons/Player/Weapons/Swords/L-HandedBladeStrap.dmi'

			RightHandOverlay='Icons/Player/Weapons/Staff/Bo-Staff.dmi'
			RightStrap='Icons/Player/Weapons/Swords/R-HandedBladeStrap.dmi'