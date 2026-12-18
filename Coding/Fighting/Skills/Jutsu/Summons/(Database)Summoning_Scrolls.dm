obj/Inventory
	Items
		Summoning_Contracts
			icon_state="Summon Scroll"
			Description="Through signing a contract in your own blood, you'll be able to summon this animal's sect."
			BuyOne=1
			var
				PassiveGiven=""
				SummonSect=""
			Click()
				if(src.MerchantHasIt)
					return
				var/CanSummon=0
				for(var/obj/Passives/Basic/Chakra_Control_Passives/Summoning_Jutsu/xD in usr.Passives)
					CanSummon=1
				if(!CanSummon)
					usr<<"You need to at least know how to Summon.";return

				usr<<"You sign your blood on the contract allowing you to summon [src.SummonSect]. You just have to accept them now. (Added to Potential Passives List.)"
				usr.PPasives_Add(PassiveGiven)
				usr<<"The scroll burns into ashes.";del(src)
			Toad_Summoning
				Price=100000
				SummonSect="Toads"
				PassiveGiven="Summon/Toad_Passives/Toad_Contract"
				Path="Summoning_Contracts/Toad_Summoning"
			Slug_Summoning
				Price=100000
				SummonSect="Slugs"
				PassiveGiven="Summon/Slug_Passives/Slug_Contract"
				Path="Summoning_Contracts/Slug_Summoning"
			Snake_Summoning
				Price=100000
				SummonSect="Serpents"
				PassiveGiven="Summon/Snake_Passives/Snake_Contract"
				Path="Summoning_Contracts/Snake_Summoning"
			Fairy_Summoning
				Price=50000
				SummonSect="Fairies"
				PassiveGiven="Summon/Fairy_Passives/Fairy_Contract"
				Path="Summoning_Contracts/Fairy_Summoning"
			Tortoise_Summoning
				Price=50000
				SummonSect="Tortoises"
				PassiveGiven="Summon/Tortoise_Passives/Tortoise_Contract"
				Path="Summoning_Contracts/Tortoise_Summoning"
			Monkey_Summoning
				Price=50000
				SummonSect="Monkeys"
				PassiveGiven="Summon/Monkey_Passives/Monkey_Contract"
				Path="Summoning_Contracts/Monkey_Summoning"
			Crows_Summoning
				Price=50000
				SummonSect="Crows"
				PassiveGiven="Summon/Crow_Passives/Crow_Contract"
				Path="Summoning_Contracts/Crows_Summoning"
			Bats_Summoning
				Price=50000
				SummonSect="Bats"
				PassiveGiven="Summon/Bat_Passives/Bat_Contract"
				Path="Summoning_Contracts/Bats_Summoning"
			Shark_Summoning
				Price=50000
				SummonSect="Sharks"
				PassiveGiven="Summon/Shark_Passives/Shark_Contract"
				Path="Summoning_Contracts/Shark_Summoning"
			Crustacean_Summoning
				Price=50000
				SummonSect="Crustacean"
				PassiveGiven="Summon/Crustacean_Passives/Crustacean_Contract"
				Path="Summoning_Contracts/Crustacean_Summoning"
			Salamander_Summoning
				Price=50000
				SummonSect="Salamander"
				PassiveGiven="Summon/Salamander_Passives/Salamander_Contract"
				Path="Summoning_Contracts/Salamander_Summoning"
			Lizard_Summoning
				Price=50000
				SummonSect="Lizard"
				PassiveGiven="Summon/Lizard_Passives/Lizard_Contract"
				Path="Summoning_Contracts/Lizard_Summoning"
		Summoning_Scrolls
			icon_state="Scroll"
			Description="Through signing a contract you're able to summon specific animals."
			BuyOne=1
			var
				JutsuGiven=""
				JutsuGiven2=""
				SummonSect=""
			Click()
				if(src.MerchantHasIt)
					return
				var/CanSummon=0
				for(var/obj/Passives/Basic/Chakra_Control_Passives/Summoning_Jutsu/xD in usr.Passives)
					CanSummon=1
				if(!CanSummon)
					usr<<"You need to at least know how to Summon.";return


				var/Intelligence=0
				if(src.SummonSect=="Bat")
					for(var/obj/Passives/Summon/Bat_Passives/Bat_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Crow")
					for(var/obj/Passives/Summon/Crow_Passives/Crow_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Crustacean")
					for(var/obj/Passives/Summon/Crustacean_Passives/Crustacean_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Lizard")
					for(var/obj/Passives/Summon/Lizard_Passives/Lizard_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Monkey")
					for(var/obj/Passives/Summon/Monkey_Passives/Monkey_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Salamander")
					for(var/obj/Passives/Summon/Salamander_Passives/Salamander_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Shark")
					for(var/obj/Passives/Summon/Shark_Passives/Shark_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Slug")
					for(var/obj/Passives/Summon/Slug_Passives/Slug_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Snake")
					for(var/obj/Passives/Summon/Snake_Passives/Snake_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Toad")
					for(var/obj/Passives/Summon/Toad_Passives/Toad_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Fairy")
					for(var/obj/Passives/Summon/Fairy_Passives/Fairy_Contract/D in usr.Passives)
						Intelligence=1
				if(src.SummonSect=="Tortoise")
					for(var/obj/Passives/Summon/Tortoise_Passives/Tortoise_Contract/D in usr.Passives)
						Intelligence=1

				if(src.SummonSect=="")
					Intelligence=0
				if(!Intelligence)
					usr<<"You must form a contract first with [SummonSect].";return
				else
					usr<<"You sign your blood on the contract allowing you to summon [src.name]! (The technique to summon and unsummon them should appear in your Skillcards.)"
					usr.Give_Skillcard("[JutsuGiven]")
					if(src.JutsuGiven2)
						usr.Give_Skillcard("[JutsuGiven2]")
					usr<<"The scroll burns into ashes.";del(src)
			Objects
				Rashoumon
					Description="Shut tightly, this menacing gate when summoned provides a tremendous defence for its summoner and is able to completely intercept an opponent's physical attack."
					JutsuGiven="Summon_Rashoumon"
					Path="Summoning_Scrolls/Objects/Rashoumon"
			Slugs
				SummonSect="Slug"
				Generic_Slug
					Description="These generic slugs do their best to follow their master to heal them in all situations. They disperse when their health gets low, so keep them safe. If someone else is targetted they'll heal them."
					JutsuGiven="Summon_Generic_Slugs"
					Path="Summoning_Scrolls/Slugs/Generic_Slug"
				Katsuya
					Description="The queen of Slugs. Katsuya is heavy and a strong attacker that can release acid. She also has the ability to heal."
					JutsuGiven="Summon_Katsuya"
					Path="Summoning_Scrolls/Slugs/Katsuya"
			Snakes
				SummonSect="Snake"
				Generic_Snake
					Description="These generic snakes do can be used for many purposes but mainly for attacking. They disperse when their health gets low, so keep them safe. If someone else is targetted they'll heal them."
					JutsuGiven="Summon_Generic_Snake"
					Path="Summoning_Scrolls/Snakes/Generic_Snake"
			Crows
				SummonSect="Crow"
				Murder_Of_Crows
					Description="Summons massive amount of Crows that can be used to distract an enemy."
					JutsuGiven="Murder_Of_Crows"
					Path="Summoning_Scrolls/Crows/Murder_Of_Crows"
				Crow_Clone
					Description="A powerful Clone Jutsu base technique. Upon getting destroyed, the clone turns into tons of Crows which can reform at any point. These Crows make it almost impossible for the enemy to get a target on the original user."
					JutsuGiven="Crow_Clone"
					Path="Summoning_Scrolls/Crows/Crow_Clone"
				Crow_Substitution
					name="Crow Subsitution"
					Description="Allows you to trade places with a Crow you've summoned. Upon switching places with the Crows you'll leave behind a Crow Clone."
					JutsuGiven="Crow_Subsitution"
					Path="Summoning_Scrolls/Crows/Crow_Substitution"
			Fairies
				SummonSect="Fairy"
				Joy
					Description="Joy follows you around to heal you."
					JutsuGiven="Summon_Fairy_Joy"
				Ene
					Description="Ene gathers Natural Chakra from around the world and changes it up for you to gather it, revitalizing your Chakra."
					JutsuGiven="Summon_Fairy_Ene"
				Nega
					Description="Nega drains the CHakra, Life and Stamina from anyone near him."
					JutsuGiven="Summon_Fairy_Nega"
				Inf
					Description="Inf uses her sensing abilities to find anyone nearby and gather information on them."
					JutsuGiven="Summon_Fairy_Inf"