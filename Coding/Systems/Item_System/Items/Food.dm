obj/Inventory
	Items
		Food
			DblClickToUse=1
			var
				Hydrate=0//How much it hydrates you
				Fill=0//How much it fills you
				Calories=0//How many Calories are in it
				BloodDrink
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
								if(usr.Ryo>PriceRange)
									usr.Ryo-=PriceRange
									var/T = text2path("/obj/Inventory/Items/[Path]")
									var/obj/Inventory/Items/A = new T
									A.Amount=S;usr.Items+=A
									A.MerchantOwner=null;A.MerchantHasIt=0

								//	src.Amount-=S;src.Update()
								else
									usr<<"You don't have enough money.";return
						else
							if(usr.Ryo>src.Price)
								usr.Ryo-=src.Price
								var/T = text2path("/obj/Inventory/Items/[Path]")
								var/obj/Inventory/Items/A = new T
								A.MerchantOwner=null;A.MerchantHasIt=0
								usr.Items+=A
								del(src)
							else
								usr<<"You don't have enough money.";return
				else
					if((Hydrate-25)>Fill)
						usr<<sound('SFX/FoodDrink.wav',0)
					else
						usr<<sound('SFX/FoodEat.wav',0)
					if(src.BloodDrink)
						if(usr.Vampire)
							usr.hunger-=Fill
							usr.thirst-=Hydrate
					else
						if(!usr.Vampire)
							usr.hunger-=Fill
						if(usr.hunger<0)
							usr.hunger=0
						if(!usr.Vampire)
							usr.thirst-=Hydrate
						if(usr.thirst<0)
							usr.thirst=0
					if(usr.Stamina<usr.Max_Stamina)
						usr.Stamina+=(Fill+Hydrate)*10
					if(usr.ChakraResevoir<usr.MaxChakraResevoir)
						usr.ChakraResevoir+=(Fill+Hydrate)*15
					usr.calories+=Calories
					if(src.Amount>1)
						src.Amount--
					if(src.Amount<=0)
						del(src)
//Food
///////////////////////////////////////////////////////
	//Carbohydrates
///////////////////////////////////////////////////////
		//Bread
			Whole_Wheat_Bread
				name="Whole-Wheat Bread"
				icon_state="Bread"
				Description="Healthy for you!"
				Hydrate=0
				Fill=10
				Calories=69

				Price=43
				Path="Food/Whole_Wheat_Bread"
			Rye_Bread
				name="Rye Bread"
				icon_state="Bread"
				Description="Healthy for you!"
				Hydrate=0
				Fill=10
				Calories=83

				Price=43
				Path="Food/Rye_Bread"
			Mixed_Grain_Bread
				name="Mixed-Grain Bread"
				icon_state="Bread"
				Description="Healthy for you!"
				Hydrate=0
				Fill=10
				Calories=85

				Price=50
				Path="Food/Mixed_Grain_Bread"
			French_Bread
				icon_state="Bread"
				Description="Merci!"
				Hydrate=0
				Fill=10
				Calories=185

				Price=75
				Path="Food/French_Bread"
		//Rice
			White_Rice
				icon_state="Rice"
				Description="VERY filling!"
				Hydrate=0
				Fill=50
				Calories=205

				Price=285
				Path="Food/White_Rice"
			Brown_Rice
				icon_state="Rice"
				Description="VERY filling!"
				Hydrate=0
				Fill=50
				Calories=218

				Price=285
				Path="Food/Brown_Rice"
///////////////////////////////////////////////////////
	//Vegetables
///////////////////////////////////////////////////////
		//Carrot
			Carrot
				icon_state="Carrot"
				Description="What's up, Doc?"
				Hydrate=0
				Fill=15
				Calories=52

				Price=43
				Path="Food/Carrot"
		//Onion
			Onion
				icon_state="Onion"
				Description="Don't tear up eating this."
				Hydrate=0
				Fill=8
				Calories=60

				Price=75
				Path="Food/Onion"
			Cooked_Onion
				icon_state="Onion"
				Description="Fried! Yum!"
				Hydrate=0
				Fill=8
				Calories=62

				Price=95
				Path="Food/Cooked_Onion"
		//Potato
			Potato
				icon_state="Potato"
				Description="Delicious Potatoes!"
				Hydrate=0
				Fill=25
				Calories=161

				Price=55
				Path="Food/Potato"
			Sweet_Potato
				icon_state="Potato"
				Description="Yum! Sweet!"
				Hydrate=2
				Fill=25
				Calories=185

				Price=55
				Path="Food/Sweet_Potato"
		//Brocolli
			Brocolli
				icon_state="Brocolli"
				Description="Stringy leaves. Vegetables?"
				Hydrate=0
				Fill=5
				Calories=27

				Price=35
				Path="Food/Brocolli"
			Cauliflower
				icon_state="Brocolli"
				Description="White Brocolli?"
				Hydrate=0
				Fill=5
				Calories=14

				Price=27
				Path="Food/Cauliflower"
		//Celery
			Celery
				icon_state="Celary"
				Description="Said to be a Negative Calorie food?"
				Hydrate=12
				Fill=8
				Calories=19

				Price=10
				Path="Food/Celery"
		//Mushroom
			Mushroom
				icon_state="Mushroom"
				Description="Don't get high."
				Hydrate=0
				Fill=2
				Calories=15

				Price=10
				Path="Food/Mushroom"
		//Pumpkin
			Pumpkin
				icon_state="Pumpkin"
				Description="One large Pumpkin!"
				Hydrate=12
				Fill=55
				Calories=515

				Price=1000
				Path="Food/Pumpkin"
