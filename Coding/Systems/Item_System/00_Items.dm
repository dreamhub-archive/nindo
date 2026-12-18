mob/proc/UpdateInv()
	set background = 1
	if(!src.client)
		return
	var/I = 0
	for(var/obj/O in src.Clothing)//Loop through all the items in the players contents
		winset(src, "Clothing.grid1", "current-cell=1,[++I]")	//Add multiple cells horizontally for each obj
		src << output(O, "Clothing.grid1")//Send the obj's in src.contents to the Grid
	winset(src,"Clothing.grid1", "cells=[I]")
	var/I2 = 0
	for(var/obj/O in src.Weapons)//Loop through all the items in the players contents
		winset(src, "Weapons.Weapons", "current-cell=1,[++I2]")	//Add multiple cells horizontally for each obj
		src << output(O, "Weapons.Weapons")//Send the obj's in src.contents to the Grid
	winset(src,"Weapons.Weapons", "cells=[I2]")
	var/I3=0
	for(var/obj/O in src.ThrowableWeapons)
		winset(src, "ThrowableWeapons.ThrowableWeapons", "current-cell=1,[++I3]")
		src << output(O, "ThrowableWeapons.ThrowableWeapons")
	winset(src,"ThrowableWeapons.ThrowableWeapons", "cells=[I3]")
	var/I4=0
	for(var/obj/O in src.Items)
		winset(src, "Items.Items", "current-cell=1,[++I4]")
		src << output(O, "Items.Items")
	winset(src,"Items.Items", "cells=[I4]")
	var/I5=0
	for(var/obj/O in src.Materials)
		winset(src, "Materials.Materials", "current-cell=1,[++I5]")
		src << output(O, "Materials.Materials")
	winset(src,"Materials.Materials", "cells=[I5]")


