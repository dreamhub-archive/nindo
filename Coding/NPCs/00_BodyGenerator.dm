/*mob/NPC
	proc/Generate_Random_Name()
		if(src.Species=="Human"&&!src.client)
			var/A=""
			var/B=""
			if(src.Clan!="")
				A=src.Clan
			else*/

mob/NPC
	proc/Generate_Random_Body()
		if(src.Species=="Human"&&!src.client)
//Clan Select
			if(src.Clan==""||src.Clan==null)
				if(src.rank!="Academy Student")
					if(prob(25))
						if(src.Village=="Leaf")
							src.Clan=pick("Aburame","Akimichi","Hyuuga","Inuzuka","Kaji","Kurama","Kusakin","Nara","Yamanaka")
						if(src.Village=="Rain")
							src.Clan=pick("Fuuma","Gogyou","Hoshigaki","Ketsueki","Kiri","Kyomou","Luna","Shiroi")
						if(src.Village=="Rock")
							src.Clan=pick("Fuzei","Iwazuka","Jinmetsu","Kagami","Kamizuru","Kiro","Sabaku","Satou","Shinto","Yochi")
						if(src.Village=="Sound")
							src.Clan=pick("Itohara","Kaguya","Kumojin","Uchiha","Urase","Yotsuki")
/////Body Creation
		//Base/Body Color
			var/A=rand(-15,15)
			if(src.Clan=="Hoshigaki")
				var/Axz=rand(50,75)
				var/Axzz=rand(100,200)
				src.BaseR=Axz;src.BaseG=Axz;src.BaseB=Axzz
			if(src.Clan=="Ketsueki")
				src.BaseR=150+A;src.BaseG=138+A;src.BaseB=116+A
			else
				var/ras=rand(1,3)
				if(ras==1)
					src.BaseR=(140+A);src.BaseB=(106+A);src.BaseG=(84+A)
				if(ras==2)
					src.BaseR=(100+A);src.BaseB=(66+A);src.BaseG=(44+A)
				if(ras==3)
					src.BaseR=(56+A);src.BaseB=(22+A);src.BaseG=(0+A)
		//Eye Color
			if(src.Clan=="Hyuuga")
				src.EyeR=200;src.EyeG=200;src.EyeB=200
			else
				var/B=pick("Black","Green","Purple","Blue")
				if(B=="Black") src.EyeR=20;src.EyeG=20;src.EyeB=20
				if(B=="Green") src.EyeR=84;src.EyeG=157;src.EyeB=101
				if(B=="Purple") src.EyeR=101;src.EyeG=91;src.EyeB=161
				if(B=="Blue") src.EyeR=83;src.EyeG=153;src.EyeB=173
			if(src.Gender=="")
				src.Gender=pick("Male","Female")
		//Adding everything together.
			src.icon=null;var/Base='Icons/Player/Base2.dmi';src.overlays=null;src.underlays=null
			if(src.BaseR>140)
				src.BaseR=140
			if(src.BaseG>106)
				src.BaseG=106
			if(src.BaseB>84)
				src.BaseB=84
			Base+=rgb(src.BaseR,src.BaseG,src.BaseB);src.icon=Base
			src.overlays-='Icons/Player/MouthOverlay.dmi';src.overlays+='Icons/Player/MouthOverlay.dmi'
			src.overlays-='Icons/Player/Boxers.dmi';src.overlays-='Icons/Player/Panties.dmi';src.overlays-='Icons/Player/Bra.dmi'
			if(src.Gender=="Male")
				src.overlays+='Icons/Player/Boxers.dmi'
			else
				src.overlays+='Icons/Player/Panties.dmi';src.overlays+='Icons/Player/Bra.dmi'
			var/obj/Ax=new();Ax.icon='ShadowX3.dmi';Ax.pixel_y-=1;src.underlays+=Ax

			src.overlays-='Icons/Player/Eyes.dmi';src.overlays-='Icons/Player/MaleEyes.dmi';src.overlays-='Icons/Player/FemaleEyes.dmi'
			if(src.Gender=="Male")
				src.overlays+='Icons/Player/MaleEyes.dmi'
			else
				src.overlays+='Icons/Player/FemaleEyes.dmi'
			var/Ast='Icons/Player/Eyes.dmi';Ast+=rgb(src.EyeR,src.EyeG,src.EyeB);src.overlays+=Ast

			if(src.Clan=="Uchiha")
				if(prob(50)&&src.rank=="Genin"||src.rank=="Chuunin"||src.rank=="Jounin")
					src.overlays+='Icons/Player/REyes.dmi'

//Body Creation End
//Clothes = Next Part

