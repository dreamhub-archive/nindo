//Tier 1 consists of medium Katana like weapons, or any Sword in this range.
//Swords and Katanas are all Level 2.


obj/Inventory/Weapons
	Swords/Tier_Two
		SizeRating=2
		HowItAttacks="Slash"
		icon_state="Katana"//Most of them have this icon_state anyways... >>
		LeftHandOverlay='Icons/Player/Weapons/Swords/L-Handed_Sword.dmi'
		RightHandOverlay='Icons/Player/Weapons/Swords/R-Handed_Sword.dmi'
		Handed=1
////////////////////////////////////////
		Standard_Katana
			Path="Swords/Tier_Two/Standard_Katana"
			Price=24000
			Description="The Standard Katana, it's rough blade is capable of cutting based off of the Swordsman's skill, but this is more common towards Samurai."


			Damage=8//The Katana has more Damage than the Ninjato
			Weapon_Delay=8//But the Katana is slower than the Ninjato

			//Standard Weapons have no specialties.
			CriticalChance=0
			StunChance=0
			Effect=""
			Type=""
///////////////////////////////////
		Standard_Ninjato
			Path="Swords/Tier_Two/Standard_Ninjato"
			Price=24000
			Description="The Standard Ninjato skill. It is quicker than the Katana, but not stronger, as it's designed for Ninjas instead of Samurai."


			Damage=6//The Ninjato has less Damage than the Katana
			Weapon_Delay=6//But the Ninjato is faster than the Katana

			//Standard Weapons have no specialties.
			CriticalChance=0
			StunChance=0
			Effect=""
			Type=""
///////////////////////////////////
		Standard_Chokuto
			name="Standard Chokutô"
			Path="Swords/Tier_Two/Standard_Chokuto"
			Price=24000
			Description="A straight edged sword. Because it lacks the curve of a katana, it is slighter weaker. However, because it weighs less, it is also among the faster blade weapons. "


			Damage=3.5//The Ninjato has less Damage than the Katana
			Weapon_Delay=4.5//But the Ninjato is faster than the Katana

			//Standard Weapons have no specialties.
			CriticalChance=10
			StunChance=0
			Effect=""
			Type=""
///////////////////////////////////
		Standard_Tachi
			Path="Swords/Tier_Two/Standard_Tachi"
			Price=16000
			Description="The Tachi is very much like a Katana, but has a longer reach. It was used around times of war."


			Damage=6
			Weapon_Delay=14

			//Standard Weapons have no specialties.
			CriticalChance=15
			StunChance=0
			Effect=""
			Type=""
///////////////////////////////////