obj/Inventory
	var
		MerchantHasIt=0
		MerchantOwner
	Items
		icon='Icons/HUD/Items2.dmi'
		New()
			..()
			src.OriginalName=src.name
			src.Update()
		proc
			Update()
				if(!src.BuyOne)
					src.name="[src.OriginalName] x[Amount]"

		var
			Amount=1
			OriginalName
			Price=100
			Description=""

			Path=""

			Counted=1

			DblClickToUse=0

			BuyOne=0
		Click()
			if(src.MerchantHasIt)
				usr<<output(null,"Shopkeeper.Info")
				usr<<output("<b>[src.name]</b></br>[src.Description]</br></br>Cost:[src.Price]</br></br><i>Double Click to purchase.</i>", "Shopkeeper.Info")
			else
				src<<"[src.Description]."
				if(src.DblClickToUse)
					src<<"Double Click To Use."
					usr.UpdateInv()

		DblClick()
			if(src.MerchantHasIt)
				var/X=input("Would you like to purchase [src.name] for [src.Price]?","[src.name]") in list("Yes","No")
				if(X=="Yes")
					if(src.BuyOne)
						if(usr.Ryo>=src.Price)
							usr.Ryo-=src.Price
							var/T = text2path("/obj/Inventory/Items/[Path]")
							var/obj/Inventory/Items/A = new T
							A.MerchantOwner=null;A.MerchantHasIt=0
							usr.Items+=A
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
						else
							usr<<"You don't have enough money.";return

					else
						if(src.Amount>1)
							var/S=input(usr,"How much would you like to buy?") as num
							if(S<=0)
								return
							if(S>src.Amount)
								usr<<"There's not enough.";return
							else
								var/PriceRange=src.Price*S
								if(usr.Ryo>=PriceRange)
									usr.Ryo-=PriceRange
									var/T = text2path("/obj/Inventory/Items/[Path]")

									var/mob/O=src.MerchantOwner
									if(O.Village=="Leaf")
										var/MoneyGain=PriceRange*(Leaf_Tax_Rate*0.01)
										LeafVillagePool+=MoneyGain
									if(O.Village=="Rain")
										var/MoneyGain=PriceRange*(Rain_Tax_Rate*0.01)
										RainVillagePool+=MoneyGain
									if(O.Village=="Rock")
										var/MoneyGain=PriceRange*(Rock_Tax_Rate*0.01)
										RockVillagePool+=MoneyGain
									if(O.Village=="Sound")
										var/MoneyGain=PriceRange*(Sound_Tax_Rate*0.01)
										SoundVillagePool+=MoneyGain
									usr<<sound('SFX/Cash.wav',0)

									var/obj/Inventory/Items/xxA=T
									if(usr.Items.Find(xxA))
										xxA=locate(T) in usr.Items
										xxA:Amount+=S
										xxA:Update()
										return

									var/obj/Inventory/Items/A = new T
									A.MerchantOwner=null;A.MerchantHasIt=0
									A.Amount=S;usr.Items+=A

								//	src.Amount-=S;src.Update()
								else
									usr<<"You don't have enough money.";return
						else
							if(usr.Ryo>=src.Price)
								usr.Ryo-=src.Price
								var/T = text2path("/obj/Inventory/Items/[Path]")
								var/FoundThem=0
								var/obj/Inventory/Items/xxA=T
								for(xxA in usr.Items)
									xxA.Amount++
									FoundThem=1;xxA.Update()
								if(!FoundThem)
									var/obj/Inventory/Items/A = new T
									A.MerchantOwner=null;A.MerchantHasIt=0
									usr.Items+=A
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
								usr<<"You don't have enough money.";return
		Chuunin_Exam
			BuyOne=1
			var
				Owner=null
			Heaven_Scroll
				icon_state="HScroll"
				Click()
					if(src.Owner==null)
						usr<<"You picked up the Heaven Scroll!"
						var/obj/Inventory/Items/Chuunin_Exam/Heaven_Scroll/A=new();A.Owner=1;usr.Items+=A
						del(src)

			Earth_Scroll
				icon_state="EScroll"
				Click()
					if(src.Owner==null)
						usr<<"You picked up the Earth Scroll!"
						var/obj/Inventory/Items/Chuunin_Exam/Earth_Scroll/A=new();A.Owner=1;usr.Items+=A
						del(src)
		Ninja_Items
		Magatamas
	Materials
		icon='Icons/HUD/Items2.dmi'
		New()
			..()
			src.OriginalName=src.name
			src.Update()
		var
			Amount=1
			OriginalName
			Price=100
			Description=""

			Path=""

			Cookable=1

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
		Click()
			if(src.MerchantHasIt)
				usr<<output(null,"Shopkeeper.Info")
				usr<<output("<b>[src.name]</b></br>[src.Description]</br></br>Cost:[src.Price]</br></br><i>Double Click to purchase.</i>", "Shopkeeper.Info")
			else
				src<<"[src.Description]."
				usr.UpdateInv()
		DblClick()
			if(src.MerchantHasIt)
				var/X=input("Would you like to purchase [src.name] for [src.Price]?","[src.name]") in list("Yes","No")
				if(X=="Yes")
					if(src.Amount>1)
						var/S=input(usr,"How much would you like to buy?") as num
						if(S<=0)
							return
						if(S>src.Amount)
							usr<<"There's not enough.";return
						else
							var/PriceRange=src.Price*S
							if(usr.Ryo>=PriceRange)
								usr.Ryo-=PriceRange

								var/T = text2path("/obj/Inventory/Materials/[Path]")
								var/FoundThem=0
								var/obj/Inventory/Materials/xxA=T
								for(xxA in usr.Materials)
									xxA.Amount+=S
									FoundThem=1;xxA.Update()
								if(!FoundThem)
									var/obj/Inventory/Materials/A = new T
									A.Amount=S;usr.Materials+=A
									A.MerchantOwner=null;A.MerchantHasIt=0
								usr<<sound('SFX/Cash.wav',0)

								src.Amount-=S;src.Update()

								var/mob/O=src.MerchantOwner
								if(O.Village=="Leaf")
									var/MoneyGain=PriceRange*(Leaf_Tax_Rate*0.01)
									LeafVillagePool+=MoneyGain
								if(O.Village=="Rain")
									var/MoneyGain=PriceRange*(Rain_Tax_Rate*0.01)
									RainVillagePool+=MoneyGain
								if(O.Village=="Rock")
									var/MoneyGain=PriceRange*(Rock_Tax_Rate*0.01)
									RockVillagePool+=MoneyGain
								if(O.Village=="Sound")
									var/MoneyGain=PriceRange*(Sound_Tax_Rate*0.01)
									SoundVillagePool+=MoneyGain
							else
								usr<<"You don't have enough money.";return
					else
						if(usr.Ryo>=src.Price)
							usr.Ryo-=src.Price

							var/T = text2path("/obj/Inventory/Materials/[Path]")
							var/FoundThem=0
							var/obj/Inventory/Materials/xxA=T
							for(xxA in usr.Materials)
								xxA.Amount++
								FoundThem=1;xxA.Update()
							if(!FoundThem)
								var/obj/Inventory/Materials/A = new T
								A.MerchantOwner=null;A.MerchantHasIt=0
								usr.Materials+=A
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
						//	if(src.Amount<0
						//	del(src)
						else
							usr<<"You don't have enough money.";return

		proc
			Update()
				src.name="[src.OriginalName] x[Amount]"
	Gear
		icon='Icons/HUD/Items2.dmi'
		var
			Equipped=0
			ArmorAddOn=0
			Description=""
			EquipmentType=""

			Overlay

			Price=100
			Path=""

			VillageSpeaker=0


			colored=0
			shirtred=0
			shirtgreen=0
			shirtblue=0

			list/Pieces=list("")

			Amount=1
		New()
			..()
			for(var/icon/I in src.Pieces)
				src.Overlay+=I
		Click()
			if(src.MerchantHasIt)
				usr<<output(null,"Shopkeeper.Info")
				usr<<output("<b>[src.name]</b></br>[src.Description]</br></br>Cost:[src.Price]</br></br><i>Double Click to purchase.</i>", "Shopkeeper.Info")
			else
				src<<"[src.Description]."
				usr.UpdateInv()
		DblClick()
			if(src.MerchantHasIt)
				var/X=input("Would you like to purchase [src.name] for [src.Price]?","[src.name]") in list("Yes","No")
				if(X=="Yes")
					if(usr.Ryo>=src.Price)
						usr.Ryo-=src.Price

						var/T = text2path("/obj/Inventory/Gear/[Path]")
						var/obj/Inventory/Gear/A = new T
						A.MerchantOwner=null;A.MerchantHasIt=0
						if(src.name=="Build Your Own Pants")
							var/R = input(usr,"How much Red Dye would you like to use?",) as num
							if(R>200)
								A.shirtred=200
							if(R<0)
								A.shirtred=0
							var/G = input(usr,"How much Green Dye would you like to use?",) as num
							if(G>200)
								A.shirtgreen=200
							if(G<0)
								A.shirtgreen=0
							var/B = input(usr,"How much Blue Dye would you like to use?",) as num
							if(B>200)
								A.shirtblue=200
							if(B<0)
								A.shirtblue=0
							A.name="[usr.name]'s Pants"
						usr.Clothing+=A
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
						usr<<"You don't have enough money.";return
			else
				if(src.Equipped)
					var/X=input("Would you like to unequip [src.name]?","[src.name]") in list("Yes","No")
					if(X=="Yes")
						usr.overlays-=Overlay;src.Equipped=0
						if(src.VillageSpeaker)
							usr.verbs-=typesof(/mob/Village/verb);usr.VillageGPS=0
				else
					var/X=input("Would you like to equip [src.name]?","[src.name]") in list("Yes","No")
					if(X=="Yes")
						if(!src.colored)
							src.Overlay+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
							src.colored=1
						for(var/obj/Inventory/Gear/A in usr.Clothing)
							if(A.Equipped&&A.EquipmentType==src.EquipmentType)
								usr<<"You already have [A] equipped on your [src.EquipmentType]. You'll have to Unequip that first!";return
						src.Equipped=1;usr.overlays-=Overlay;usr.overlays+=Overlay
						if(src.VillageSpeaker)
							usr.VillageGPS=1;usr.verbs+=typesof(/mob/Village/verb)
	Throwable_Weapons
		icon='Icons/HUD/Items2.dmi'
		New()
			..()
			src.OriginalName=src.name
		var
			Path=""

			Amount=1
			OriginalName
			Equipped=0
			Price=100
			Description=""
			Type="Pierce"//Pierce, Hit or Explosion. Hit does Stamina, Pierce does vitality percentile, hit does stamina damage.
			Damage1=5//In Percentile or Stamina depending on which.
			Damage2=25//Piercing Weapons have two damages, a high and a low. Low is the lowest damage it makes, High is the highest it makes.
			Throwing_Speed=1//1, 2 or 3 decides which style the ninja throws it. 3 is the slowest, 1 is the fastest
			Critical_Ratio=1//Chance of critical hit. If it's 0, it won't hit Critical.

			Paper=0
			What_It_Throws//Icon it throws.


			tmp
				Poisoned=0
				PoisonResistance=0
				PoisonTime=0
				PoisonTimer=0
				PoisonHealth=0
				PoisonStamina=0
				PoisonChakra=0
				PoisonChakraR=0
				PoisonBones=0
				PoisonBlood=0
				PoisonOrgans=0
				Paralyzing_Stun=0
				Death_Poison=0
		proc
			Update()
				src.name="[src.OriginalName] x[Amount]"
		MouseDown(anything,anything,var/c)
			c = params2list(c)
			if(c["right"] == "1")
				if(src.MerchantHasIt)
					usr<<output(null,"Shopkeeper.Info")
					usr<<output("<b>[src.name]</b></br>[src.Description]</br></br>Cost:[src.Price]</br></br><i>Double Click to purchase.</i>", "Shopkeeper.Info")
				else
					if(usr.ThrowingWeaponInRightHand=="")
						usr<<sound('SFX/click1.wav',0,0,1)
						src.overlays-='Icons/HUD/Equipped.dmi'
						src.overlays+='Icons/HUD/Equipped.dmi'
						usr.ThrowingWeaponInRightHand=src
						usr << output(src, "RThrowingWeaponE:1,1")
						Equipped++
					else
						if(usr.ThrowingWeaponInRightHand==src)
							usr.ThrowingWeaponInRightHand=""
							usr<<sound('SFX/click2.wav',0,0,1)
							src.overlays-='Icons/HUD/Equipped.dmi'
							src.overlays-='Icons/HUD/Equipped.dmi'
							usr << output(null, "RThrowingWeaponE:1,1")
							Equipped--
						else
							usr<<sound('SFX/click2.wav',0,0,1)
			else
				if(src.MerchantHasIt)
					usr<<output(null,"Shopkeeper.Info")
					usr<<output("<b>[src.name]</b></br>[src.Description]</br></br>Cost:[src.Price]</br></br><i>Double Click to purchase.</i>", "Shopkeeper.Info")
				else
					if(usr.ThrowingWeaponInLeftHand=="")
						usr<<sound('SFX/click1.wav',0,0,1)
						src.overlays-='Icons/HUD/Equipped.dmi'
						src.overlays+='Icons/HUD/Equipped.dmi'
						usr.ThrowingWeaponInLeftHand=src
						usr << output(src, "LThrowingWeaponE:1,1")
						Equipped++
					else
						if(usr.ThrowingWeaponInLeftHand==src)
							usr.ThrowingWeaponInLeftHand=""
							usr<<sound('SFX/click2.wav',0,0,1)
							src.overlays-='Icons/HUD/Equipped.dmi'
							src.overlays-='Icons/HUD/Equipped.dmi'
							usr << output(null, "LThrowingWeaponE:1,1")
							Equipped--
						else
							usr<<sound('SFX/click2.wav',0,0,1)
			usr.UpdateInv()
		DblClick()
			if(src.MerchantHasIt)
				var/X=input("Would you like to purchase [src.name] for [src.Price]?","[src.name]") in list("Yes","No")
				if(X=="Yes")
					if(src.Amount>1)
						var/S=input(usr,"How much would you like to buy?") as num
						if(S<=0)
							return
						if(S>src.Amount)
							usr<<"There's not enough.";return
						else
							var/PriceRange=src.Price*S
							if(usr.Ryo>=PriceRange)
								usr.Ryo-=PriceRange

								var/T = text2path("/obj/Inventory/Throwable_Weapons/[Path]")

								var/mob/O=src.MerchantOwner
								if(O.Village=="Leaf")
									var/MoneyGain=PriceRange*(Leaf_Tax_Rate*0.01)
									LeafVillagePool+=MoneyGain
								if(O.Village=="Rain")
									var/MoneyGain=PriceRange*(Rain_Tax_Rate*0.01)
									RainVillagePool+=MoneyGain
								if(O.Village=="Rock")
									var/MoneyGain=PriceRange*(Rock_Tax_Rate*0.01)
									RockVillagePool+=MoneyGain
								if(O.Village=="Sound")
									var/MoneyGain=PriceRange*(Sound_Tax_Rate*0.01)
									SoundVillagePool+=MoneyGain
								usr<<sound('SFX/Cash.wav',0)

								var/obj/Inventory/Throwable_Weapons/xxA=T
								usr<<"[xxA] = xxA, [T]=T"
								if(usr.ThrowableWeapons.Find(xxA))
									xxA=locate(T) in usr.ThrowableWeapons
									xxA:Amount+=S
									xxA:Update()
									return

								var/obj/Inventory/Throwable_Weapons/A = new T
								A.MerchantOwner=null;A.MerchantHasIt=0
								A.Amount=S;usr.ThrowableWeapons+=A

							else
								usr<<"You don't have enough money.";return
					else
						if(usr.Ryo>=src.Price)
							usr.Ryo-=src.Price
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

							var/T = text2path("/obj/Inventory/Throwable_Weapons/[Path]")
							var/obj/Inventory/Throwable_Weapons/xxA=T
							usr<<"[xxA] = xxA, [T]=T"
							if(usr.ThrowableWeapons.Find(xxA))
								xxA=locate(T) in usr.ThrowableWeapons
								xxA:Amount++
								xxA:Update()
								return

							var/obj/Inventory/Throwable_Weapons/A = new T
							A.MerchantOwner=null;A.MerchantHasIt=0
							usr.ThrowableWeapons+=A
						else
							usr<<"You don't have enough money.";return
			usr.UpdateInv()
	Weapons
		icon='Icons/HUD/Items2.dmi'
		var
			Equipped=0
			Price=100
			Description=""

			HowItAttacks=""

			Damage=6
			SizeRating=2
			Weapon_Delay=7//Delay for normal attacks.
			CriticalChance=1
			StunChance=0

			Effect=""
			Type=""

			Handed=1

			LeftHandOverlay
			RightHandOverlay

			RightSheathe
			LeftSheathe
			RightStrap
			LeftStrap

			list/RPieces=list("")
			list/LPieces=list("")

			Path=""

			tmp
				Poisoned=0
				PoisonResistance=0
				PoisonTime=0
				PoisonTimer=0
				PoisonHealth=0
				PoisonStamina=0
				PoisonChakra=0
				PoisonChakraR=0
				PoisonBones=0
				PoisonBlood=0
				PoisonOrgans=0
				Paralyzing_Stun=0
				Death_Poison=0
		DblClick()
			if(src.MerchantHasIt)
				var/X=input("Would you like to purchase [src.name] for [src.Price]?","[src.name]") in list("Yes","No")
				if(X=="Yes")
					if(usr.Ryo>=src.Price)
						usr.Ryo-=src.Price

						var/T = text2path("/obj/Inventory/Weapons/[Path]")
						var/obj/Inventory/Weapons/A = new T
						A.MerchantOwner=null;A.MerchantHasIt=0
						usr.Weapons+=A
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
					else
						usr<<"You don't have enough money.";return
					usr.UpdateInv()
		MouseDown(anything,anything,var/c)
			if(src.MerchantHasIt)
				usr<<output(null,"Shopkeeper.Info")
				usr<<output("<b>[src.name]</b></br>[src.Description]</br></br>Cost:[src.Price]</br>Power: [src.Damage]</br>Speed: [src.Weapon_Delay]</br>Critical Chance: [src.CriticalChance]</br>Stun Chance: [src.StunChance]</br></br><i>Double Click to purchase.</i>", "Shopkeeper.Info")
			else
				if(Handed==2)
					if(usr.WeaponInRightHand==""&&usr.WeaponInLeftHand=="")
						usr<<sound('SFX/click1.wav',0,0,1)
						usr.WeaponInLeftHand=src
						usr.WeaponInRightHand=src
						src.overlays-='Icons/HUD/Equipped.dmi'
						src.overlays+='Icons/HUD/Equipped.dmi'
						usr << output(src, "RWeaponE:1,1")
						usr << output(src, "LWeaponE:1,1")
						usr.overlays-=LeftSheathe;usr.overlays-=LeftStrap
						usr.overlays+=LeftSheathe;usr.overlays+=LeftStrap
						Equipped=1
					else
						if(usr.LeftHandSheathe||usr.RightHandSheathe)
							usr<<"You have to Sheathe your weapon first.";return
						if(usr.WeaponInRightHand==src&&usr.WeaponInLeftHand==src)
							usr.WeaponInLeftHand="";usr.WeaponInRightHand=""
							usr<<sound('SFX/click2.wav',0,0,1)
							src.overlays-='Icons/HUD/Equipped.dmi'
							usr << output(null, "RWeaponE:1,1")
							usr << output(null, "LWeaponE:1,1")
							usr.overlays-=LeftSheathe;usr.overlays-=LeftStrap
							Equipped=0
						else
							usr<<sound('SFX/click2.wav',0,0,1)

				else
					c = params2list(c)
					if(c["right"] == "1")
						if(usr.WeaponInRightHand=="")
							if(src.Equipped)
								usr<<sound('SFX/click2.wav',0,0,1)
								usr<<"Your weapon is already equipped!";return
							usr<<sound('SFX/click1.wav',0,0,1)
							src.overlays-='Icons/HUD/Equipped.dmi'
							src.overlays+='Icons/HUD/Equipped.dmi'
							usr.WeaponInRightHand=src
							usr << output(src, "RWeaponE:1,1")
							usr.overlays-=RightSheathe;usr.overlays-=RightStrap
							usr.overlays+=RightSheathe;usr.overlays+=RightStrap
							Equipped=1
						else
							if(usr.RightHandSheathe)
								usr<<"You have to Sheathe your weapon first.";return
							if(usr.WeaponInRightHand==src)
								usr.WeaponInRightHand=""
								usr<<sound('SFX/click2.wav',0,0,1)
								src.overlays-='Icons/HUD/Equipped.dmi'
								usr << output(null, "RWeaponE:1,1")
								usr.overlays-=RightSheathe;usr.overlays-=RightStrap
								Equipped=0
							else
								usr<<sound('SFX/click2.wav',0,0,1)
								usr<<"NO! LOL";return
					else
						if(usr.WeaponInLeftHand=="")
							if(src.Equipped)
								usr<<sound('SFX/click2.wav',0,0,1)
								usr<<"Your weapon is already equipped!";return
							usr<<sound('SFX/click1.wav',0,0,1)
							src.overlays-='Icons/HUD/Equipped.dmi'
							src.overlays+='Icons/HUD/Equipped.dmi'
							usr.WeaponInLeftHand=src
							usr << output(src, "LWeaponE:1,1")
							usr.overlays-=LeftSheathe;usr.overlays-=LeftStrap
							usr.overlays+=LeftSheathe;usr.overlays+=LeftStrap
							Equipped=1
						else
							if(usr.LeftHandSheathe)
								usr<<"You have to Sheathe your weapon first.";return
							if(usr.WeaponInLeftHand==src)
								usr.WeaponInLeftHand=""
								usr.overlays-=LeftHandOverlay
								usr.overlays-=RightHandOverlay
								usr<<sound('SFX/click2.wav',0,0,1)
								src.overlays-='Icons/HUD/Equipped.dmi'
								usr << output(null, "LWeaponE:1,1")
								usr.overlays-=LeftSheathe;usr.overlays-=LeftStrap
								Equipped=0
							else
								usr<<sound('SFX/click2.wav',0,0,1)
			usr.UpdateInv()