//			if(src.rank!="")
				//Implanting soon.
			var/HeadbandOnNow=rand(1,2)
			if(HeadbandOnNow==1)
				if(src.rank=="Jounin"||src.rank=="Genin"||src.rank=="Chuunin"||src.rank=="Special Jounin")
					if(src.Village!="")
						var/HeadbandPick=pick('Headband.dmi')
						src.overlays+=HeadbandPick
			if(src.rank=="Jounin"||src.rank=="Special Jounin")
				if(src.Village=="Leaf")
					src.overlays+='Icons/Player/Clothes/Official Clothing/Jounin Shit/Leaf_Jounin_Suit.dmi'
				if(src.Village=="Rain")
					src.overlays+='Icons/Player/Clothes/Official Clothing/Jounin Shit/Rain_Jounin_Suit.dmi'
				if(src.Village=="Rock")
					src.overlays+='Icons/Player/Clothes/Official Clothing/Jounin Shit/Rock_Jounin_Suit.dmi'
				if(src.Village=="Sound")
					src.overlays+='Icons/Player/Clothes/Official Clothing/Jounin Shit/Sound_Jounin_Suit.dmi'
			else

				var/obj/Inventory/Gear/Body/Shirt/YourNewVillageShirt=new()
				YourNewVillageShirt.shirtred=rand(1,180)
				YourNewVillageShirt.shirtgreen=rand(1,180)
				YourNewVillageShirt.shirtblue=rand(1,180)
				if(src.Clan=="Uchiha"||src.rank=="ANBU")
					YourNewVillageShirt.shirtred=0;YourNewVillageShirt.shirtgreen=0;YourNewVillageShirt.shirtblue=0
				YourNewVillageShirt.Collar=rand(0,2)
				if(src.Clan=="Uchiha"||src.Clan=="Aburame")
					YourNewVillageShirt.Collar=2
				YourNewVillageShirt.Shirt_Length=1
				if(src.Gender=="Female")
					if(prob(50))
						YourNewVillageShirt.Shirt_Length=0
				YourNewVillageShirt.Sleeves_Length=rand(0,2)
				if(src.rank=="ANBU")
					YourNewVillageShirt.Collar=0;YourNewVillageShirt.Sleeves_Length=2

				src.Clothing+=YourNewVillageShirt
				YourNewVillageShirt.Equipped=1;YourNewVillageShirt.colored=1

				var/Are='Icons/Player/Clothes/0Shirts/Shirt_Base.dmi'
				Are+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
				YourNewVillageShirt.overlays+=Are
				if(YourNewVillageShirt.Collar>=1)
					var/Ab='Icons/Player/Clothes/0Shirts/Shirt_Collar-Add-On.dmi'
				//	YourNewVillageShirt.Overlay+=A
					Ab+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
					YourNewVillageShirt.overlays+=Ab

				if(YourNewVillageShirt.Collar==2)
					var/Ab='Icons/Player/Clothes/0Shirts/Shirt_Neckband-Add-On.dmi'
				//	YourNewVillageShirt.Overlay+=Ab
					Ab+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
					YourNewVillageShirt.overlays+=Ab

				if(YourNewVillageShirt.Shirt_Length>=1)
					var/Ab='Icons/Player/Clothes/0Shirts/Shirt_Extension(Normal).dmi'
				//	YourNewVillageShirt.Overlay+=Ab
					Ab+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
					YourNewVillageShirt.overlays+=Ab

				if(YourNewVillageShirt.Shirt_Length==2)
					var/Ab='Icons/Player/Clothes/0Shirts/Shirt_Extension(Long).dmi'
				//	YourNewVillageShirt.Overlay+=Ab
					Ab+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
					YourNewVillageShirt.overlays+=Ab

				if(YourNewVillageShirt.Sleeves_Length>=1)
					var/Ab='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(Normal).dmi'
				//	YourNewVillageShirt.Overlay+=Ab
					Ab+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
					YourNewVillageShirt.overlays+=Ab

				if(YourNewVillageShirt.Sleeves_Length>=2)
					var/Ab='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(Long).dmi'
				//	YourNewVillageShirt.Overlay+=Ab
					Ab+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
					YourNewVillageShirt.overlays+=Ab

				if(YourNewVillageShirt.Sleeves_Length==3)
					var/Ab='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(ExtraLong).dmi'
				//	YourNewVillageShirt.Overlay+=Ab
					Ab+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
					YourNewVillageShirt.overlays+=Ab

				src.overlays-=YourNewVillageShirt.overlays;src.overlays+=YourNewVillageShirt.overlays

				src.overlays+='Icons/Player/Clothes/0Pants/Pants.dmi'
			if(src.rank=="Jounin"||src.rank=="Special Jounin"||src.rank=="Chuunin")
				if(src.Village=="Leaf")
					var/LeafVest=pick('Leaf_Chuunin_Vest.dmi')
					src.overlays+=LeafVest
				if(src.Village=="Rain")
					src.overlays+='Icons/Player/Clothes/Official Clothing/Chuunin Shit/Rain_Chuunin_Vest.dmi'
				if(src.Village=="Rock")
					src.overlays+='Icons/Player/Clothes/Official Clothing/Chuunin Shit/Rock_Chuunin_Vest.dmi'
				if(src.Village=="Sound")
					src.overlays+='Icons/Player/Clothes/Official Clothing/Chuunin Shit/Sound_Chuunin_Vest.dmi'

			if(src.rank=="ANBU")
				src.overlays+='Icons/Player/Clothes/Official Clothing/ANBU/Armor/ANBU_Hand_Guards.dmi'
				src.overlays+='Icons/Player/Clothes/Official Clothing/ANBU/Armor/ANBU_Body_Armor.dmi'
				src.overlays+='Icons/Player/Clothes/Official Clothing/ANBU/Masks/Fox_Mask.dmi'
				src.overlays+='Icons/Player/Clothes/Official Clothing/ANBU/Masks/Mask_Symbol.dmi'

			if(prob(25))

				src.overlays+=pick('Icons/Player/Clothes/Glasses/Kabuto_Glasses.dmi','Icons/Player/Clothes/Glasses/Sunglasses.dmi','Icons/Player/Clothes/Glasses/Hipster_Glasses.dmi')
			if(src.Clan=="Uchiha")
				src.overlays+='Icons/Player/Crests/Uchiha_Crest.dmi'
			src.overlays+='Icons/Player/Clothes/0Shoes/Sandals.dmi'
		//	src.overlays+='Icons/Player/Clothes/0Shoes/Ninja Shoes.dmi'
