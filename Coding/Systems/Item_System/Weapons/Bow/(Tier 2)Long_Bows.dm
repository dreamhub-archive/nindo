//Tier 2 are Long Bows. They have high damage but wind up slowly.
//Also 2 handed.


obj/Inventory/Weapons
	Bows/Tier_Two
		LeftStrap='Icons/Player/Weapons/Swords/L-HandedBladeStrap.dmi'
		RightStrap='Icons/Player/Weapons/Swords/R-HandedBladeStrap.dmi'
//		LeftSheathe='Icons/Player/Weapons/Swords/L-HandedBladeSheathe.dmi'
//		RightSheathe='Icons/Player/Weapons/Swords/R-HandedBladeSheathe.dmi'
		icon_state="Long Bow"
		Standard_Long_Bow
			Path="Bows/Tier_Two/Standard_Long_Bow"
			Price=30000
			Description="The Standard Bow which allows you to shoot."


			Damage=30//The maximum amount the user can charge their Arrow.
			Weapon_Delay=2//How quickly it increases to the max.

			//Standard Weapons have no specialties.
			CriticalChance=0
			StunChance=0
			Effect=""
			Type=""

			Handed=2


//Boring Icon Shit
			LeftHandOverlay='Icons/Player/Weapons/Bow/BowL.dmi'
			RightHandOverlay='Icons/Player/Weapons/Bow/BowR.dmi'
