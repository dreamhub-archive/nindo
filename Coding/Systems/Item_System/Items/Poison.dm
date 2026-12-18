obj/Inventory
	Items
		Poison
			icon_state="Medicine"
			//Note: Counter Poisons and Antidotes, basically will use the Poison icon state.
			var
				NeverTouched=0

				APoisonResistance=0//How much it adds onto Resistance
				APoisonTime=10//How much it adds to Poison Timing. 10 Default, so it lasts for 10 Ticks.
				APoisonTimer=60//How much it adds onto the Poison Timer.
				APoisonHealthDamage=0
				APoisonStaminaDamage=0//Rest is self explanatory.
				APoisonChakraDamage=0
				APoisonChakraRDamage=0
				APoisonBonesDamage=0
				APoisonOrgansDamage=0
				APoisonBloodDamage=0
				AParalyzing_Stun=0
				ADeath_Poison=0

				OnlyWorksIfPoisoned=0//Obv. Only works if you're poisoned.
				Dry_Time=60//How long it'll take before the Poison dries out.
			DblClick()
				if(src.MerchantHasIt)
					var/X=input("Would you like to purchase [src.name] for [src.Price]?","[src.name]") in list("Yes","No")
					if(X=="Yes")
						var/S=input(usr,"How much would you like to buy?") as num
						if(S<=0)
							return
						if(S*src.Price>usr.Ryo)
							usr<<"You don't have enough money.";return

						else
							usr.Ryo-=(src.Price*S)

							var/T = text2path("/obj/Inventory/Items/Poison/[Path]")

							var/obj/Inventory/Items/Poison/xxA=T
							usr<<"[xxA] = xxA, [T]=T"
							if(usr.Items.Find(xxA))
								xxA=locate(T) in usr.Items
								xxA:Amount+=S
								xxA:Update()
							else
								usr.Items+=xxA;xxA:NeverTouched=1;xxA:Amount=1
								xxA:MerchantHasIt=0

							usr<<sound('SFX/Cash.wav',0)

							var/mob/O=src.MerchantOwner
							if(O.Village=="Leaf")
								var/MoneyGain=Price*(Leaf_Tax_Rate*0.01)
								LeafVillagePool+=MoneyGain
							if(O.Village=="Rain")
								var/MoneyGain=Price*(Rain_Tax_Rate*0.01)
								RainVillagePool+=MoneyGain
							if(O.Village=="Rock")
								var/MoneyGain=Price*(Rock_Tax_Rate*0.01)
								RockVillagePool+=MoneyGain
							if(O.Village=="Sound")
								var/MoneyGain=Price*(Sound_Tax_Rate*0.01)
								SoundVillagePool+=MoneyGain
						//	del(src)
				else
					if(!src.NeverTouched)
						var/AXzzx=input("What would you like to label this as?") in list("Potion","Poison","Cancel")
						if(AXzzx=="Potion")
							src.icon_state="Potion"
						if(AXzzx=="Poison")
							src.icon_state="Poison"
						NamingFirstName
						var/characterfirstname=input(usr,"Now name it.","Name")
						if(length(characterfirstname)<2)
							alert(usr,"The name must be longer than 2 letters!")
							goto NamingFirstName
						if(length(characterfirstname)>15)
							alert(usr,"The name can not be longer than 15 letters!")
							goto NamingFirstName
						src.name=characterfirstname
						NeverTouched=1
						usr<<"You may now use [src.name]!"
						return

					if(src.Amount<=0)
						usr<<"You've ran out of [src.name]."
					var/AXzzx=input("What would you like to do?") in list("Drink","Offer/Force","Douse","Cancel")
					if(AXzzx=="Offer/Force")
						var/list/Whom=list("")
						var/Count=0
						for(var/mob/M in oview(1,src))
							if(M!=usr)
								Whom+=M
								Count++
						if(Count<1)
							usr<<"There is no one around you.";return
						Whom+="Cancel"

						var/mob/PoorM=input("Who would you like to force the [src.name] into?") in Whom
						if(PoorM.knockedout||PoorM.FrozenBind!=""||PoorM.Frozen)
							PoorM<<"You force the [src.name] down [PoorM]'s throat."
							src<<"A drink was forced down your throat."
							PoorM.PoisonAdd(usr,APoisonResistance,APoisonTime,APoisonTimer,APoisonHealthDamage,APoisonStaminaDamage,APoisonChakraDamage,APoisonChakraRDamage,APoisonBonesDamage,APoisonOrgansDamage,APoisonBloodDamage,AParalyzing_Stun,ADeath_Poison)
						else
							usr<<"You can't offer yet. Remind me to do this if you see this, lol.";return



					if(AXzzx=="Drink")
						usr<<"You drink [src.name]."
						usr.PoisonAdd(usr,APoisonResistance,APoisonTime,APoisonTimer,APoisonHealthDamage,APoisonStaminaDamage,APoisonChakraDamage,APoisonChakraRDamage,APoisonBonesDamage,APoisonOrgansDamage,APoisonBloodDamage,AParalyzing_Stun,ADeath_Poison)
						src.Amount--
					if(AXzzx=="Douse")
						var/HaveWeaponEquipped=0
						for(var/obj/Inventory/Throwable_Weapons/A in usr.ThrowableWeapons)
							if(A.Equipped>0)
								HaveWeaponEquipped=1
						for(var/obj/Inventory/Weapons/A in usr.Weapons)
							if(A.Equipped>0)
								HaveWeaponEquipped=1
						if(HaveWeaponEquipped)
							usr<<"You don't have anything equipped that you can douse in [src.name].";return
						else
							var/list/WeaponsToDouse=list("")
							if(usr.WeaponInLeftHand!="")
								WeaponsToDouse+=usr.WeaponInLeftHand
							if(usr.WeaponInRightHand!="")
								WeaponsToDouse+=usr.WeaponInRightHand
							if(usr.ThrowingWeaponInLeftHand!="")
								WeaponsToDouse+=usr.ThrowingWeaponInLeftHand
							if(usr.ThrowingWeaponInRightHand!="")
								WeaponsToDouse+=usr.ThrowingWeaponInRightHand
							var/AX=input("What weapon you like to douse with [src.name]?") in WeaponsToDouse + list("Cancel")
							if(AX!="Cancel")
								AX:Poisoned++
								AX:PoisonResistance+=APoisonResistance
								AX:PoisonTime+=APoisonTime
								AX:PoisonTimer+=APoisonTimer
								AX:PoisonHealthDamage+=APoisonHealthDamage
								AX:PoisonStaminaDamage+=APoisonStaminaDamage
								AX:PoisonChakraDamage+=APoisonChakraDamage
								AX:PoisonChakraRDamage+=APoisonChakraRDamage
								AX:PoisonBonesDamage+=APoisonBonesDamage
								AX:PoisonBloodDamage+=APoisonBloodDamage
								AX:PoisonOrgansDamage+=APoisonOrgansDamage
								AX:Paralyzing_Stun+=AParalyzing_Stun
								AX:Death_Poison+=ADeath_Poison

								usr<<"You have [Dry_Time] seconds until the [src.name] dries out."
								spawn(src.Dry_Time*10)
									if(usr&&AX)
										if(AX:Poisoned>0)
											AX:Poisoned--
											if(AX:Poisoned==0)
												usr<<"All of the poison has dried out on [AX]."
										AX:PoisonResistance-=APoisonResistance
										AX:PoisonTime-=APoisonTime
										AX:PoisonTimer-=APoisonTimer
										AX:PoisonHealthDamage-=APoisonHealthDamage
										AX:PoisonStaminaDamage-=APoisonStaminaDamage
										AX:PoisonChakraDamage-=APoisonChakraDamage
										AX:PoisonChakraRDamage-=APoisonChakraRDamage
										AX:PoisonBonesDamage-=APoisonBonesDamage
										AX:PoisonBloodDamage-=APoisonBloodDamage
										AX:PoisonOrgansDamage-=APoisonOrgansDamage
										AX:Paralyzing_Stun-=AParalyzing_Stun
										AX:Death_Poison-=ADeath_Poison
			Basic_Vitality_Poison
				icon_state="Poison"
				Description="A basic Poison that leads small damage to Vitality."
				APoisonTime=10
				APoisonTimer=0
				APoisonHealthDamage=5

				Dry_Time=60
				Price=8000
				Path="Poison/Basic_Vitality_Poison"
			Basic_Stamina_Poison
				icon_state="Poison"
				Description="A basic Poison that drains one's energy."
				APoisonTime=10
				APoisonTimer=0
				APoisonStaminaDamage=10

				Dry_Time=60
				Price=8000
				Path="Poison/Basic_Stamina_Poison"
			Basic_Stunning_Poison
				icon_state="Poison"
				Description="A basic Poison that slowly stuns the enemy."
				APoisonTime=10
				APoisonTimer=-10
				AParalyzing_Stun=1

				Dry_Time=60
				Price=8000
				Path="Poison/Basic_Stamina_Poison"
			Basic_Vitality_Antidote
				APoisonTime=-10
				APoisonTimer=0
				APoisonHealthDamage=-1
				OnlyWorksIfPoisoned=1

				Dry_Time=60
				Price=8000
				Path="Poison/Basic_Vitality_Antidote"
			Basic_Stamina_Antidote
				APoisonTime=-10
				APoisonTimer=0
				APoisonStaminaDamage=-10
				OnlyWorksIfPoisoned=1

				Dry_Time=60
				Price=8000
				Path="Poison/Basic_Stamina_Antidote"
			Basic_Stunning_Antidote
				APoisonTime=-10
				APoisonTimer=10
				AParalyzing_Stun=-1
				OnlyWorksIfPoisoned=1

				Dry_Time=60
				Price=8000
				Path="Poison/Basic_Stamina_Antidote"


			Desert_Cobra_Poison
				icon_state="Poison"
				Description="A strong poison that's very dangerous. It slowly drains the enemy's Vitality and can attack their Organs."
				APoisonTime=10
				APoisonOrgansDamage=1
				APoisonTimer=10
				APoisonHealthDamage=5

				Dry_Time=60
				Price=18000
				Path="Poison/Basic_Stamina_Poison"
			Desert_Cobra_Antidote
				Description="A counter active Antidote to the Desert Cobra's Poison."
				APoisonTime=-10
				APoisonOrgansDamage=-1
				APoisonTimer=-10
				APoisonHealthDamage=-5
				OnlyWorksIfPoisoned=1

				Dry_Time=60
				Price=18000
				Path="Poison/Basic_Stamina_Poison"