///////////////////////////////////////////////////////
	//Fruits
///////////////////////////////////////////////////////
		//Apples
			Chilled_Red_Apple
				icon_state="Apple"
				Description="A Delicious Red Apple, frozen and chilled!"
				Hydrate=5
				Fill=10
				Calories=190

				Price=90
				Path="Food/Chilled_Red_Apple"
			Red_Apple
				icon_state="Apple"
				Description="Delicious Red Apple."
				Hydrate=5
				Fill=10
				Calories=90

				Price=41
				Path="Food/Red_Apple"
			Chilled_Yellow_Apple
				icon_state="Apple"
				Description="A Delicious Golden Delicious Apple, frozen and chilled!"
				Hydrate=10
				Fill=8
				Calories=190

				Price=142
				Path="Food/Yellow_Apple"
			Yellow_Apple
				icon_state="Apple"
				Description="A Golden Delicious Apple."
				Hydrate=10
				Fill=8
				Calories=90

				Price=42
				Path="Food/Chilled_Yellow_Apple"
			Green_Apple
				icon_state="Apple"
				Description="A sour but good Apple."
				Hydrate=8
				Fill=12
				Calories=90

				Price=44
				Path="Food/Green_Apple"
			Chilled_Green_Apple
				icon_state="Apple"
				Description="A Delicious sour but good Apple, frozen and chilled!"
				Hydrate=8
				Fill=12
				Calories=190

				Price=144
				Path="Food/Chilled_Green_Apple"
		//Orange
			Orange
				icon_state="Orange"
				Description="Tangy!"
				Hydrate=25
				Fill=9
				Calories=62

				Price=40
				Path="Food/Orange"
			Chilled_Orange
				icon_state="Orange"
				Description="Delicious! Tangy! Frozen and Chilled!"
				Hydrate=25
				Fill=9
				Calories=162

				Price=140
				Path="Food/Chilled_Orange"
			Tangerine
				icon_state="Orange"
				Description="Tangy!"
				Hydrate=20
				Fill=10
				Calories=37

				Price=38
				Path="Food/Tangerine"
			Chilled_Tangerine
				icon_state="Orange"
				Description="Delicious! Tangy! Frozen and Chilled!"
				Hydrate=20
				Fill=10
				Calories=137

				Price=138
				Path="Food/Chilled_Tangerine"
			Grapefruit
				icon_state="Orange"
				Description="Citrusy!"
				Hydrate=26
				Fill=10
				Calories=52

				Price=40
				Path="Food/Grapefruit"
			Chilled_Grapefruit
				icon_state="Orange"
				Description="Delicious! Citrusy! Frozen and Chilled!"
				Hydrate=26
				Fill=10
				Calories=152

				Price=140
				Path="Food/Chilled_Grapefruit"
		//Bananas
			Banana
				icon_state="Banana"
				Description="A great meal that you peel and eat."
				Hydrate=0
				Fill=15
				Calories=105

				Price=37
				Path="Food/Banana"
		//Grapes
			Purple_Grapes
				icon_state="Grapes"
				Description="Juicy but slightly bitter!"
				Hydrate=8
				Fill=8
				Calories=53

				Price=49
				Path="Food/Purple_Grapes"
			Red_Grapes
				icon_state="Grapes"
				Description="Juicy!"
				Hydrate=15
				Fill=6
				Calories=53

				Price=48
				Path="Food/Red_Grapes"
			Green_Grapes
				icon_state="Grapes"
				Description="Juicy!"
				Hydrate=15
				Fill=6
				Calories=53

				Price=50
				Path="Food/Green_Grapes"
		//Pineapple
			Pineapple
				icon_state="Pineapple"
				Description="Delicious, fruity and juicy, but don't prick yourself!"
				Hydrate=18
				Fill=10
				Calories=78

				Price=210
				Path="Food/Pineapple"
			Chilled_Pineapple
				icon_state="Pineapple"
				Description="Delicious, fruity and juicy, but don't prick yourself! Frozen and Chilled!"
				Hydrate=18
				Fill=10
				Calories=178

				Price=310
				Path="Food/Chilled_Pineapple"
		//Watermelon
			Watermelon
				icon_state="Watermelon"
				Description="Minus the seeds, this stuff is delicious!"
				Hydrate=25
				Fill=12
				Calories=46

				Price=150
				Path="Food/Watermelon"
			Chilled_Watermelon
				icon_state="Watermelon"
				Description="Minus the seeds, this stuff is delicious! Frozen and Chilled!"
				Hydrate=25
				Fill=12
				Calories=146

				Price=250
				Path="Food/Chilled_Watermelon"