//Clothes End
//Hair Creation
			src.Hair_Color_Determine()
			var/DDA='BaseHairstyle.dmi';DDA+=rgb(src.BHairBaseR,src.BHairBaseG,src.BHairBaseB)
			if(prob(95))
				src.overlays+=DDA
				var/BangsProbability=25
				if(src.Gender=="Female")
					BangsProbability*=3
				if(prob(BangsProbability))
					var/Back=pick('Long.dmi','Ponytail.dmi','Ponytail_Carrot.dmi','Ponytail_Spikey.dmi',null)
					Back+=rgb(src.BHairBaseR,src.BHairBaseG,src.BHairBaseB);src.overlays+=Back

				BangsProbability=45
				if(src.Gender=="Female")
					BangsProbability*=2
				if(prob(BangsProbability))
					var/Bang=pick('Eye_Covering_Left.dmi','Eye_Covering_Right.dmi','ForeheadBangs.dmi','ForeheadAndSideburns.dmi','Parted_Bangs.dmi','Side_Swept_Left.dmi','Side_Swept_Right.dmi','Widows_Peak.dmi',null)
					Bang+=rgb(src.BHairBaseR,src.BHairBaseG,src.BHairBaseB);src.overlays+=Bang

				BangsProbability=15
				if(src.Gender=="Male")
					BangsProbability*=5
				if(prob(BangsProbability))
					var/Top=pick('Scarecrow_Spikes.dmi','Scarecrow_Spikes.dmi','Spikes.dmi','Spikes.dmi','Spikes.dmi','Afro.dmi',null,null,null)
					Top+=rgb(src.BHairBaseR,src.BHairBaseG,src.BHairBaseB);src.overlays+=Top
			else
				src.overlays+=DDA
				DDA+=rgb(src.BHairBaseR,src.BHairBaseG,src.BHairBaseB,rand(20,255))
			if(HeadbandOnNow==2)
				if(src.rank=="Jounin"||src.rank=="Genin"||src.rank=="Chuunin"||src.rank=="Special Jounin")
					if(src.Village!="")
						var/HeadbandPick=pick('Headband.dmi')
						src.overlays+=HeadbandPick
//Hats
			if(src.rank=="Farmer")
				if(src.Gender=="Male")
					src.overlays+='Icons/Player/Clothes/Hats/Straw_Hat.dmi'
				else
					if(prob(50))
						src.overlays+='Icons/Player/Clothes/Hats/Straw_Hat.dmi'

			if(src.Village=="Leaf")
				src.mouse_over_pointer='SymbolLeaf.dmi'
			if(src.Village=="Rain")
				src.mouse_over_pointer='SymbolRain.dmi'
			if(src.Village=="Rock")
				src.mouse_over_pointer='SymbolRock.dmi'
			if(src.Village=="Sound")
				src.mouse_over_pointer='SymbolSound.dmi'
