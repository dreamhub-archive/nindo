//Tier 1 consists of small dagger like Weapons.
//Dagger count as Swords with close to no delay.


obj/Inventory/Weapons
	Swords
		LeftStrap='Icons/Player/Weapons/Swords/L-HandedBladeStrap.dmi'
		RightStrap='Icons/Player/Weapons/Swords/R-HandedBladeStrap.dmi'
		LeftSheathe='Icons/Player/Weapons/Swords/L-HandedBladeSheathe.dmi'
		RightSheathe='Icons/Player/Weapons/Swords/R-HandedBladeSheathe.dmi'
		LeftHandOverlay='Icons/Player/Weapons/Swords/L-Handed_Sword_S.dmi'
		RightHandOverlay='Icons/Player/Weapons/Swords/R-Handed_Sword_S.dmi'

		Handed=1
		Effect=""
		Type=""
		HowItAttacks="Slash"
		icon_state="Tanto"
	Swords/Tier_One
		Standard_Tanto
			Path="Swords/Tier_One/Standard_Tanto"
			Price=20000
			Description="The Standard Tanto. A really small weapon with great critical."


			Damage=3.5//Really low damage.
			Weapon_Delay=4//Relatively fast.

			//Standard Weapons have no specialties.
			CriticalChance=20//High Critical
			StunChance=0
		Standard_Kodachi
			Path="Swords/Tier_One/Standard_Kodachi"
			Price=20000
			Description="A strange shaped weapon, it is slightly more powerful than the wakizashi, and fills a similar role: to accompany a katana.."


			Damage=3.2//Really low damage.
			Weapon_Delay=6//Relatively fast.

			//Standard Weapons have no specialties.
			CriticalChance=24
			StunChance=0
		Standard_Wakizashi
			Path="Swords/Tier_One/Standard_Wakizashi"
			Price=20000
			Description="The partner blade to a katana. It is a dagger that usually is used to pierce through weak areas in armor. It has the effect of 'Armor Cutter' allowing it to avoid Armors."

			Damage=1.5//Really low damage.
			Weapon_Delay=5//Relatively fast.

			//Standard Weapons have no specialties.
			CriticalChance=30
			StunChance=0
			Effect="Armor Cutter"
		Standard_Yoroi_Toshi
			name="Standard Yoroi Tôshi"
			Path="Swords/Tier_One/Standard_Yoroi_Toshi"
			Price=20000
			Description="A small dagger. Not much special about it, but it can catch an opponent off-guard. It’s very easy to hit for critical damage to the neck and heart, but is much harder to deal damage anywhere else."


			Damage=1//Really low damage.
			Weapon_Delay=4//Relatively fast.

			//Standard Weapons have no specialties.
			CriticalChance=60//High Critical
			StunChance=0

//////////////////////////////////////
//Yotsuki Special Weapons
		Yotsuki_Vibrato_Tanto
			Path="Swords/Tier_One/Yotsuki_Vibrato_Tanto"
			Price=25000
			Description="A weapon specifically created by the Yotsuki Clan Members. These Tanto have a high critical hit ratio because they are constantly vibrating to the user's chakra, despite their nature. It is to imitate the Lightning Release style."


			Damage=3.5//Really low damage.
			Weapon_Delay=4//Relatively fast.

			//Standard Weapons have no specialties.
			CriticalChance=40//High Critical
			StunChance=30