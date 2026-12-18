mob/NPC
	Merchants
		NPC_Type="Merchants"
		CNNPC=1
		var
			ClanBased=0
			VillageBased=0
			PuppetSalesman=0
		verb/Command()
			set src in oview(1)
			set name="Command"
			set hidden=1
			if(usr.alreadytalkingtohim)
				return
			if(src.ClanBased)
				if(usr.Clan!=src.Clan)
					usr<<"The Merchant refuses to sell you anything because you don't belong to their Clan.";return
				else
					var/GotIt=0
					if(src.Clan=="Ketsueki")
						for(var/obj/Passives/Clans/Ketsueki/Ketsueki_Pride/A in usr.Passives)
							GotIt=1
					if(src.Clan=="Yotsuki")
						for(var/obj/Passives/Clans/Yotsuki/Yotsuki_Pride/A in usr.Passives)
							GotIt=1
					if(src.Clan=="Yamanaka")
						for(var/obj/Passives/Clans/Yamanaka/Yamanaka_Pride/A in usr.Passives)
							GotIt=1
					if(src.Clan=="Uchiha")
						for(var/obj/Passives/Clans/Uchiha/Uchiha_Pride/A in usr.Passives)
							GotIt=1
					if(!GotIt)
						usr<<"Well first you must have pride in your own Clan!";return
			if(src.VillageBased)
				if(usr.Village!=src.Village)
					usr<<"The Merchant refuses to sell you anything because your Village Affiliation.";usr.alreadytalkingtohim=0;return
			usr.alreadytalkingtohim=1
			if(src.PuppetSalesman)
				var/CanTalkToHim=0
				for(var/obj/Passives/Ninjutsu/Puppet_Master_Passives/Puppet_Master/D in usr.Passives)
					CanTalkToHim=1
				if(!CanTalkToHim)
					usr<<"You don't seem like a Puppet Master...I can't sell you anything here.";usr.alreadytalkingtohim=0;return

			winset(usr,"Shopkeeper","is-visible=true")

			var/X=0
			for(var/obj/Inventory/O in src.contents)//Loop through all the items in the players contents
				winset(usr, "Buy.Itemz1", "current-cell=1,[++X]")	//Add multiple cells horizontally for each obj
				usr << output(O, "Buy.Itemz1")//Send the obj's in src.contents to the Grid
			winset(usr,"Buy.Itemz1", "cells=[X]")

mob/verb/CloseMerchants()
	set hidden=1
	usr.alreadytalkingtohim=0
	winset(usr,"Shopkeeper","is-visible=false")
mob
	NPC
		Lottery
			Lottery_Raffler
				New()
					src.Generate_Random_Body()
					..()
				verb/Command()
					set src in oview(1)
					set name="Command"
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					usr.alreadytalkingtohim=1
					var/RaffleAmount=250000
					if(src.Village=="Leaf")
						RaffleAmount=LeafLotto
					if(src.Village=="Sound")
						RaffleAmount=SoundLotto
					if(src.Village=="Rain")
						RaffleAmount=RainLotto
					if(src.Village=="Rock")
						RaffleAmount=RockLotto
					var/LottoNom=0
					if(src.Village=="Leaf")
						LottoNom=LeafWinningNumber
					if(src.Village=="Rock")
						LottoNom=RockWinningNumber
					if(src.Village=="Rain")
						LottoNom=RainWinningNumber
					if(src.Village=="Sound")
						LottoNom=SoundWinningNumber
					var/msg="The current Prize is [RaffleAmount] and the winning numbers are [LottoNom]! Would you like to try for the lottery, the price is 1000?"
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

					switch(input(usr,"Would you like a ticket?","Lotto Ticket?") in list("Yes","No"))
						if("Yes")
							if(usr.Ryo<1000)
								usr<<"You don't have enough Ryo.";usr.alreadytalkingtohim=0;return
							usr.Ryo-=1000
							if(src.Village=="Leaf")
								LeafLotto+=1000
							if(src.Village=="Sound")
								SoundLotto+=1000
							if(src.Village=="Rain")
								RainLotto+=1000
							if(src.Village=="Rock")
								RockLotto+=1000

							usr<<"You read your lottery ticket...You got..."
							var/Number=rand(0,999999)
							usr<<"[Number]."
							if(Number==LottoNom)
								usr<<"Aww try a-..What? YOU WON! YOU WON YOU WON YOU WON!!!"
								var/Tax=0
								if(src.Village=="Leaf")
									Tax=RaffleAmount*(Leaf_Tax_Rate*0.01);LeafVillagePool+=Tax
									LeafLotto=250000
								if(src.Village=="Rock")
									Tax=RaffleAmount*(Rock_Tax_Rate*0.01);RockVillagePool+=Tax
									RockLotto=250000
								if(src.Village=="Sound")
									Tax=RaffleAmount*(Sound_Tax_Rate*0.01);SoundVillagePool+=Tax
									SoundLotto=250000
								if(src.Village=="Rain")
									Tax=RaffleAmount*(Rain_Tax_Rate*0.01);RainVillagePool+=Tax
									RainLotto=250000
								RaffleAmount-=Tax
								usr<<"Your Village has taken a percentage of the price. You have raffled in [RaffleAmount]! Congratualtions."
								usr.Ryo+=RaffleAmount
							else
								usr<<"Aww try again. Maybe next time. It is the lottery."
					usr.alreadytalkingtohim=0
				Leaf_Village
					Village="Leaf"
					Leaf_Village_Lottery
						name="Leaf Village Lottery(NPC)"
				Rain_Village
					Village="Rain"
					Rain_Village_Lottery
						name="Rain Village Lottery(NPC)"
				Rock_Village
					Village="Rock"
					Rock_Village_Lottery
						name="Rock Village Lottery(NPC)"
				Sound_Village
					Village="Sound"
					Sound_Village_Lottery
						name="Sound Village Lottery(NPC)"
		Crafting_Merchant
			Alchemy_Merchant
				New()
					src.Generate_Random_Body()
					..()
				verb/Command()
					set src in oview(1)
					set name="Command"
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					var/msg="I'm a professional Alchemist. I mix the materials you give to me and I'll give it back to you which then you can name it to whatever you see fit. Are you interested, it costs a bit even if you fail in making what you desire."
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

					switch(input(usr,"Would you like to mix?","But does it blend?") in list("Yes","No"))
						if("Yes")
							switch(input(usr,"What would you like to make?","But does it blend?") in list("Potion/Poison","Drink","Cancel"))
								if("Drink")
									usr<<"Soon, but not in currently. If you see this remind me though."
								if("Potion/Poison")
									var/list/OptionsOfGreen=list("")
									var/Count=0
									for(var/obj/Inventory/Materials/A in usr.Materials)
										OptionsOfGreen+=A
										Count+=A.Amount
									if(Count<3)
										usr<<"You need at least 3 items to mix!"
									else
										Choice1
										var/obj/Inventory/Materials/ArZ=input("What would you like to put in? You have to put in 3 things.") in OptionsOfGreen + list("Cancel")
										if("Cancel")
											usr.alreadytalkingtohim=0;return
										if(ArZ.Amount<=0)
											usr<<"You don't have any to place in there.";goto Choice1

										ArZ.Amount--
										Choice2
										var/obj/Inventory/Materials/ArZz=input("What else would you like to put in? You have to put in 2 more things.") in OptionsOfGreen + list("Cancel")
										if(ArZz.Amount<=0)
											usr<<"You don't have any to place in there.";goto Choice2
										if("Cancel")
											ArZ.Amount++
											usr.alreadytalkingtohim=0;return
										ArZz.Amount--
										Choice3
										var/obj/Inventory/Materials/ArZzz=input("What else would you like to put in? You have to put in 1 more thing.") in OptionsOfGreen + list("Cancel")
										if(ArZzz.Amount<=0)
											usr<<"You don't have any to place in there.";goto Choice3
										if("Cancel")
											ArZ.Amount++
											ArZz.Amount++
											usr.alreadytalkingtohim=0;return
										ArZzz.Amount--


										msg="Hold on now as I mix them."
										usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
										sleep(rand(30,100))
										msg="Here you are, the Potion/Poison was added into your Inventory. It's fresh so you can name it."
										usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
										var/obj/Inventory/Items/Poison/D=new();D.NeverTouched=0
										D.APoisonResistance=(ArZ.APoisonResistance+ArZz.APoisonResistance+ArZzz.APoisonResistance)

										D.APoisonTime=(ArZ.APoisonTime+ArZz.APoisonTime+ArZzz.APoisonTime)

										D.APoisonTimer=(ArZ.APoisonTimer+ArZz.APoisonTimer+ArZzz.APoisonTimer)

										D.APoisonHealthDamage=(ArZ.APoisonHealthDamage+ArZz.APoisonHealthDamage+ArZzz.APoisonHealthDamage)
										D.APoisonStaminaDamage=(ArZ.APoisonStaminaDamage+ArZz.APoisonStaminaDamage+ArZzz.APoisonStaminaDamage)
										D.APoisonChakraDamage=(ArZ.APoisonChakraDamage+ArZz.APoisonChakraDamage+ArZzz.APoisonChakraDamage)
										D.APoisonChakraRDamage=(ArZ.APoisonChakraRDamage+ArZz.APoisonChakraRDamage+ArZzz.APoisonChakraRDamage)

										D.APoisonBonesDamage=(ArZ.APoisonBonesDamage+ArZz.APoisonBonesDamage+ArZzz.APoisonBonesDamage)
										D.APoisonOrgansDamage=(ArZ.APoisonOrgansDamage+ArZz.APoisonOrgansDamage+ArZzz.APoisonOrgansDamage)
										D.APoisonBloodDamage=(ArZ.APoisonBloodDamage+ArZz.APoisonBloodDamage+ArZzz.APoisonBloodDamage)

										D.AParalyzing_Stun=(ArZ.AParalyzing_Stun+ArZz.AParalyzing_Stun+ArZzz.AParalyzing_Stun)
										D.ADeath_Poison=(ArZ.ADeath_Poison+ArZz.ADeath_Poison+ArZzz.ADeath_Poison)

										D.OnlyWorksIfPoisoned=(ArZ.OnlyWorksIfPoisoned+ArZz.OnlyWorksIfPoisoned+ArZzz.OnlyWorksIfPoisoned)
										usr<<"I lied it's free for now cause Kaio is too lazy to take money away for testing. Leave me alone and go play with your poison and die faggot."
					usr.alreadytalkingtohim=0
				Leaf_Village
					Village="Leaf"
					Leaf_Village_Alchemy_Merchant
						name="Leaf Village Alchemy Merchant(NPC)"
				Rain_Village
					Village="Rain"
					Rain_Village_Alchemy_Merchant
						name="Rain Village Alchemy Merchant(NPC)"
				Rock_Village
					Village="Rock"
					Rock_Village_Alchemy_Merchant
						name="Rock Village Alchemy Merchant(NPC)"
				Sound_Village
					Village="Sound"
					Sound_Village_Alchemy_Merchant
						name="Sound Village Alchemy Merchant(NPC)"
