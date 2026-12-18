obj/Inventory
	Items
		Art_Books
			icon_state="Books"
			Description="Teaches you how to draw."
			BuyOne=1
			var/PassiveGet=""
			var
				PassiveRequired=""
			Click()
				if(src.MerchantHasIt)
					return
				var/Intelligence=0
				for(var/obj/Passives/Basic/Learning_Passives/Creativity/D in usr.Passives)
					Intelligence=1
				if(!Intelligence)
					usr<<"This book feels a little difficult for you.";return
				if(PassiveRequired!="")
					var/T=text2path("/obj/Passives/[PassiveRequired]")
					var/HaveIt=0
					var/obj/Passives/P=new T
					for(P in usr.Passives)
						HaveIt=1
					if(!HaveIt)
						usr<<"It seems you don't have the proper passives to learn this technique.";usr.alreadytalkingtohim=0
						return
				usr<<"[src.name] added into your Potential Passives List!"
				usr.PPasives_Add(PassiveGet)
			How_To_Birds
				name="How To: Birds"
				Path="Art_Books/How_To_Birds"
				PassiveRequired="Basic/Art_Passives/Artist"
				PassiveGet="Basic/Art_Passives/Birds"
				Price=5000
			How_To_Spiders
				name="How To: Spiders"
				Path="Art_Books/How_To_Spiders"
				PassiveRequired="Basic/Art_Passives/Artist"
				PassiveGet="Basic/Art_Passives/Spiders"
				Price=5000
		Educational_Books
			icon_state="Books"
			BuyOne=1
			var/PassiveGet=""
			var
				PassiveRequired=""
			Click()
				if(src.MerchantHasIt)
					return
				var/Intelligence=0
				for(var/obj/Passives/Basic/Learning_Passives/Intelligence/D in usr.Passives)
					Intelligence=1
				if(!Intelligence)
					usr<<"This book feels a little difficult for you.";return
				if(PassiveRequired!="")
					var/T=text2path("/obj/Passives/[PassiveRequired]")
					var/HaveIt=0
					var/obj/Passives/P=new T
					for(P in usr.Passives)
						HaveIt=1
					if(!HaveIt)
						usr<<"It seems you don't have the proper passives to learn this technique.";usr.alreadytalkingtohim=0
						return
				usr<<"[src.name] added into your Potential Passives List!"
				usr.PPasives_Add(PassiveGet)
			Human_Biology
				Path="Educational_Books/Human_Biology"
				PassiveRequired=""
				PassiveGet="Ninjutsu/Medical_Passives/Human_Biology"
				Price=5000
			Human_Biology_Skeletal_System
				name="Human Biology: The Skeletal System"
				Path="Educational_Books/Human_Biology_Skeletal_System"
				PassiveRequired="Ninjutsu/Medical_Passives/Human_Biology"
				PassiveGet="Ninjutsu/Medical_Passives/Skeletal_System"
				Price=1000
			Human_Biology_Respitory_System
				name="Human Biology: The Respitory System"
				Path="Educational_Books/Human_Biology_Respitory_System"
				PassiveRequired="Ninjutsu/Medical_Passives/Human_Biology"
				PassiveGet="Ninjutsu/Medical_Passives/Respitory_System"
				Price=1000
			Human_Biology_Nervous_System
				name="Human Biology: The Nervous System"
				Path="Educational_Books/Human_Biology_Nervous_System"
				PassiveRequired="Ninjutsu/Medical_Passives/Human_Biology"
				PassiveGet="Ninjutsu/Medical_Passives/Nervous_System"
				Price=1000
			Human_Biology_Circulatory_System
				name="Human Biology: The Circulatory System"
				Path="Educational_Books/Human_Biology_Circulatory_System"
				PassiveRequired="Ninjutsu/Medical_Passives/Human_Biology"
				PassiveGet="Ninjutsu/Medical_Passives/Circulatory_System"
				Price=1000
			Human_Biology_Digestive_System
				name="Human Biology: The Digestive System"
				Path="Educational_Books/Human_Biology_Digestive_System"
				PassiveRequired="Ninjutsu/Medical_Passives/Human_Biology"
				PassiveGet="Ninjutsu/Medical_Passives/Digestive_System"
				Price=1000
			Human_Biology_Immune_System
				name="Human Biology: The Immune System"
				Path="Educational_Books/Human_Biology_Immune_System"
				PassiveRequired="Ninjutsu/Medical_Passives/Human_Biology"
				PassiveGet="Ninjutsu/Medical_Passives/Immune_System"
				Price=1000
			Clockworks
				Path="Educational_Books/Clockworks"
				PassiveRequired=""
				PassiveGet="Basic/Age_Passives/Clockworks"
				Price=1200
			Weight_Watcher
				Path="Educational_Books/Weight_Watcher"
				PassiveRequired=""
				PassiveGet="Basic/Food_Passives/Weight_Watcher"
				Price=1200

			Silent_Killing
				icon_state="Scroll"
				Path="Educational_Books/Silent_Killing"
				PassiveRequired="Basic/Attack_Passives/Swift"
				PassiveGet="Fighting/Fighting_Styles/Silent_Killing_Passives"
				Price=1200
		Scrolls
			icon_state="Scroll"
		Learning_Scrolls
			icon_state="Scroll"
			DblClickToUse=1
			BuyOne=1
			var
				PassiveRequired=""
				PassiveRequiredd=""
				PassiveRequireddd=""

				TimeFrame=30//In Seconds
				JutsuGiven=""
			Click()
				if(src.MerchantHasIt)
					usr<<output(null,"Shopkeeper.Info")
					usr<<output("<b>[src.name]</b></br>[src.Description]</br></br>Cost:[src.Price]</br></br><i>Double Click to purchase.</i>", "Shopkeeper.Info")
				else
					usr<<"[src.Description]."
					if(src.DblClickToUse)
						usr<<"Double Click To Use."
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

										var/FoundThem=0
										var/obj/Inventory/Items/xxA=new T
										for(xxA in usr.Items)
											xxA.Amount+=S
											FoundThem=1;xxA.Update()
										if(!FoundThem)
											var/obj/Inventory/Items/A = new T
											A.MerchantOwner=null;A.MerchantHasIt=0
											A.Amount=S;usr.Items+=A
										usr<<sound('SFX/Cash.wav',0)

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
				else
					if(usr.alreadytalkingtohim)
						return
					var/C=text2path("/obj/Slots/Skillcards/[JutsuGiven]")
					var/obj/Slots/Skillcards/Ra=new C
					var/HaveItt=0
					for(Ra in usr.Passives)
						HaveItt=1
					if(HaveItt)
						usr<<"You already know this technique!";usr.alreadytalkingtohim=0;return


					usr<<"You read the scroll.";usr.alreadytalkingtohim=1
					if(PassiveRequired!="")
						var/T=text2path("/obj/Passives/[PassiveRequired]")
						var/obj/Passives/P=new T
						var/HaveIt=0
						for(var/obj/Passives/Pr in usr.Passives)
							if(Pr.type==P.type)
								HaveIt=1
						if(!HaveIt)
							usr<<"It seems you don't have the proper passives to learn this technique.";usr.alreadytalkingtohim=0
							return
					if(PassiveRequiredd!="")
						var/T=text2path("/obj/Passives/[PassiveRequiredd]")
						var/obj/Passives/P=new T
						var/HaveIt=0
						for(var/obj/Passives/Pr in usr.Passives)
							if(Pr.type==P.type)
								HaveIt=1
						if(!HaveIt)
							usr<<"It seems you don't have the proper passives to learn this technique.";usr.alreadytalkingtohim=0
							return
					if(PassiveRequireddd!="")
						var/T=text2path("/obj/Passives/[PassiveRequireddd]")
						var/obj/Passives/P=new T
						var/HaveIt=0
						for(var/obj/Passives/Pr in usr.Passives)
							if(Pr.type==P.type)
								HaveIt=1
						if(!HaveIt)
							usr<<"It seems you don't have the proper passives to learn this technique.";usr.alreadytalkingtohim=0
							return
					if(TimeFrame>60)
						if(TimeFrame>3600)
							var/TheTimeFrameInHours=TimeFrame/3600
							usr<<"You begin to read and learn how to use the technique. Stand still for [TheTimeFrameInHours] hours to learn this technique!"

						else
							var/TheTimeFrameInMinutes=TimeFrame/60
							usr<<"You begin to read and learn how to use the technique. Stand still for [TheTimeFrameInMinutes] minutes to learn this technique!"

					else
						usr<<"You begin to read and learn how to use the technique. Stand still for [TimeFrame] seconds to learn this technique!"
					var/turf/T=usr.loc
					var/A=TimeFrame
					while(usr.loc==T&&A>0)
						A--
						sleep(10)
					usr.alreadytalkingtohim=0
					if(usr.loc!=T&&A>0)
						usr<<"You moved, losing concentration. Read it again some other time.";usr.alreadytalkingtohim=0
					if(A==0)
						usr<<"You've learned the [name] technique, and it has been added to your Skillcards!";;usr.alreadytalkingtohim=0
						usr.Give_Skillcard("[JutsuGiven]")
						usr<<"The scroll has destroyed itself.";del(src)
			Clan
				Ketsueki
					Blood_Manipulation
						PassiveRequired="Clans/Ketsueki/Blood_Manipulation"
						Price=10000
						Blood_Siphon
							JutsuGiven="Blood_Siphon"
							PassiveRequiredd="Clans/Ketsueki/The_Fourth_Blood"
							Path="Learning_Scrolls/Clan/Ketsueki/Blood_Manipulation/Blood_Siphon"
						Pressure_Of_The_Depths
							Description="When a target afflicted by the fourth seal comes under the effects of Pressure of the Depths, the target's blood pressure spikes rendering them unable to gain blood at any percentage for a minute. While the target moves around, they hemorrhage the blood they would have regenerated in that time, spewing it all over the floor."
							JutsuGiven="Pressure_Of_The_Depths"
							Path="Learning_Scrolls/Clan/Ketsueki/Pressure_Of_The_Depths"
							PassiveRequiredd="Clans/Ketsueki/The_Fourth_Blood"
			Ninjutsu
				Basic_Scrolls
					Ninjutsu_Scrolls
						PassiveRequired="Basic/Handseal_Passives/Handseal_Mastery"
						Clone_Jutsu
							JutsuGiven="Clone_Jutsu"
							Price=10000
							Path="Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Clone_Jutsu"
						Subsitution_Jutsu
							JutsuGiven="Subsitution_Jutsu"
							Price=10000
							Path="Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Subsitution_Jutsu"
						Transformation_Jutsu
							JutsuGiven="Transformation_Jutsu"
							Price=10000
							Path="Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Transformation_Jutsu"

						Shadow_Clone_Jutsu
							JutsuGiven="Shadow_Clone_Jutsu"
							PassiveRequiredd="Basic/Clone_Passives/Real_Clone"
							Price=10000
							TimeFrame=120
							Path="Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Shadow_Clone_Jutsu"
						Multi_Shadow_Clone_Jutsu
							JutsuGiven="Multi_Shadow_Clone_Jutsu"
							PassiveRequiredd="Basic/Clone_Passives/Real_Clone"
							Price=20000
							TimeFrame=240
							Path="Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Multi_Shadow_Clone_Jutsu"
						Shadow_Shuriken_Jutsu
							JutsuGiven="Shadow_Shuriken_Jutsu"
							PassiveRequiredd="Basic/Clone_Passives/Real_Clone"
							PassiveRequireddd="Weapon/Shuriken_Passives/Shuriken_Mastery"
							Price=15000
							TimeFrame=120
							Path="Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Shadow_Shuriken_Jutsu"
						Shadow_Clone_Explosion
							JutsuGiven="Shadow_Clone_Explosion"
							PassiveRequiredd="Basic/Clone_Passives/Real_Clone"
							PassiveRequireddd="Basic/Chakra_Control_Passives/Adequate_Chakra_Control"
							Price=30000
							TimeFrame=120
							Path="Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Shadow_Clone_Explosion"


						Hand_Of_Nature_Jutsu
							JutsuGiven="Hand_Of_Nature"
							PassiveRequiredd="Basic/Clone_Passives/Real_Clone"
							Price=10000
							TimeFrame=120//2.5 Minutes
							Path="Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Hand_Of_Nature_Jutsu"

				Elemental_Scrolls
					TimeFrame=60
					Fire_Techniques
						PassiveRequired="Elemental/Fire_Style_Passives/Fire_Style"
						Phoenix_Fire_Jutsu
							PassiveRequiredd="Elemental/Fire_Style_Passives/Fireball_Coming"
							JutsuGiven="Phoenix_Fire"
							Price=10000
							Path="Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu"

						Phoenix_Magatama_Jutsu
							PassiveRequiredd="Elemental/Fire_Style_Passives/Fireball_Coming"
							PassiveRequireddd="Basic/Shape_Manipulation_Passives/Adequate_Shape_Manipulation"
							JutsuGiven="Phoenix_Magatama"
							Price=25000
							Path="Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Magatama_Jutsu"

						Burning_Ash_Jutsu
							PassiveRequiredd="Elemental/Fire_Style_Passives/Smokescreen"
							PassiveRequireddd="Elemental/Fire_Style_Passives/Flammable_Gas"
							JutsuGiven="Burning_Ash"
							Price=25000
							TimeFrame=120
							Path="Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Burning_Ash_Jutsu"
						Great_Fire_Majestic_Annihilation_Jutsu
							PassiveRequiredd="Basic/Nature_Manipulation_Passives/Advanced_Nature_Manipulation"
							PassiveRequireddd="Elemental/Fire_Style_Passives/Dragonbreath"
							JutsuGiven="Great_Fire_Majestic_Annihilation"
							Price=50000
							TimeFrame=240
							Path="Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Great_Fire_Majestic_Annihilation_Jutsu"
						Great_Blazeball_Jutsu
							PassiveRequiredd="Elemental/Fire_Style_Passives/Fireball_Coming"
							PassiveRequireddd="Elemental/Fire_Style_Passives/Dragonbreath"
							JutsuGiven="Great_Blazeball"
							Price=35000
							TimeFrame=240
							Path="Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Great_Blazeball_Jutsu"


						Will_O_Wisp
							Description="Summons a set of Fire Mines in a 3x3 box on top of the user. When something enters the range of the Mines, they gradually creep towards that something and ignite. Each Mine, has its own individual detection range. If a person moves close enough for just one mine to detect them only that one mine will follow them."
							PassiveRequiredd="Basic/Nature_Manipulation_Passives/Adept_Nature_Manipulation"
							PassiveRequireddd="Basic/Shape_Manipulation_Passives/Adequate_Shape_Manipulation"
							JutsuGiven="Will_O_Wisp"
							Price=15000
							TimeFrame=60
							Path="Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Will_O_Wisp"

						Flame_Avatar
							Description="Enemies within melee range have a burning degeneration effect applied to them, as long as they are within melee range. User takes severely less fire damage from all Katon techniques. Suiton removes Flame Avatar, Fuuton causes the player in Flame Avatar to explode. Players in Flame Avatar struggle significantly quicker out of all binds. This move is usable in binds, and while stunned. User is forced to walk."
							PassiveRequiredd="Elemental/Fire_Style_Passives/Inferno_Body"
							PassiveRequireddd="Basic/Nature_Manipulation_Passives/Advanced_Nature_Manipulation"
							JutsuGiven="Flame_Avatar"
							Price=25000
							TimeFrame=60
							Path="Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Flame_Avatar"

					Water_Techniques
						PassiveRequired="Elemental/Water_Style_Passives/Water_Style"
						Soap_Bubble_Jutsu
							PassiveRequiredd="Elemental/Water_Style_Passives/Bubble"
							JutsuGiven="Soap_Bubble_Jutsu"
							Price=10000
							TimeFrame=120
							Path="Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Water_Techniques/Soap_Bubble_Jutsu"

					Lightning_Techniques
						PassiveRequired="Elemental/Lightning_Style_Passives/Lightning_Style"
					Wind_Techniques
						PassiveRequired="Elemental/Wind_Style_Passives/Wind_Style"
					Earth_Techniques
						PassiveRequired="Elemental/Earth_Style_Passives/Earth_Style"
		Books
			icon_state="Books"
			BuyOne=1
			var/Readd=0
			var/Story="This book is empty."
			Click()
				var/A={"
				<html>
				<STYLE>BODY{font-family: Verdana}</STYLE>
				<head>
				</br><b>[src.name]</b>
				</head>
				<body text=#382E1C>
				<br>
				<br>
				<br>
				<p>[src.Story]
				<p>\
				<br>\
				</body></html>
				"}
				var/tmp/html
				html = {"
				<html>
					<head>
						<style type="text/css">
							body {
								background-image: url("http://img707.imageshack.us/img707/653/paperbg.jpg");
								background-attachment: fixed;
								font-family: Arial, Times, Tahoma, sans-serif
							}
							th {
								font-weight: bold;
								font-size: 10pt
							}
							tr {
								font-size: 12pt;
								padding: 2px. 10px, 2,px, 10px
							}
						</style>
					</head>
				"}
				usr<<"You open up [src.name]!"
				usr << browse("[html][A]","size=500x672,window=[src.name];titlebar=1;can_close=1;can_minimize=0")
				src.Readd=1
			Old_History_Books
				PRENFF
				WON
				NATS
				NFF
					Uchiha_Vasil
						Story="A strong, <b>powerful</b> Uchiha whom belonged to the Hidden Leaf during it's formation. His chakra was so strong that it was said to break the barrier itself in the Hidden Leaf Village. He was slaughtered all together, but his chakra was so vast that even here in the Iron Country we were capable of feeling it's traces scattered around the world.\
							<p><p> This was over 1000 years ago.\
							<p><p>Although it's hard, over time we've found traces of his Chakra in certain areas. These areas emit magma from the ground, reminscent of his Powerful Fire Chakra. It is said the Tairo Volcano has the most of his chakra."
			Clan_Based_Books
				Ketsueki_Clan

					The_Seals
						Story="The Fuuinjutsu of the Ketsueki Clan are very sacred techniques passed down over the generations. These sealing techniques are remiscent of the previous <b><i>Vamp</i></b> and we await his next return to show us more techniques. \
							<p><b>To show us the way.</b>\
							<p><p>\
							<p><b>1st Seal</b> - This seal utilizes the blood on your body made of Ketsueki Clan genetics. This seal literally, temporarily, effects your DNA. For a short time, the acidic and Vampiric qualities of your blood become 0 allowing you to replenish your Chakra. <b>Although this is very dangerous, as to with your normal blood now, you can die of blood loss.\
							<p><p><b>2nd Seal</b> - This seal does the same as the other seal. As long as this seal is activated, your body's muscles become strengthened with the blood of Vamp, allowing you to move at faster speeds. \
							<p><p><b>3rd Seal</b> - This seal places a Seal on your heart. Through utilizing this Seal, you will temporarily stop your Heart for this, thus potentially damaging your organs. Though, Blood will shoot from all parts of your body, allowing you a wide range of acidic blood everywhere. As long as this seal is active, you can simply press X to keep it up.\
							<p><p><b>4th Seal</b> - This seal places a Seal on your Eyes, and then your target's heart. If they have sealing tags, it won't work. Through using this Seal, your opponent will constantly have their Blood Drained from their body to yours. This is very helpful, as their Blood will replenish your Blood and your Organs."
				Uchiha_Clan
					Argon_The_Great
						Story="Legends speak of a very powerful Uchiha members. His name was Uchiha, Argon. His power was so vast that he commanded an army under the name of Storm, equivalent to his strength. We believe him to be the founder, and creator of the Uchiha Clan.\
							With his mighty hands he created the world using his powerful variant of Mangekyo Sharingan. Upon seeing what his family has done after creating the gifted Sharingan, Argon raised his hands the Angels he commanded destroyed the upper world.\
							Our fellow Uchiha bretheren survived it, along with other ninja worthy to face Argon. No one knows how he looks, but as far as we know, he is our God."
					The_Eye_Of_Succubus
						Story="The eye of succubus was a legendary technique, created by the famous Uchiha ninja, Uchiha, Yuri. It was a genjutsu utilizing the Sharingan Eye.\
							The technique itself was a powerful genjutsu that was so strong that it blinded the user temporarily and caused vast amounts of damage to their body, but through using it\
							the ninja could make any one person fall into such a Mad Obsession with them that they would become their slave. The technique didn't end there though, ultimately.\
							The technique, would also unlock a Sharingan into the user's eyes, transfering Yuri's powers over to them. With this power it could create a vast amount of warriors following after that one ninja, all with Sharingan.\
							This technique could never be researched though because Yuri would never use it."
					Maximo_The_Great
						Story="Uchiha, Maximo led the Uchiha Clan to their home in Hidden Sound Village. The once leader of Hidden Cloud Village, he is the most prestiged Uchiha Clan Leader to have led our honorable Clan.\
							We were stranded in the country side as a Rouge Clan. I for one am happy to have found our home."
					Four_Tomoes
						Story="I've seen it happen before. Four Tomoe appearing in a ninja. I'm sure it's possible, the Sharingan is limitless in possibilities and can hold endless amount of different powers.\
							I'm sure of it."
			Elemental_Based_Books
				Fire
				Water
				Earth
				Lightning
				Wind
