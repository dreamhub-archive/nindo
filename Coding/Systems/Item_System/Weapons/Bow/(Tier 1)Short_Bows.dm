//Tier 1 consists of small short Bows. They can be held in one hand but
//the damage they perform is low and balanced by their charge speed.
//Also one handed.


obj/Inventory/Weapons
	Bows/Tier_One
		LeftStrap='Icons/Player/Weapons/Swords/L-HandedBladeStrap.dmi'
		RightStrap='Icons/Player/Weapons/Swords/R-HandedBladeStrap.dmi'
//		LeftSheathe='Icons/Player/Weapons/Swords/L-HandedBladeSheathe.dmi'
//		RightSheathe='Icons/Player/Weapons/Swords/R-HandedBladeSheathe.dmi'
		icon_state="Short Bow"
		Standard_Short_Bow
			Path="Bows/Tier_One/Standard_Short_Bow"
			Price=20000
			Description="The Standard Bow which allows you to shoot."


			Damage=12//The maximum amount the user can charge their Arrow.
			Weapon_Delay=4//How quickly it increases to the max.

			//Standard Weapons have no specialties.
			CriticalChance=0
			StunChance=0
			Effect=""
			Type=""

			Handed=1


//Boring Icon Shit
			LeftHandOverlay='Icons/Player/Weapons/Bow/BowL.dmi'
			RightHandOverlay='Icons/Player/Weapons/Bow/BowR.dmi'