///////////////////////////////////////////////////////
	//Dairy
///////////////////////////////////////////////////////
///////////////////////////////////////////////////////
	//Meats
///////////////////////////////////////////////////////



///////////////////////////////////////////////////////
	//Junk
///////////////////////////////////////////////////////
//Sweets
	//Cake
			Vanilla_Cake
				name="Vanilla Cake"
				icon_state="Cake"
				Description="Delicious!"
				Hydrate=0
				Fill=15
				Calories=280

				Price=300
				Path="Food/Vanilla_Cake"
			Vanilla_Cake_Frosting
				name="Vanilla Cake w/ Frosting"
				icon_state="Cake"
				Description="Delicious!"
				Hydrate=0
				Fill=15
				Calories=350

				Price=350
				Path="Food/Vanilla_Cake_Frosting"
			Chocolate_Cake
				icon_state="Chocolate Cake"
				Description="Delicious!"
				Hydrate=0
				Fill=15
				Calories=350

				Price=350
				Path="Food/Chocolate_Cake"
			Chocolate_Cake_Frosting
				name="Chocolate Cake w/ Frosting"
				icon_state="Chocolate Cake"
				Description="Delicious!"
				Hydrate=0
				Fill=15
				Calories=400

				Price=400
				Path="Food/Chocolate_Cake_Frosting"

	//Chocolate
			Hermies_Milk_Chocolate_Bar
				icon_state="Chocolate"
				Description="Delicious!"
				Hydrate=0
				Fill=8
				Calories=280

				Price=80
				Path="Food/Hermies_Milk_Chocolate_Bar"
			Hermies_Dark_Chocolate_Bar
				icon_state="Chocolate"
				Description="Delicious!"
				Hydrate=0
				Fill=8
				Calories=180

				Price=80
				Path="Food/Hermies_Dark_Chocolate_Bar"
	//Ice Cream
			Vanilla_Ice_Cream_Cone
				icon_state="Ice Cream"
				Description="Delicious!"
				Hydrate=2
				Fill=8
				Calories=260

				Price=100
				Path="Food/Vanilla_Ice_Cream_Cone"
			Chilled_Hermies_Milk_Chocolate_Bar
				icon_state="Chocolate"
				Description="Delicious!"
				Hydrate=0
				Fill=8
				Calories=280

				Price=80
				Path="Food/Hermies_Milk_Chocolate_Bar"
			Chilled_Hermies_Dark_Chocolate_Bar
				icon_state="Chocolate"
				Description="Delicious!"
				Hydrate=0
				Fill=8
				Calories=180

				Price=80
				Path="Food/Hermies_Dark_Chocolate_Bar"
///////////////////////////////////////////////////////
	//Food_Combos
///////////////////////////////////////////////////////
		//Fried
			Fried_Mushroom
				icon_state="Mushroom"
				Description="Don't get burned!"
				Hydrate=0
				Fill=12
				Calories=44

				Price=40
				Path="Food/Fried_Mushroom"
		//Boiled
			Boiled_Mushroom
				icon_state="Mushroom"
				Description="Soft! Yum!"
				Hydrate=2
				Fill=10
				Calories=44

				Price=37
				Path="Food/Boiled_Mushroom"
		//Sauteed
			Sauteed_Mushroom
				name="Sautéed Mushroom"
				icon_state="Mushroom"
				Description="NICE!"
				Hydrate=2
				Fill=15
				Calories=126

				Price=61
				Path="Food/Sauteed_Mushroom"
		//Soups
			Cream_Of_Mushroom_Soup
				icon_state="Soup"
				Description="Campell's!"
				Hydrate=50
				Fill=25
				Calories=400

				Price=250
				Path="Food/Cream_Of_Mushroom_Soup"
			Boiled_Carrots
				icon_state="Soup"
				Description="What's up, Monsieur?"
				Hydrate=1
				Fill=15
				Calories=152

				Price=250
				Path="Food/Boiled_Carrots"
		//Combos
			Curry_And_Rice
				icon_state="Curry"
				Description="Prepare for some heat!"
				Hydrate=0
				Fill=75
				Calories=400

				Price=550
				Path="Food/Curry_And_Rice"
			Curry_Of_Life
				icon_state="Curry"
				Description="No seriously, prepare for some HEAT!!!"
				Hydrate=100
				Fill=100
				Calories=800

				Price=1550
				Path="Food/Curry_Of_Life"

///////////////////////////////////////////////////////
//Drinks
			Water
				icon_state="Water"
				Description="Water in a nice bottle. The single best quencher out there."
				Hydrate=50
				Calories=0
				Path="Food/Water"