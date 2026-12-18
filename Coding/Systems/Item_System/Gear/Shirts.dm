obj/Inventory
	Gear
		Body
			EquipmentType="Body"
			Shirt
				Path="Body/Shirt"
				icon='Icons/Player/Clothes/0Shirts/Shirt_Base.dmi'
				icon_state="Shirts"
				Overlay='Icons/Player/Clothes/0Shirts/Shirt_Base.dmi'
				var
					Collar=0//1 is Turtleneck. 2 is Neckband.
//					Collar_Fur=0//Only if 2 is activated can this work. Adds a neckband.

					Shirt_Length=0//0 is just the base, like Sai. 1 is normal length. 2 is long.

					Sleeves_Length=0//Length of the sleeves. 0 is nothing. 1 is Normal. 2 is Long. 3 is Extra Long.

				DblClick()
					if(src.MerchantHasIt)
						var/X=input("Would you like to purchase [src.name] for [src.Price]?","[src.name]") in list("Yes","No")
						if(X=="Yes")
							if(usr.Ryo>src.Price)
								usr.Ryo-=src.Price



								var/T = text2path("/obj/Inventory/Gear/[Path]")
								var/obj/Inventory/Gear/Body/Shirt/A = new T
								A.MerchantOwner=null;A.MerchantHasIt=0
								if(src.name=="Build Your Own Shirt")

									var/q=input("How long would you like your shirt?","[src.name]") in list("Normal Length","Belly-Button Showing","Long")
									if(q=="Normal Length")
										A.Shirt_Length=1
									if(q=="Long")
										A.Shirt_Length=2
									if(q=="Belly-Button Showing")
										A.Shirt_Length=0

									var/qq=input("How long would you like your sleeves?","[src.name]") in list("Sleeveless","Sleeves","Long","Longer")
									if(qq=="Sleeves")
										A.Sleeves_Length=1
									if(qq=="Long")
										A.Sleeves_Length=2
									if(qq=="Longer")
										A.Sleeves_Length=3

									var/qqq=input("How would you like your collar?","[src.name]") in list("Open","Closed","Neckband")
									if(qqq=="Open")
										A.Collar=0
									if(qqq=="Closed")
										A.Collar=1
									if(qqq=="Neckband")
										A.Collar=2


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

								A.name="[usr.name]'s Shirt"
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
								usr.overlays-=src.overlays;src.Equipped=0
								if(src.VillageSpeaker)
									usr.verbs-=typesof(/mob/Village/verb);usr.VillageGPS=0
						else
							var/X=input("Would you like to equip [src.name]?","[src.name]") in list("Yes","No")
							if(X=="Yes")
								if(!src.colored)
									var/Are='Icons/Player/Clothes/0Shirts/Shirt_Base.dmi'
									Are+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
									src.overlays+=Are
									if(src.Collar>=1)
										var/A='Icons/Player/Clothes/0Shirts/Shirt_Collar-Add-On.dmi'
							//			src.Overlay+=A
										A+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
										src.overlays+=A
									if(src.Collar==2)
										var/A='Icons/Player/Clothes/0Shirts/Shirt_Neckband-Add-On.dmi'
							//			src.Overlay+=A
										A+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
										src.overlays+=A

									if(src.Shirt_Length>=1)
										var/A='Icons/Player/Clothes/0Shirts/Shirt_Extension(Normal).dmi'
							//			src.Overlay+=A
										A+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
										src.overlays+=A
									if(src.Shirt_Length==2)
										var/A='Icons/Player/Clothes/0Shirts/Shirt_Extension(Long).dmi'
							//			src.Overlay+=A
										A+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
										src.overlays+=A

									if(src.Sleeves_Length>=1)
										var/A='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(Normal).dmi'
							//			src.Overlay+=A
										A+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
										src.overlays+=A
									if(src.Sleeves_Length>=2)
										var/A='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(Long).dmi'
							//			src.Overlay+=A
										A+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
										src.overlays+=A
									if(src.Sleeves_Length==3)
										var/A='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(ExtraLong).dmi'
							//			src.Overlay+=A
										A+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)
										src.overlays+=A
							//		src.Overlay+=rgb(src.shirtred,src.shirtgreen,src.shirtblue)

									src.colored=1
								for(var/obj/Inventory/Gear/A in usr.Clothing)
									if(A.Equipped&&A.EquipmentType==src.EquipmentType)
										usr<<"You already have [A] equipped on your [src.EquipmentType]. You'll have to Unequip that first!";return
								src.Equipped=1;usr.overlays-=src.overlays;usr.overlays+=src.overlays
								if(src.VillageSpeaker)
									usr.VillageGPS=1;usr.verbs+=typesof(/mob/Village/verb)

				Normal
					Sleeves_Length=1
					Shirt_Length=1
				Build_Your_Own_Shirt
					Price=150