mob/NPC
	Merchants
		Sound_Village
			Oasis_Town
				Alchemy
					Poison_Merchant
						name="Oasis Town Poison Merchant(NPC)"
						New()
							var/obj/Inventory/Items/Poison/Basic_Vitality_Poison/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Items/Poison/Basic_Stamina_Poison/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Poison/Basic_Stunning_Poison/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Poison/Desert_Cobra_Poison/RRXR=new()
							RRXR.Amount=rand(1500,2450);src.contents+=RRXR
							var/obj/Inventory/Items/Poison/Desert_Cobra_Antidote/RRXrR=new()
							RRXrR.Amount=rand(1500,2450);src.contents+=RRXrR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()

mob/NPC
	Merchants
		Non_Village_Merchants
			Village=""
			Tea_Village
				Clothing
					Eyewear
						Glasses_Shop
							name="Tea Village Glasses Merchant(NPC)"
							New()
								var/obj/Inventory/Gear/Eyewear/Square_Glasses/R=new()
								R.Amount=rand(1500,2450);src.contents+=R
								var/obj/Inventory/Gear/Eyewear/Round_Glasses/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR
								var/obj/Inventory/Gear/Eyewear/Sunglasses/RRR=new()
								RRR.Amount=rand(1500,2450);src.contents+=RRR
								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src
								src.Generate_Random_Body()
								..()
					Armor
						Leg_Armor_Merchant
							name="Tea Village Leg Armor Merchant(NPC)"
							New()
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Black/R=new()
								R.Amount=rand(1500,2450);src.contents+=R
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Gray/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR

								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Red/RRRR=new()
								RRRR.Amount=rand(1500,2450);src.contents+=RRRR
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Red/RRRRR=new()
								RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Dark_Pink/PP=new()
								PP.Amount=rand(1500,2450);src.contents+=PP
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pink/P=new()
								P.Amount=rand(1500,2450);src.contents+=P

								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Orange/O=new()
								O.Amount=rand(1500,2450);src.contents+=O
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Orange/OO=new()
								OO.Amount=rand(1500,2450);src.contents+=OO

								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Yellow/YYY=new()
								YYY.Amount=rand(1500,2450);src.contents+=YYY
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Yellow/Y=new()
								Y.Amount=rand(1500,2450);src.contents+=Y
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Yellow/YY=new()
								YY.Amount=rand(1500,2450);src.contents+=YY
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/RRR=new()
								RR.Amount=rand(1500,2450);src.contents+=RRR


								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Green/G=new()
								G.Amount=rand(1500,2450);src.contents+=G
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Grass_Green/GGG=new()
								GGG.Amount=rand(1500,2450);src.contents+=GGG
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Green/GG=new()
								GG.Amount=rand(1500,2450);src.contents+=GG
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Army_Green/AGG=new()
								AGG.Amount=rand(1500,2450);src.contents+=AGG
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Green/GGGG=new()
								GGGG.Amount=rand(1500,2450);src.contents+=GGGG

								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Aqua/A=new()
								A.Amount=rand(1500,2450);src.contents+=A
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Sky_Blue/DAA=new()
								DAA.Amount=rand(1500,2450);src.contents+=DAA
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Sky_Blue/AA=new()
								AA.Amount=rand(1500,2450);src.contents+=AA
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Ice_Blue/IAA=new()
								IAA.Amount=rand(1500,2450);src.contents+=IAA


								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Blue/B=new()
								B.Amount=rand(1500,2450);src.contents+=B
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Blue/BB=new()
								BB.Amount=rand(1500,2450);src.contents+=BB

								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Violet/V=new()
								V.Amount=rand(1500,2450);src.contents+=V
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Magenta/M=new()
								M.Amount=rand(1500,2450);src.contents+=M
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Magenta/MM=new()
								MM.Amount=rand(1500,2450);src.contents+=MM
								var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/W=new()
								W.Amount=rand(1500,2450);src.contents+=W

								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src

								src.Generate_Random_Body()
								..()
						Tea_Body_Armor_Merchant
							name="Tea Village Body Armor Merchant(NPC)"
							New()
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Black/R=new()
								R.Amount=rand(1500,2450);src.contents+=R
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Gray/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR

								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Red/RRRR=new()
								RRRR.Amount=rand(1500,2450);src.contents+=RRRR
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Red/RRRRR=new()
								RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Dark_Pink/PP=new()
								PP.Amount=rand(1500,2450);src.contents+=PP
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pink/P=new()
								P.Amount=rand(1500,2450);src.contents+=P

								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Orange/O=new()
								O.Amount=rand(1500,2450);src.contents+=O
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Orange/OO=new()
								OO.Amount=rand(1500,2450);src.contents+=OO

								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Yellow/YYY=new()
								YYY.Amount=rand(1500,2450);src.contents+=YYY
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Yellow/Y=new()
								Y.Amount=rand(1500,2450);src.contents+=Y
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Yellow/YY=new()
								YY.Amount=rand(1500,2450);src.contents+=YY
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/RRR=new()
								RR.Amount=rand(1500,2450);src.contents+=RRR


								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Green/G=new()
								G.Amount=rand(1500,2450);src.contents+=G
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Grass_Green/GGG=new()
								GGG.Amount=rand(1500,2450);src.contents+=GGG
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Green/GG=new()
								GG.Amount=rand(1500,2450);src.contents+=GG
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Army_Green/AGG=new()
								AGG.Amount=rand(1500,2450);src.contents+=AGG
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Green/GGGG=new()
								GGGG.Amount=rand(1500,2450);src.contents+=GGGG

								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Aqua/A=new()
								A.Amount=rand(1500,2450);src.contents+=A
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Sky_Blue/DAA=new()
								DAA.Amount=rand(1500,2450);src.contents+=DAA
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Sky_Blue/AA=new()
								AA.Amount=rand(1500,2450);src.contents+=AA
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Ice_Blue/IAA=new()
								IAA.Amount=rand(1500,2450);src.contents+=IAA


								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Blue/B=new()
								B.Amount=rand(1500,2450);src.contents+=B
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Blue/BB=new()
								BB.Amount=rand(1500,2450);src.contents+=BB

								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Violet/V=new()
								V.Amount=rand(1500,2450);src.contents+=V
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Magenta/M=new()
								M.Amount=rand(1500,2450);src.contents+=M
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Magenta/MM=new()
								MM.Amount=rand(1500,2450);src.contents+=MM
								var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/W=new()
								W.Amount=rand(1500,2450);src.contents+=W

								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src

								src.Generate_Random_Body()
								..()
						Tea_Shoulder_Armor_Merchant
							name="Tea Village Shoulder Armor Merchant(NPC)"
							New()
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Black/R=new()
								R.Amount=rand(1500,2450);src.contents+=R
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Gray/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR

								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Red/RRRR=new()
								RRRR.Amount=rand(1500,2450);src.contents+=RRRR
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Red/RRRRR=new()
								RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Dark_Pink/PP=new()
								PP.Amount=rand(1500,2450);src.contents+=PP
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pink/P=new()
								P.Amount=rand(1500,2450);src.contents+=P

								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Orange/O=new()
								O.Amount=rand(1500,2450);src.contents+=O
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Orange/OO=new()
								OO.Amount=rand(1500,2450);src.contents+=OO

								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Yellow/YYY=new()
								YYY.Amount=rand(1500,2450);src.contents+=YYY
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Yellow/Y=new()
								Y.Amount=rand(1500,2450);src.contents+=Y
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Yellow/YY=new()
								YY.Amount=rand(1500,2450);src.contents+=YY
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/RRR=new()
								RR.Amount=rand(1500,2450);src.contents+=RRR


								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Green/G=new()
								G.Amount=rand(1500,2450);src.contents+=G
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Grass_Green/GGG=new()
								GGG.Amount=rand(1500,2450);src.contents+=GGG
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Green/GG=new()
								GG.Amount=rand(1500,2450);src.contents+=GG
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Army_Green/AGG=new()
								AGG.Amount=rand(1500,2450);src.contents+=AGG
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Green/GGGG=new()
								GGGG.Amount=rand(1500,2450);src.contents+=GGGG

								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Aqua/A=new()
								A.Amount=rand(1500,2450);src.contents+=A
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Sky_Blue/DAA=new()
								DAA.Amount=rand(1500,2450);src.contents+=DAA
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Sky_Blue/AA=new()
								AA.Amount=rand(1500,2450);src.contents+=AA
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Ice_Blue/IAA=new()
								IAA.Amount=rand(1500,2450);src.contents+=IAA


								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Blue/B=new()
								B.Amount=rand(1500,2450);src.contents+=B
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Blue/BB=new()
								BB.Amount=rand(1500,2450);src.contents+=BB

								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Violet/V=new()
								V.Amount=rand(1500,2450);src.contents+=V
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Magenta/M=new()
								M.Amount=rand(1500,2450);src.contents+=M
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Magenta/MM=new()
								MM.Amount=rand(1500,2450);src.contents+=MM
								var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/W=new()
								W.Amount=rand(1500,2450);src.contents+=W

								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src

								src.Generate_Random_Body()
								..()
				Alchemists
					Poison_Sellers
						Tea_Village_Poison_Merchant
							name="Tea Village Poison Merchant(NPC)"
							New()
								var/obj/Inventory/Items/Poison/Basic_Vitality_Poison/R=new()
								R.Amount=rand(1500,2450);src.contents+=R
								var/obj/Inventory/Items/Poison/Basic_Stamina_Poison/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR
								var/obj/Inventory/Items/Poison/Basic_Stunning_Poison/RRR=new()
								RRR.Amount=rand(1500,2450);src.contents+=RRR
								var/obj/Inventory/Items/Poison/Basic_Vitality_Antidote/RRRR=new()
								RRRR.Amount=rand(1500,2450);src.contents+=RRRR
								var/obj/Inventory/Items/Poison/Basic_Stamina_Antidote/RRRRR=new()
								RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
								var/obj/Inventory/Items/Poison/Basic_Stunning_Antidote/RRRRRS=new()
								RRRRRS.Amount=rand(1500,2450);src.contents+=RRRRRS


								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src
								..()


				Library
					name="Books"
					Medical_Halls
						Medicals_Books
							New()
								var/obj/Inventory/Items/Educational_Books/Human_Biology/R=new()
								R.Amount=rand(1500,2450);src.contents+=R
								var/obj/Inventory/Items/Educational_Books/Human_Biology_Skeletal_System/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR
								var/obj/Inventory/Items/Educational_Books/Human_Biology_Respitory_System/RRR=new()
								RRR.Amount=rand(1500,2450);src.contents+=RRR
								var/obj/Inventory/Items/Educational_Books/Human_Biology_Nervous_System/RRRR=new()
								RRRR.Amount=rand(1500,2450);src.contents+=RRRR
								var/obj/Inventory/Items/Educational_Books/Human_Biology_Circulatory_System/RRRRR=new()
								RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
								var/obj/Inventory/Items/Educational_Books/Human_Biology_Digestive_System/RRRRRS=new()
								RRRRRS.Amount=rand(1500,2450);src.contents+=RRRRRS
								var/obj/Inventory/Items/Educational_Books/Human_Biology_Immune_System/RRRRRR=new()
								RRRRRR.Amount=rand(1500,2450);src.contents+=RRRRRR
								var/obj/Inventory/Items/Educational_Books/Clockworks/RRRRRRx=new()
								RRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRx
								var/obj/Inventory/Items/Educational_Books/Weight_Watcher/RRRRRRRx=new()
								RRRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRRx


								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src
								..()

					Jutsu_Scrolls
						Fire_Scrolls
							New()
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Will_O_Wisp/RRR=new()
								RRR.Amount=rand(1500,2450);src.contents+=RRR
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Flame_Avatar/RRRR=new()
								RRRR.Amount=rand(1500,2450);src.contents+=RRRR

								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src
								..()

				Food_Salesman
					Chilled_Fruit_Merchant
						name="Chilled Fruit Merchant(NPC)"
						New()
							var/obj/Inventory/Items/Food/Chilled_Red_Apple/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Items/Food/Chilled_Yellow_Apple/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Food/Chilled_Green_Apple/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR

							var/obj/Inventory/Items/Food/Chilled_Orange/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Items/Food/Chilled_Tangerine/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Items/Food/Chilled_Grapefruit/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Items/Food/Chilled_Watermelon/TT=new()
							TT.Amount=rand(1500,2450);src.contents+=TT
							var/obj/Inventory/Items/Food/Chilled_Pineapple/TTT=new()
							TTT.Amount=rand(1500,2450);src.contents+=TTT

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Ice_Cream_Merchant
						name="Ice Cream Merchant(NPC)"
						New()
							var/obj/Inventory/Items/Food/Vanilla_Ice_Cream_Cone/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Items/Food/Chilled_Hermies_Milk_Chocolate_Bar/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Food/Chilled_Hermies_Dark_Chocolate_Bar/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Fish_Merchant
						name="Tea Village Fish Merchant(NPC)"
						New()
							var/obj/Inventory/Materials/Cookables/Red_Cod/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Materials/Cookables/Blue_Cod/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Materials/Cookables/Sole/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Materials/Cookables/Monk_Fish/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR

							var/obj/Inventory/Materials/Cookables/Hoki/S=new()
							S.Amount=rand(1500,2450);src.contents+=S
							var/obj/Inventory/Materials/Cookables/Hakei/SS=new()
							SS.Amount=rand(1500,2450);src.contents+=SS
							var/obj/Inventory/Materials/Cookables/Salmon/SSS=new()
							SSS.Amount=rand(1500,2450);src.contents+=SSS
							var/obj/Inventory/Materials/Cookables/Flounder/SSSS=new()
							SSSS.Amount=rand(1500,2450);src.contents+=SSSS

							var/obj/Inventory/Materials/Cookables/Rig/T=new()
							T.Amount=rand(1500,2450);src.contents+=T
							var/obj/Inventory/Materials/Cookables/Crappie/TT=new()
							TT.Amount=rand(1500,2450);src.contents+=TT
							var/obj/Inventory/Materials/Cookables/Catfish/TTT=new()
							TTT.Amount=rand(1500,2450);src.contents+=TTT
							var/obj/Inventory/Materials/Cookables/Bluegill/TTTT=new()
							TTTT.Amount=rand(1500,2450);src.contents+=TTTT

							var/obj/Inventory/Materials/Cookables/Bream/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Materials/Cookables/Bass/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Materials/Cookables/Trout/MMM=new()
							MMM.Amount=rand(1500,2450);src.contents+=MMM
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Exotic_Fish_Merchant
						name="Tea Village Exotic Fish Merchant(NPC)"
						New()
							var/obj/Inventory/Materials/Cookables/Squid/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Materials/Cookables/Crab/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Materials/Cookables/Lobster/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Materials/Cookables/Shark/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()







			Passing_Village
				Food_Merchant
					name="Passing Village Food Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/White_Rice/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Brown_Rice/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Mixed_Grain_Bread/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Curry_Merchant
					name="Passing Village Curry Cooker(NPC)"
					New()
						var/obj/Inventory/Items/Food/Curry_And_Rice/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Curry_Of_Life/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
		Leaf_Merchants
			Village="Leaf"
			VillageBased=1
			Jutsu_Merchant
				Summoner_Merchant
					Leaf_Summoning_Middleman
						name="Leaf Summoning Middle-Man(NPC)"
						New()
							var/obj/Inventory/Items/Summoning_Contracts/Toad_Summoning/R=new()
							src.contents+=R
							var/obj/Inventory/Items/Summoning_Contracts/Slug_Summoning/RRR=new()
							src.contents+=RRR
							var/obj/Inventory/Items/Summoning_Scrolls/Slugs/Generic_Slug/RrRR=new()
							src.contents+=RrRR
							var/obj/Inventory/Items/Summoning_Contracts/Tortoise_Summoning/RRRR=new()
							src.contents+=RRRR
							var/obj/Inventory/Items/Summoning_Contracts/Crows_Summoning/RRRRR=new()
							src.contents+=RRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Murder_Of_Crows/xRrxRR=new()
							src.contents+=xRrxRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Crow_Clone/RrxRR=new()
							src.contents+=RrxRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Crow_Substitution/RsrxRR=new()
							src.contents+=RsrxRR
							var/obj/Inventory/Items/Summoning_Contracts/Fairy_Summoning/RrRRRR=new()
							src.contents+=RrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Joy/sRrRRRR=new()
							src.contents+=sRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Ene/ssRrRRRR=new()
							src.contents+=ssRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Nega/sssRrRRRR=new()
							src.contents+=sssRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Inf/ssssRrRRRR=new()
							src.contents+=ssssRrRRRR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
			Clothing
				Generic
					Leaf_Clothing_Merchant
						name="Leaf Clothing Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Body/Shirt/Build_Your_Own_Shirt/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Legs/Pants/Build_Your_Own_Pants/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
				Eyewear
					Leaf_Glasses_Shop
						name="Leaf Village Glasses Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Eyewear/Square_Glasses/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Eyewear/Round_Glasses/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Gear/Eyewear/Sunglasses/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()

				Cloak
					Leaf_Fullbody_Cloak_Merchant
						name="Leaf Village Fullbody Cloak Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY


							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
				Armor
					Leaf_Headband_Merchant
						name="Leaf Village Headband Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Forehead/Headband/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
					Leaf_Leg_Armor_Merchant
						name="Leaf Village Leg Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Leaf_Body_Armor_Merchant
						name="Leaf Village Body Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Leaf_Shoulder_Armor_Merchant
						name="Leaf Village Shoulder Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()


			Library
				name="Books"
				Clan_Books
					Uzumaki_Books
						New()
							var/obj/Inventory/Items/Educational_Books/Human_Biology/R=new()
							R.Amount=rand(1500,2450);src.contents+=R


							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()

				Medical_Halls
					Medicals_Books
						New()
							var/obj/Inventory/Items/Educational_Books/Human_Biology/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Skeletal_System/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Respitory_System/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Nervous_System/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Circulatory_System/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Digestive_System/RRRRRS=new()
							RRRRRS.Amount=rand(1500,2450);src.contents+=RRRRRS
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Immune_System/RRRRRR=new()
							RRRRRR.Amount=rand(1500,2450);src.contents+=RRRRRR
							var/obj/Inventory/Items/Educational_Books/Clockworks/RRRRRRx=new()
							RRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRx
							var/obj/Inventory/Items/Educational_Books/Weight_Watcher/RRRRRRRx=new()
							RRRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRRx


							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()

				Jutsu_Scrolls
					Clan_Scrolls
						Uzumaki_Scrolls
							New()
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Shadow_Clone_Jutsu/R=new()
								R.Amount=rand(1500,2450);src.contents+=R
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Multi_Shadow_Clone_Jutsu/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR

								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Hand_Of_Nature_Jutsu/RRR=new()
								RRR.Amount=rand(1500,2450);src.contents+=RRR


								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src
								..()
						Sarutobi_Scrolls
							New()
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Shadow_Clone_Jutsu/R=new()
								R.Amount=rand(1500,2450);src.contents+=R
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Multi_Shadow_Clone_Jutsu/RR=new()
								RR.Amount=rand(1500,2450);src.contents+=RR
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Shadow_Shuriken_Jutsu/RRv=new()
								RRv.Amount=rand(1500,2450);src.contents+=RRv
								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Shadow_Clone_Explosion/xRRv=new()
								xRRv.Amount=rand(1500,2450);src.contents+=xRRv

								var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Burning_Ash_Jutsu/RRR=new()
								RRR.Amount=rand(1500,2450);src.contents+=RRR

								for(var/obj/Inventory/D in src.contents)
									D.MerchantHasIt=1
									D.MerchantOwner=src
								..()
					Fire_Scrolls
						New()
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Will_O_Wisp/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Flame_Avatar/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()
			Generic_Salesman
				Leaf_Art_Merchant
					name="Leaf Art Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Ninja_Items/Clay/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Ninja_Items/Paper/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Ninja_Items/Ink/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR
						var/obj/Inventory/Items/Art_Books/How_To_Birds/RRRR=new()
						RRRR.Amount=rand(1500,2450);src.contents+=RRRR
						var/obj/Inventory/Items/Art_Books/How_To_Spiders/RRRRR=new()
						RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR


						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
			Weapon_Salesman
				WK_Leaf_Merchant
					name="Leaf Kunai Merchant(NPC)"
					New()
						var/obj/Inventory/Throwable_Weapons/Kunai/Standard_Ninja_Knife/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Throwable_Weapons/Kunai/Jagger_Ninja_Knife/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Throwable_Weapons/Kunai/Swift_Ninja_Knife/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WS_Leaf_Merchant
					name="Leaf Shuriken Merchant(NPC)"
					New()
						var/obj/Inventory/Throwable_Weapons/Shuriken/Standard_Shuriken/LR=new()
						LR.Amount=rand(1500,2450);src.contents+=LR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Eight_Edged_Shuriken/LRR=new()
						LRR.Amount=rand(1500,2450);src.contents+=LRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Bo_Shuriken/LRRR=new()
						LRRR.Amount=rand(1500,2450);src.contents+=LRRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Windmill_Shuriken/TRRR=new()
						TRRR.Amount=rand(1500,2450);src.contents+=TRRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Large_Shuriken/DRRR=new()
						DRRR.Amount=rand(1500,2450);src.contents+=DRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WSw_Leaf_Merchant
					name="Leaf Sword Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Tanto/RRRR=new()
						src.contents+=RRRR
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Ninjato/RR=new()
						src.contents+=RR
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/R=new()
						src.contents+=R
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Chokuto/Rv=new()
						src.contents+=Rv
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Tachi/RRR=new()
						src.contents+=RRR
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Kodachi/RRRv=new()
						src.contents+=RRRv
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Yoroi_Toshi/RRRrv=new()
						src.contents+=RRRrv
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Wakizashi/RRRrsv=new()
						src.contents+=RRRrsv


						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WSt_Leaf_Merchant
					name="Leaf Staff Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Staff/Tier_Two/Standard_Bo_Staff/R=new()
						src.contents+=R

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Archery_Leaf_Merchant
					name="Leaf Archery Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Bows/Tier_One/Standard_Short_Bow/R=new()
						src.contents+=R
						var/obj/Inventory/Weapons/Bows/Tier_Two/Standard_Long_Bow/Rr=new()
						src.contents+=Rr

						var/obj/Inventory/Throwable_Weapons/Arrow/Standard_Arrow/DRRR=new()
						DRRR.Amount=rand(1500,2450);src.contents+=DRRR
						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()

			Food_Salesman
				FF_Leaf_Merchant
					name="Leaf Fruit Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Red_Apple/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Yellow_Apple/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Green_Apple/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						var/obj/Inventory/Items/Food/Orange/G=new()
						G.Amount=rand(1500,2450);src.contents+=G
						var/obj/Inventory/Items/Food/Tangerine/GG=new()
						GG.Amount=rand(1500,2450);src.contents+=GG
						var/obj/Inventory/Items/Food/Grapefruit/GGG=new()
						GGG.Amount=rand(1500,2450);src.contents+=GGG

						var/obj/Inventory/Items/Food/Purple_Grapes/V=new()
						V.Amount=rand(1500,2450);src.contents+=V
						var/obj/Inventory/Items/Food/Red_Grapes/VV=new()
						VV.Amount=rand(1500,2450);src.contents+=VV
						var/obj/Inventory/Items/Food/Green_Grapes/VVV=new()
						VVV.Amount=rand(1500,2450);src.contents+=VVV

						var/obj/Inventory/Items/Food/Banana/T=new()
						T.Amount=rand(1500,2450);src.contents+=T
						var/obj/Inventory/Items/Food/Watermelon/TT=new()
						TT.Amount=rand(1500,2450);src.contents+=TT
						var/obj/Inventory/Items/Food/Pineapple/TTT=new()
						TTT.Amount=rand(1500,2450);src.contents+=TTT

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				FV_Leaf_Merchant
					name="Leaf Vegetable Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Carrot/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Onion/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Potato/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						var/obj/Inventory/Items/Food/Sweet_Potato/G=new()
						G.Amount=rand(1500,2450);src.contents+=G
						var/obj/Inventory/Items/Food/Brocolli/GG=new()
						GG.Amount=rand(1500,2450);src.contents+=GG
						var/obj/Inventory/Items/Food/Cauliflower/GGG=new()
						GGG.Amount=rand(1500,2450);src.contents+=GGG

						var/obj/Inventory/Items/Food/Celery/V=new()
						V.Amount=rand(1500,2450);src.contents+=V
						var/obj/Inventory/Items/Food/Mushroom/VV=new()
						VV.Amount=rand(1500,2450);src.contents+=VV
						var/obj/Inventory/Items/Food/Pumpkin/VVV=new()
						VVV.Amount=rand(1500,2450);src.contents+=VVV

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()


		Rain_Merchants
			Village="Rain"
			VillageBased=1
			Clan
				ClanBased=1
				Ketsueki
					Clan="Ketsueki"
					Blood_Manipulation_Scrolls
						name="Blood Manipulation Scrolls(NPC)"
						New()
							var/obj/Inventory/Items/Learning_Scrolls/Clan/Ketsueki/Blood_Manipulation/Blood_Siphon/R=new()
							src.contents+=R
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()
			Jutsu_Merchant
				Summoner_Merchant
					Rain_Summoning_Middleman
						name="Rain Summoning Middle-Man(NPC)"
						New()
							var/obj/Inventory/Items/Summoning_Contracts/Crustacean_Summoning/R=new()
							src.contents+=R
							var/obj/Inventory/Items/Summoning_Contracts/Salamander_Summoning/RRR=new()
							src.contents+=RRR
							var/obj/Inventory/Items/Summoning_Contracts/Tortoise_Summoning/RRRR=new()
							src.contents+=RRRR
							var/obj/Inventory/Items/Summoning_Contracts/Crows_Summoning/RRRRR=new()
							src.contents+=RRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Murder_Of_Crows/xRrxRR=new()
							src.contents+=xRrxRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Crow_Clone/RrxRR=new()
							src.contents+=RrxRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Crow_Substitution/RsrxRR=new()
							src.contents+=RsrxRR
							var/obj/Inventory/Items/Summoning_Contracts/Fairy_Summoning/RrRRRR=new()
							src.contents+=RrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Joy/sRrRRRR=new()
							src.contents+=sRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Ene/ssRrRRRR=new()
							src.contents+=ssRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Nega/sssRrRRRR=new()
							src.contents+=sssRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Inf/ssssRrRRRR=new()
							src.contents+=ssssRrRRRR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
			Ect
				Bubble_Blowers
					Rain_Bubble_Merchant
						rank="Jounin"
						name="Rain Bubble Merchant(NPC)"
						New()
							var/obj/Inventory/Weapons/Ect/Bubble_Blower/Bubble_Blower/RR=new()
							src.contents+=RR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Water_Techniques/Soap_Bubble_Jutsu/R=new()
							src.contents+=R

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
			Clothing
				Generic
					Rain_Clothing_Merchant
						name="Rain Clothing Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Body/Shirt/Build_Your_Own_Shirt/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Legs/Pants/Build_Your_Own_Pants/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
				Cloak
					Rain_Fullbody_Cloak_Merchant
						name="Rain Village Fullbody Cloak Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY


							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
				Eyewear
					Rain_Glasses_Shop
						name="Rain Village Glasses Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Eyewear/Square_Glasses/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Eyewear/Round_Glasses/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Gear/Eyewear/Sunglasses/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
				Armor
					Rain_Headband_Merchant
						name="Rain Village Headband Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Forehead/Headband/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
					Rain_Leg_Armor_Merchant
						name="Rain Village Leg Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Rain_Body_Armor_Merchant
						name="Rain Village Body Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Rain_Shoulder_Armor_Merchant
						name="Rain Village Shoulder Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
			Library
				name="Books"
				Medical_Halls
					Medicals_Books
						New()
							var/obj/Inventory/Items/Educational_Books/Human_Biology/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Skeletal_System/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Respitory_System/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Nervous_System/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Circulatory_System/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Digestive_System/RRRRRS=new()
							RRRRRS.Amount=rand(1500,2450);src.contents+=RRRRRS
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Immune_System/RRRRRR=new()
							RRRRRR.Amount=rand(1500,2450);src.contents+=RRRRRR
							var/obj/Inventory/Items/Educational_Books/Clockworks/RRRRRRx=new()
							RRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRx
							var/obj/Inventory/Items/Educational_Books/Weight_Watcher/RRRRRRRx=new()
							RRRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRRx


							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()

				Jutsu_Scrolls
					Silent_Assassination
						New()
							var/obj/Inventory/Items/Educational_Books/Silent_Killing/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()

					Fire_Scrolls
						New()
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Will_O_Wisp/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Flame_Avatar/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()
			Generic_Salesman
				Rain_Art_Merchant
					name="Rain Art Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Ninja_Items/Clay/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Ninja_Items/Paper/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Ninja_Items/Ink/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR
						var/obj/Inventory/Items/Art_Books/How_To_Birds/RRRR=new()
						RRRR.Amount=rand(1500,2450);src.contents+=RRRR
						var/obj/Inventory/Items/Art_Books/How_To_Spiders/RRRRR=new()
						RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
			Weapon_Salesman
				WK_Rain_Merchant
					name="Rain Kunai Merchant(NPC)"
					New()
						var/obj/Inventory/Throwable_Weapons/Kunai/Standard_Ninja_Knife/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Throwable_Weapons/Kunai/Jagger_Ninja_Knife/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Throwable_Weapons/Kunai/Swift_Ninja_Knife/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WS_Rain_Merchant
					name="Rain Shuriken Merchant(NPC)"
					New()
						var/obj/Inventory/Throwable_Weapons/Shuriken/Standard_Shuriken/LR=new()
						LR.Amount=rand(1500,2450);src.contents+=LR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Eight_Edged_Shuriken/LRR=new()
						LRR.Amount=rand(1500,2450);src.contents+=LRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Bo_Shuriken/LRRR=new()
						LRRR.Amount=rand(1500,2450);src.contents+=LRRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Windmill_Shuriken/TRRR=new()
						TRRR.Amount=rand(1500,2450);src.contents+=TRRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Large_Shuriken/DRRR=new()
						DRRR.Amount=rand(1500,2450);src.contents+=DRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WSw_Rain_Merchant
					name="Rain Sword Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Tanto/RRRR=new()
						src.contents+=RRRR
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Ninjato/RR=new()
						src.contents+=RR
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/R=new()
						src.contents+=R
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Chokuto/Rv=new()
						src.contents+=Rv
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Tachi/RRR=new()
						src.contents+=RRR
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Kodachi/RRRv=new()
						src.contents+=RRRv
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Yoroi_Toshi/RRRrv=new()
						src.contents+=RRRrv
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Wakizashi/RRRrsv=new()
						src.contents+=RRRrsv

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WSt_Rain_Merchant
					name="Rain Staff Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Staff/Tier_Two/Standard_Bo_Staff/R=new()
						src.contents+=R

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Archery_Rain_Merchant
					name="Rain Archery Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Bows/Tier_One/Standard_Short_Bow/R=new()
						src.contents+=R
						var/obj/Inventory/Weapons/Bows/Tier_Two/Standard_Long_Bow/Rr=new()
						src.contents+=Rr

						var/obj/Inventory/Throwable_Weapons/Arrow/Standard_Arrow/DRRR=new()
						DRRR.Amount=rand(1500,2450);src.contents+=DRRR
						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()

			Food_Salesman
				BakBre_Rain_Merchant
					name="Rain Bakery Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Whole_Wheat_Bread/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Rye_Bread/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Mixed_Grain_Bread/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR
						var/obj/Inventory/Items/Food/French_Bread/RRRR=new()
						RRRR.Amount=rand(1500,2450);src.contents+=RRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				BakPastry_Rain_Merchant
					name="Rain Pastry Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Vanilla_Cake/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Vanilla_Cake_Frosting/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Chocolate_Cake/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR
						var/obj/Inventory/Items/Food/Chocolate_Cake_Frosting/RRRR=new()
						RRRR.Amount=rand(1500,2450);src.contents+=RRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				FF_Rain_Merchant
					name="Rain Fruit Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Red_Apple/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Yellow_Apple/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Green_Apple/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						var/obj/Inventory/Items/Food/Orange/G=new()
						G.Amount=rand(1500,2450);src.contents+=G
						var/obj/Inventory/Items/Food/Tangerine/GG=new()
						GG.Amount=rand(1500,2450);src.contents+=GG
						var/obj/Inventory/Items/Food/Grapefruit/GGG=new()
						GGG.Amount=rand(1500,2450);src.contents+=GGG

						var/obj/Inventory/Items/Food/Purple_Grapes/V=new()
						V.Amount=rand(1500,2450);src.contents+=V
						var/obj/Inventory/Items/Food/Red_Grapes/VV=new()
						VV.Amount=rand(1500,2450);src.contents+=VV
						var/obj/Inventory/Items/Food/Green_Grapes/VVV=new()
						VVV.Amount=rand(1500,2450);src.contents+=VVV

						var/obj/Inventory/Items/Food/Banana/T=new()
						T.Amount=rand(1500,2450);src.contents+=T
						var/obj/Inventory/Items/Food/Watermelon/TT=new()
						TT.Amount=rand(1500,2450);src.contents+=TT
						var/obj/Inventory/Items/Food/Pineapple/TTT=new()
						TTT.Amount=rand(1500,2450);src.contents+=TTT

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				FV_Rain_Merchant
					name="Rain Vegetable Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Carrot/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Onion/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Potato/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						var/obj/Inventory/Items/Food/Sweet_Potato/G=new()
						G.Amount=rand(1500,2450);src.contents+=G
						var/obj/Inventory/Items/Food/Brocolli/GG=new()
						GG.Amount=rand(1500,2450);src.contents+=GG
						var/obj/Inventory/Items/Food/Cauliflower/GGG=new()
						GGG.Amount=rand(1500,2450);src.contents+=GGG

						var/obj/Inventory/Items/Food/Celery/V=new()
						V.Amount=rand(1500,2450);src.contents+=V
						var/obj/Inventory/Items/Food/Mushroom/VV=new()
						VV.Amount=rand(1500,2450);src.contents+=VV
						var/obj/Inventory/Items/Food/Pumpkin/VVV=new()
						VVV.Amount=rand(1500,2450);src.contents+=VVV

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
					Fish_Merchant
						name="Rain Village Fish Merchant(NPC)"
						New()
							var/obj/Inventory/Materials/Cookables/Red_Cod/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Materials/Cookables/Blue_Cod/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Materials/Cookables/Sole/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Materials/Cookables/Monk_Fish/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR

							var/obj/Inventory/Materials/Cookables/Hoki/S=new()
							S.Amount=rand(1500,2450);src.contents+=S
							var/obj/Inventory/Materials/Cookables/Hakei/SS=new()
							SS.Amount=rand(1500,2450);src.contents+=SS
							var/obj/Inventory/Materials/Cookables/Salmon/SSS=new()
							SSS.Amount=rand(1500,2450);src.contents+=SSS
							var/obj/Inventory/Materials/Cookables/Flounder/SSSS=new()
							SSSS.Amount=rand(1500,2450);src.contents+=SSSS

							var/obj/Inventory/Materials/Cookables/Rig/T=new()
							T.Amount=rand(1500,2450);src.contents+=T
							var/obj/Inventory/Materials/Cookables/Crappie/TT=new()
							TT.Amount=rand(1500,2450);src.contents+=TT
							var/obj/Inventory/Materials/Cookables/Catfish/TTT=new()
							TTT.Amount=rand(1500,2450);src.contents+=TTT
							var/obj/Inventory/Materials/Cookables/Bluegill/TTTT=new()
							TTTT.Amount=rand(1500,2450);src.contents+=TTTT

							var/obj/Inventory/Materials/Cookables/Bream/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Materials/Cookables/Bass/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Materials/Cookables/Trout/MMM=new()
							MMM.Amount=rand(1500,2450);src.contents+=MMM
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Exotic_Fish_Merchant
						name="Rain Village Exotic Fish Merchant(NPC)"
						New()
							var/obj/Inventory/Materials/Cookables/Squid/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Materials/Cookables/Crab/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Materials/Cookables/Lobster/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Materials/Cookables/Shark/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
		Sound_Merchants
			Village="Sound"
			VillageBased=1
			Clan
				ClanBased=1
				Yotsuki
					Clan="Yotsuki"
					Yotsuki_Weapon_Merchant
						name="Yotsuki Weapon Merchant(NPC)"
						New()
							var/obj/Inventory/Weapons/Swords/Tier_Three/Yotsuki_Buster_Blade/R=new()
							src.contents+=R
							var/obj/Inventory/Weapons/Swords/Tier_One/Yotsuki_Vibrato_Tanto/RR=new()
							src.contents+=RR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()

			Jutsu_Merchant
				Summoner_Merchant
					Sound_Summoning_Middleman
						name="Sound Summoning Middle-Man(NPC)"
						New()
							var/obj/Inventory/Items/Summoning_Contracts/Snake_Summoning/R=new()
							src.contents+=R
							var/obj/Inventory/Items/Summoning_Contracts/Tortoise_Summoning/RRRR=new()
							src.contents+=RRRR
							var/obj/Inventory/Items/Summoning_Contracts/Crows_Summoning/RRRRR=new()
							src.contents+=RRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Murder_Of_Crows/xRrxRR=new()
							src.contents+=xRrxRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Crow_Clone/RrxRR=new()
							src.contents+=RrxRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Crow_Substitution/RsrxRR=new()
							src.contents+=RsrxRR
							var/obj/Inventory/Items/Summoning_Contracts/Fairy_Summoning/RrRRRR=new()
							src.contents+=RrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Joy/sRrRRRR=new()
							src.contents+=sRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Ene/ssRrRRRR=new()
							src.contents+=ssRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Nega/sssRrRRRR=new()
							src.contents+=sssRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Inf/ssssRrRRRR=new()
							src.contents+=ssssRrRRRR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
			Clothing
				Generic
					Sound_Clothing_Merchant
						name="Sound Clothing Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Body/Shirt/Build_Your_Own_Shirt/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Legs/Pants/Build_Your_Own_Pants/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
				Cloak
					Sound_Fullbody_Cloak_Merchant
						name="Sound Village Fullbody Cloak Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY


							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
				Eyewear
					Sound_Glasses_Shop
						name="Sound Village Glasses Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Eyewear/Square_Glasses/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Eyewear/Round_Glasses/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Gear/Eyewear/Sunglasses/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
				Armor
					Sound_Headband_Merchant
						name="Sound Village Headband Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Forehead/Headband/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
					Sound_Leg_Armor_Merchant
						name="Sound Village Leg Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Sound_Body_Armor_Merchant
						name="Sound Village Body Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Sound_Shoulder_Armor_Merchant
						name="Sound Village Shoulder Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
			Library
				name="Books"
				Medical_Halls
					Medicals_Books
						New()
							var/obj/Inventory/Items/Educational_Books/Human_Biology/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Skeletal_System/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Respitory_System/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Nervous_System/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Circulatory_System/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Digestive_System/RRRRRS=new()
							RRRRRS.Amount=rand(1500,2450);src.contents+=RRRRRS
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Immune_System/RRRRRR=new()
							RRRRRR.Amount=rand(1500,2450);src.contents+=RRRRRR
							var/obj/Inventory/Items/Educational_Books/Clockworks/RRRRRRx=new()
							RRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRx
							var/obj/Inventory/Items/Educational_Books/Weight_Watcher/RRRRRRRx=new()
							RRRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRRx


							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()

				Jutsu_Scrolls
					Fire_Scrolls
						New()
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Will_O_Wisp/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Flame_Avatar/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()
					Uchiha_Fire_Scrolls
						Clan="Uchiha"
						ClanBased=1
						New()
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Magatama_Jutsu/RRI=new()
							RRI.Amount=rand(1500,2450);src.contents+=RRI
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Great_Blazeball_Jutsu/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Great_Fire_Majestic_Annihilation_Jutsu/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()

			Generic_Salesman
				Sound_Art_Merchant
					name="Sound Art Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Ninja_Items/Clay/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Ninja_Items/Paper/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Ninja_Items/Ink/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR
						var/obj/Inventory/Items/Art_Books/How_To_Birds/RRRR=new()
						RRRR.Amount=rand(1500,2450);src.contents+=RRRR
						var/obj/Inventory/Items/Art_Books/How_To_Spiders/RRRRR=new()
						RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Sound_Instrument_Merchant
					name="Sound Instrument Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Instruments/Acoustic_Guitar/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Instruments/Harp/Rs=new()
						Rs.Amount=rand(1500,2450);src.contents+=Rs
						var/obj/Inventory/Items/Instruments/Ocarina/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Instruments/Flute/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR
					//	var/obj/Inventory/Items/Ninja_Items/Paper/RR=new()
					//	RR.Amount=rand(1500,2450);src.contents+=RR
					//	var/obj/Inventory/Items/Ninja_Items/Ink/RRR=new()
					//	RRR.Amount=rand(1500,2450);src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
			Weapon_Salesman
				WK_Sound_Merchant
					name="Sound Kunai Merchant(NPC)"
					New()
						var/obj/Inventory/Throwable_Weapons/Kunai/Standard_Ninja_Knife/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Throwable_Weapons/Kunai/Jagger_Ninja_Knife/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Throwable_Weapons/Kunai/Swift_Ninja_Knife/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WS_Sound_Merchant
					name="Sound Shuriken Merchant(NPC)"
					New()
						var/obj/Inventory/Throwable_Weapons/Shuriken/Standard_Shuriken/LR=new()
						LR.Amount=rand(1500,2450);src.contents+=LR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Eight_Edged_Shuriken/LRR=new()
						LRR.Amount=rand(1500,2450);src.contents+=LRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Bo_Shuriken/LRRR=new()
						LRRR.Amount=rand(1500,2450);src.contents+=LRRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Windmill_Shuriken/TRRR=new()
						TRRR.Amount=rand(1500,2450);src.contents+=TRRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Large_Shuriken/DRRR=new()
						DRRR.Amount=rand(1500,2450);src.contents+=DRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WSw_Sound_Merchant
					name="Sound Sword Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Tanto/RRRR=new()
						src.contents+=RRRR
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Ninjato/RR=new()
						src.contents+=RR
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/R=new()
						src.contents+=R
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Chokuto/Rv=new()
						src.contents+=Rv
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Tachi/RRR=new()
						src.contents+=RRR
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Kodachi/RRRv=new()
						src.contents+=RRRv
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Yoroi_Toshi/RRRrv=new()
						src.contents+=RRRrv
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Wakizashi/RRRrsv=new()
						src.contents+=RRRrsv

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WSt_Sound_Merchant
					name="Sound Staff Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Staff/Tier_Two/Standard_Bo_Staff/R=new()
						src.contents+=R

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Archery_Sound_Merchant
					name="Sound Archery Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Bows/Tier_One/Standard_Short_Bow/R=new()
						src.contents+=R
						var/obj/Inventory/Weapons/Bows/Tier_Two/Standard_Long_Bow/Rr=new()
						src.contents+=Rr

						var/obj/Inventory/Throwable_Weapons/Arrow/Standard_Arrow/DRRR=new()
						DRRR.Amount=rand(1500,2450);src.contents+=DRRR
						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()

			Food_Salesman
				FF_Sound_Merchant
					name="Sound Fruit Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Red_Apple/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Yellow_Apple/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Green_Apple/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						var/obj/Inventory/Items/Food/Orange/G=new()
						G.Amount=rand(1500,2450);src.contents+=G
						var/obj/Inventory/Items/Food/Tangerine/GG=new()
						GG.Amount=rand(1500,2450);src.contents+=GG
						var/obj/Inventory/Items/Food/Grapefruit/GGG=new()
						GGG.Amount=rand(1500,2450);src.contents+=GGG

						var/obj/Inventory/Items/Food/Purple_Grapes/V=new()
						V.Amount=rand(1500,2450);src.contents+=V
						var/obj/Inventory/Items/Food/Red_Grapes/VV=new()
						VV.Amount=rand(1500,2450);src.contents+=VV
						var/obj/Inventory/Items/Food/Green_Grapes/VVV=new()
						VVV.Amount=rand(1500,2450);src.contents+=VVV

						var/obj/Inventory/Items/Food/Banana/T=new()
						T.Amount=rand(1500,2450);src.contents+=T
						var/obj/Inventory/Items/Food/Watermelon/TT=new()
						TT.Amount=rand(1500,2450);src.contents+=TT
						var/obj/Inventory/Items/Food/Pineapple/TTT=new()
						TTT.Amount=rand(1500,2450);src.contents+=TTT

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				FV_Sound_Merchant
					name="Sound Vegetable Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Carrot/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Onion/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Potato/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						var/obj/Inventory/Items/Food/Sweet_Potato/G=new()
						G.Amount=rand(1500,2450);src.contents+=G
						var/obj/Inventory/Items/Food/Brocolli/GG=new()
						GG.Amount=rand(1500,2450);src.contents+=GG
						var/obj/Inventory/Items/Food/Cauliflower/GGG=new()
						GGG.Amount=rand(1500,2450);src.contents+=GGG

						var/obj/Inventory/Items/Food/Celery/V=new()
						V.Amount=rand(1500,2450);src.contents+=V
						var/obj/Inventory/Items/Food/Mushroom/VV=new()
						VV.Amount=rand(1500,2450);src.contents+=VV
						var/obj/Inventory/Items/Food/Pumpkin/VVV=new()
						VVV.Amount=rand(1500,2450);src.contents+=VVV

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
		Rock_Merchants
			Village="Rock"
			VillageBased=1
			Jutsu_Merchant
				Summoner_Merchant
					Rock_Summoning_Middleman
						name="Rock Summoning Middle-Man(NPC)"
						New()
							var/obj/Inventory/Items/Summoning_Contracts/Lizard_Summoning/R=new()
							src.contents+=R
							var/obj/Inventory/Items/Summoning_Contracts/Monkey_Summoning/RR=new()
							src.contents+=RR
							var/obj/Inventory/Items/Summoning_Contracts/Tortoise_Summoning/RRRR=new()
							src.contents+=RRRR
							var/obj/Inventory/Items/Summoning_Contracts/Crows_Summoning/RRRRR=new()
							src.contents+=RRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Murder_Of_Crows/xRrxRR=new()
							src.contents+=xRrxRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Crow_Clone/RrxRR=new()
							src.contents+=RrxRR
							var/obj/Inventory/Items/Summoning_Scrolls/Crows/Crow_Substitution/RsrxRR=new()
							src.contents+=RsrxRR
							var/obj/Inventory/Items/Summoning_Contracts/Fairy_Summoning/RrRRRR=new()
							src.contents+=RrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Joy/sRrRRRR=new()
							src.contents+=sRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Ene/ssRrRRRR=new()
							src.contents+=ssRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Nega/sssRrRRRR=new()
							src.contents+=sssRrRRRR
							var/obj/Inventory/Items/Summoning_Scrolls/Fairies/Inf/ssssRrRRRR=new()
							src.contents+=ssssRrRRRR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
			Clothing
				Generic
					Rock_Clothing_Merchant
						name="Rock Clothing Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Body/Shirt/Build_Your_Own_Shirt/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Legs/Pants/Build_Your_Own_Pants/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
				Cloak
					Rock_Fullbody_Cloak_Merchant
						name="Rock Village Fullbody Cloak Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY


							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/Cloak/Fullbody_Cloak/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
				Eyewear
					Rock_Glasses_Shop
						name="Rock Village Glasses Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Eyewear/Square_Glasses/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Eyewear/Round_Glasses/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Gear/Eyewear/Sunglasses/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
				Armor
					Rock_Headband_Merchant
						name="Rock Village Headband Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Forehead/Headband/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							src.Generate_Random_Body()
							..()
					Rock_Leg_Armor_Merchant
						name="Rock Village Leg Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/LegTopTwo/Leg_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Rock_Body_Armor_Merchant
						name="Rock Village Body Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/BodyTopTwo/Body_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
					Rock_Shoulder_Armor_Merchant
						name="Rock Shoulder Armor Merchant(NPC)"
						New()
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Black/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Gray/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Red/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Red/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Dark_Pink/PP=new()
							PP.Amount=rand(1500,2450);src.contents+=PP
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pink/P=new()
							P.Amount=rand(1500,2450);src.contents+=P

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Orange/O=new()
							O.Amount=rand(1500,2450);src.contents+=O
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Orange/OO=new()
							OO.Amount=rand(1500,2450);src.contents+=OO

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Yellow/YYY=new()
							YYY.Amount=rand(1500,2450);src.contents+=YYY
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Yellow/Y=new()
							Y.Amount=rand(1500,2450);src.contents+=Y
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Yellow/YY=new()
							YY.Amount=rand(1500,2450);src.contents+=YY
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/RRR=new()
							RR.Amount=rand(1500,2450);src.contents+=RRR


							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Green/G=new()
							G.Amount=rand(1500,2450);src.contents+=G
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Grass_Green/GGG=new()
							GGG.Amount=rand(1500,2450);src.contents+=GGG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Green/GG=new()
							GG.Amount=rand(1500,2450);src.contents+=GG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Army_Green/AGG=new()
							AGG.Amount=rand(1500,2450);src.contents+=AGG
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Green/GGGG=new()
							GGGG.Amount=rand(1500,2450);src.contents+=GGGG

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Aqua/A=new()
							A.Amount=rand(1500,2450);src.contents+=A
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Pale_Sky_Blue/DAA=new()
							DAA.Amount=rand(1500,2450);src.contents+=DAA
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Sky_Blue/AA=new()
							AA.Amount=rand(1500,2450);src.contents+=AA
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Ice_Blue/IAA=new()
							IAA.Amount=rand(1500,2450);src.contents+=IAA


							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Blue/B=new()
							B.Amount=rand(1500,2450);src.contents+=B
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Rich_Blue/BB=new()
							BB.Amount=rand(1500,2450);src.contents+=BB

							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Violet/V=new()
							V.Amount=rand(1500,2450);src.contents+=V
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Magenta/M=new()
							M.Amount=rand(1500,2450);src.contents+=M
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/Bright_Magenta/MM=new()
							MM.Amount=rand(1500,2450);src.contents+=MM
							var/obj/Inventory/Gear/Shoulder/Shoulder_Armor/White/W=new()
							W.Amount=rand(1500,2450);src.contents+=W

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src

							src.Generate_Random_Body()
							..()
			Library
				name="Books"
				Medical_Halls
					Medicals_Books
						New()
							var/obj/Inventory/Items/Educational_Books/Human_Biology/R=new()
							R.Amount=rand(1500,2450);src.contents+=R
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Skeletal_System/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Respitory_System/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Nervous_System/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Circulatory_System/RRRRR=new()
							RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Digestive_System/RRRRRS=new()
							RRRRRS.Amount=rand(1500,2450);src.contents+=RRRRRS
							var/obj/Inventory/Items/Educational_Books/Human_Biology_Immune_System/RRRRRR=new()
							RRRRRR.Amount=rand(1500,2450);src.contents+=RRRRRR
							var/obj/Inventory/Items/Educational_Books/Clockworks/RRRRRRx=new()
							RRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRx
							var/obj/Inventory/Items/Educational_Books/Weight_Watcher/RRRRRRRx=new()
							RRRRRRRx.Amount=rand(1500,2450);src.contents+=RRRRRRRx


							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()

				Jutsu_Scrolls
					Fire_Scrolls
						New()
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Phoenix_Fire_Jutsu/RR=new()
							RR.Amount=rand(1500,2450);src.contents+=RR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Will_O_Wisp/RRR=new()
							RRR.Amount=rand(1500,2450);src.contents+=RRR
							var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Elemental_Scrolls/Fire_Techniques/Flame_Avatar/RRRR=new()
							RRRR.Amount=rand(1500,2450);src.contents+=RRRR

							for(var/obj/Inventory/D in src.contents)
								D.MerchantHasIt=1
								D.MerchantOwner=src
							..()
			Generic_Salesman
				Rock_Art_Merchant
					name="Rock Art Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Ninja_Items/Clay/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Ninja_Items/Paper/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Ninja_Items/Ink/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR
						var/obj/Inventory/Items/Art_Books/How_To_Birds/RRRR=new()
						RRRR.Amount=rand(1500,2450);src.contents+=RRRR
						var/obj/Inventory/Items/Art_Books/How_To_Spiders/RRRRR=new()
						RRRRR.Amount=rand(1500,2450);src.contents+=RRRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
			Puppet_Salesman
				Puppet_Rock_Merchant
					name="Rock Puppet Merchant(NPC)"
					PuppetSalesman=1
					New()
						var/obj/Inventory/Items/Puppets/Hawk/R=new();src.contents+=R
						var/obj/Inventory/Items/Puppets/Talon/RR=new();src.contents+=RR
						var/obj/Inventory/Items/Puppets/Dragon/RRR=new();src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Puppet_Parts_AStructure_Rock_Merchant
					name="Rock Puppet Parts Merchant(NPC)"
					PuppetSalesman=1
					New()
						var/obj/Inventory/Items/Puppet_Parts/Structure_Enhancer/R=new();src.contents+=R
						var/obj/Inventory/Items/Puppet_Parts/Structure_Enhancer_Lite/RR=new();src.contents+=RR
						var/obj/Inventory/Items/Puppet_Parts/Structure_Enhancer_Gold/RRR=new();src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Puppet_Parts_BArmor_Rock_Merchant
					name="Rock Puppet Parts Merchant(NPC)"
					PuppetSalesman=1
					New()
						var/obj/Inventory/Items/Puppet_Parts/Armor_Enhancer/R=new();src.contents+=R
						var/obj/Inventory/Items/Puppet_Parts/Armor_Enhancer_Lite/RR=new();src.contents+=RR
						var/obj/Inventory/Items/Puppet_Parts/Armor_Enhancer_Gold/RRR=new();src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Puppet_Parts_CPower_Rock_Merchant
					name="Rock Puppet Parts Merchant(NPC)"
					PuppetSalesman=1
					New()
						var/obj/Inventory/Items/Puppet_Parts/Power_Enhancer/R=new();src.contents+=R
						var/obj/Inventory/Items/Puppet_Parts/Power_Enhancer_Lite/RR=new();src.contents+=RR
						var/obj/Inventory/Items/Puppet_Parts/Power_Enhancer_Gold/RRR=new();src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Puppet_Parts_DParts_Rock_Merchant
					name="Rock Puppet Parts Merchant(NPC)"
					PuppetSalesman=1
					New()
						var/obj/Inventory/Items/Puppet_Parts/Light_Blade_Arms/R=new();src.contents+=R
						var/obj/Inventory/Items/Puppet_Parts/Medium_Blade_Arms/RR=new();src.contents+=RR
						var/obj/Inventory/Items/Puppet_Parts/Heavy_Blade_Arms/RRR=new();src.contents+=RRR

						var/obj/Inventory/Items/Puppet_Parts/Stun_Resister/S=new();src.contents+=S
						var/obj/Inventory/Items/Puppet_Parts/Fast_Return/SS=new();src.contents+=SS
						var/obj/Inventory/Items/Puppet_Parts/Exploding_Return/SSS=new();src.contents+=SSS
						var/obj/Inventory/Items/Puppet_Parts/Adjustable_Room/SSSS=new();src.contents+=SSSS

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
			Weapon_Salesman
				WK_Rock_Merchant
					name="Rock Kunai Merchant(NPC)"
					New()
						var/obj/Inventory/Throwable_Weapons/Kunai/Standard_Ninja_Knife/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Throwable_Weapons/Kunai/Jagger_Ninja_Knife/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Throwable_Weapons/Kunai/Swift_Ninja_Knife/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WS_Rock_Merchant
					name="Rock Shuriken Merchant(NPC)"
					New()
						var/obj/Inventory/Throwable_Weapons/Shuriken/Standard_Shuriken/LR=new()
						LR.Amount=rand(1500,2450);src.contents+=LR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Eight_Edged_Shuriken/LRR=new()
						LRR.Amount=rand(1500,2450);src.contents+=LRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Bo_Shuriken/LRRR=new()
						LRRR.Amount=rand(1500,2450);src.contents+=LRRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Windmill_Shuriken/TRRR=new()
						TRRR.Amount=rand(1500,2450);src.contents+=TRRR
						var/obj/Inventory/Throwable_Weapons/Shuriken/Large_Shuriken/DRRR=new()
						DRRR.Amount=rand(1500,2450);src.contents+=DRRR

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WSw_Rock_Merchant
					name="Rock Sword Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Tanto/RRRR=new()
						src.contents+=RRRR
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Ninjato/RR=new()
						src.contents+=RR
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Katana/R=new()
						src.contents+=R
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Chokuto/Rv=new()
						src.contents+=Rv
						var/obj/Inventory/Weapons/Swords/Tier_Two/Standard_Tachi/RRR=new()
						src.contents+=RRR
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Kodachi/RRRv=new()
						src.contents+=RRRv
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Yoroi_Toshi/RRRrv=new()
						src.contents+=RRRrv
						var/obj/Inventory/Weapons/Swords/Tier_One/Standard_Wakizashi/RRRrsv=new()
						src.contents+=RRRrsv

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				Archery_Rock_Merchant
					name="Rock Archery Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Bows/Tier_One/Standard_Short_Bow/R=new()
						src.contents+=R
						var/obj/Inventory/Weapons/Bows/Tier_Two/Standard_Long_Bow/Rr=new()
						src.contents+=Rr

						var/obj/Inventory/Throwable_Weapons/Arrow/Standard_Arrow/DRRR=new()
						DRRR.Amount=rand(1500,2450);src.contents+=DRRR
						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				WSt_Rock_Merchant
					name="Rock Staff Merchant(NPC)"
					New()
						var/obj/Inventory/Weapons/Staff/Tier_Two/Standard_Bo_Staff/R=new()
						src.contents+=R

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
			Food_Salesman
				FF_Rock_Merchant
					name="Rock Fruit Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Red_Apple/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Yellow_Apple/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Green_Apple/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						var/obj/Inventory/Items/Food/Orange/G=new()
						G.Amount=rand(1500,2450);src.contents+=G
						var/obj/Inventory/Items/Food/Tangerine/GG=new()
						GG.Amount=rand(1500,2450);src.contents+=GG
						var/obj/Inventory/Items/Food/Grapefruit/GGG=new()
						GGG.Amount=rand(1500,2450);src.contents+=GGG

						var/obj/Inventory/Items/Food/Purple_Grapes/V=new()
						V.Amount=rand(1500,2450);src.contents+=V
						var/obj/Inventory/Items/Food/Red_Grapes/VV=new()
						VV.Amount=rand(1500,2450);src.contents+=VV
						var/obj/Inventory/Items/Food/Green_Grapes/VVV=new()
						VVV.Amount=rand(1500,2450);src.contents+=VVV

						var/obj/Inventory/Items/Food/Banana/T=new()
						T.Amount=rand(1500,2450);src.contents+=T
						var/obj/Inventory/Items/Food/Watermelon/TT=new()
						TT.Amount=rand(1500,2450);src.contents+=TT
						var/obj/Inventory/Items/Food/Pineapple/TTT=new()
						TTT.Amount=rand(1500,2450);src.contents+=TTT

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()
				FV_Rock_Merchant
					name="Rock Vegetable Merchant(NPC)"
					New()
						var/obj/Inventory/Items/Food/Carrot/R=new()
						R.Amount=rand(1500,2450);src.contents+=R
						var/obj/Inventory/Items/Food/Onion/RR=new()
						RR.Amount=rand(1500,2450);src.contents+=RR
						var/obj/Inventory/Items/Food/Potato/RRR=new()
						RRR.Amount=rand(1500,2450);src.contents+=RRR

						var/obj/Inventory/Items/Food/Sweet_Potato/G=new()
						G.Amount=rand(1500,2450);src.contents+=G
						var/obj/Inventory/Items/Food/Brocolli/GG=new()
						GG.Amount=rand(1500,2450);src.contents+=GG
						var/obj/Inventory/Items/Food/Cauliflower/GGG=new()
						GGG.Amount=rand(1500,2450);src.contents+=GGG

						var/obj/Inventory/Items/Food/Celery/V=new()
						V.Amount=rand(1500,2450);src.contents+=V
						var/obj/Inventory/Items/Food/Mushroom/VV=new()
						VV.Amount=rand(1500,2450);src.contents+=VV
						var/obj/Inventory/Items/Food/Pumpkin/VVV=new()
						VVV.Amount=rand(1500,2450);src.contents+=VVV

						for(var/obj/Inventory/D in src.contents)
							D.MerchantHasIt=1
							D.MerchantOwner=src

						src.Generate_Random_Body()
						..()