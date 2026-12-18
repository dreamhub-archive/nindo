mob
	var
		DonationsMade=0
		VillageCouncil=0
		KonohaMilitaryPoliceForceMember=0
		Anbu=0
		SoundOrganization=0
		SoundOrganizationRank=0
		IronGateMember=0
		IronGateLeader=0
		IRank=0
		HunterNinMember=0
var
	LeafLotto=250000
	LeafWinningNumber=0
	RainLotto=250000
	RainWinningNumber=0
	SoundLotto=250000
	SoundWinningNumber=0
	RockLotto=250000
	RockWinningNumber=0

proc
	SaveVillageStuff()
		var/savefile/F = new("World Save Files/VillageStuff.sav")


		F["Hokage"] << Hokage
		F["LeafVillagePool"] << LeafVillagePool
		F["Leaf_Tax_Rate"] << Leaf_Tax_Rate
		F["LeafLotto"] << LeafLotto
		F["LeafWinningNumber"] << LeafWinningNumber

		F["Tsuchikage"] << Tsuchikage
		F["RockVillagePool"] << RockVillagePool
		F["Rock_Tax_Rate"] << Rock_Tax_Rate
		F["RockLotto"] << RockLotto
		F["RockWinningNumber"] << RockWinningNumber

		F["Amekoutei"] << Amekoutei
		F["RainVillagePool"] << RainVillagePool
		F["Rain_Tax_Rate"] << Rain_Tax_Rate
		F["RainLotto"] << RainLotto
		F["RainWinningNumber"] << RainWinningNumber

		F["Otokami"] << Otokami
		F["SoundVillagePool"] << SoundVillagePool
		F["Sound_Tax_Rate"] << Sound_Tax_Rate
		F["SoundLotto"] << SoundLotto
		F["SoundWinningNumber"] << SoundWinningNumber

	LoadVillageStuff()
		var/savefile/F = new("World Save Files/VillageStuff.sav")
		if(F)

			F["Hokage"] >> Hokage
			F["LeafVillagePool"] >> LeafVillagePool
			F["Leaf_Tax_Rate"] >> Leaf_Tax_Rate
			F["LeafLotto"] >> LeafLotto
			F["LeafWinningNumber"] >> LeafWinningNumber

			F["Tsuchikage"] >> Tsuchikage
			F["RockVillagePool"] >> RockVillagePool
			F["Rock_Tax_Rate"] >> Rock_Tax_Rate
			F["RockLotto"] >> RockLotto
			F["RockWinningNumber"] >> RockWinningNumber

			F["Amekoutei"] >> Amekoutei
			F["RainVillagePool"] >> RainVillagePool
			F["Rain_Tax_Rate"] >> Rain_Tax_Rate
			F["RainLotto"] >> RainLotto
			F["RainWinningNumber"] >> RainWinningNumber

			F["Otokami"] >> Otokami
			F["SoundVillagePool"] >> SoundVillagePool
			F["Sound_Tax_Rate"] >> Sound_Tax_Rate
			F["SoundLotto"] >> SoundLotto
			F["SoundWinningNumber"] >> SoundWinningNumber
var
	Hokage
	Amekoutei
	Tsuchikage
	Otokami


//Economy
	LeafVillagePool=1000000
	Leaf_Tax_Rate=5//How much of a percentage would you like to tax villagers from every income they make.
//	Leaf_Equipment_Rate//How much equipment does your village have?

	RockVillagePool=1000000
	Rock_Tax_Rate=5//How much of a percentage would you like to tax villagers from every income they make.

	SoundVillagePool=1000000
	Sound_Tax_Rate=5//How much of a percentage would you like to tax villagers from every income they make.

	RainVillagePool=1000000
	Rain_Tax_Rate=5//How much of a percentage would you like to tax villagers from every income they make.
mob/var
	VillageGPS=0
mob/Village/verb/
	Village_Options()
		set category="Village"
		set name="Village Options"
		var/list/Choices=list("")
		if(usr.Village!="Missing")
			if(usr.VillageCouncil||findtext(usr.rank,"kage",1,0)||findtext(usr.rank,"koutei",1,0)||findtext(usr.rank,"kami",1,0))
				Choices+="Member Management"
			Choices+="Toggle Village GPS"
			if(usr.VillageGPS)
				Choices+="Village Messaging"
				Choices+="Membership Check"
				Choices+="Funding Options"

				if(usr.VillageCouncil)
					Choices+="Village Council Options"
				if(findtext(usr.rank,"kage",1,0)||findtext(usr.rank,"koutei",1,0)||findtext(usr.rank,"kami",1,0))
					Choices+="Village Leader Options"
				Choices+="Village Who"
				if(usr.VillageCouncil||findtext(usr.rank,"kage",1,0)||findtext(usr.rank,"koutei",1,0)||findtext(usr.rank,"kami",1,0))
					Choices+="Advanced Village Who"
				if(usr.VillageCouncil&&usr.rank!="Hokage"&&usr.rank!="Amekoutei"&&usr.rank!="Otokami"&&usr.rank!="Tsuchikage"&&usr.rank!="Raikage")
					Choices+="Resign From Village Council"
				if(findtext(usr.rank,"kage",1,0)||findtext(usr.rank,"koutei",1,0)||findtext(usr.rank,"kami",1,0))
					Choices+="Resign From Leadership"
				Choices+="Leave Village"
		else
			Choices+="Apply To Join"

		var/AX=input("What would you like to do?") in Choices + list("Cancel")
		if(AX=="Toggle Village GPS")
			if(!usr.VillageGPS)
				usr.VillageGPS=1;usr<<"You turned on your Headband's Communication system, allowing you to communicate with the village if a tower is nearby.";return
			else
				usr.VillageGPS=0;usr<<"You turned off your Headband's Communication system.";return
		if(AX=="Village Messaging")
			var/list/Vill=list("")
			for(var/mob/M in world)
				if(M.Village==src.Village&&M.client&&M.VillageGPS)
					Vill+="[M]"
			var/Tooo=input("Who would you like to Message?") in Vill + list("Cancel")
			var/mob/X=Tooo
			if(X)
				var/Message=input(src,"What would you like to say?","Message to [X]")
				if(X)
					X<<"<font color = green><font size= 2>(Vsay)-<I>Messaging</I><font size= 1> - <font color=#FDD017><b>[usr]: [wordfilter(Message)]"

		if(AX=="Village Leader Options")
			var/list/Choices2=list("")
			Choices2+="Give Squad Permit"
			Choices2+="Revoke Squad Permit"
			Choices2+="Grant Village Morale"
			Choices2+="Revoke Village Morale"



		if(AX=="Funding Options")
			var/list/Choices2=list("")
			Choices2+="Donate To Village"
			if(src.rank=="Hokage"||src.rank=="Amekoutei"||src.rank=="Otokami"||src.rank=="Tsuchikage")
				Choices2+="Check Village Funds"
				Choices2+="Affect Village Taxing"
			//	Choices2+=""
	//		if(src.rank=="Hokage"||src.rank=="Amekoutei"||src.rank=="Otokami"||src.rank=="Tsuchikage")
	//			Choices2+="Distribute Village's Funding"
			var/AZ=input("What would you like to do?") in Choices2 + list("Cancel")
			if(AZ=="Affect Village Taxing")
				var/Question=input(usr,"What percentage would you like to alter the Village Taxing too?","Village Taxing") as num
				if(Question<5)
					usr<<"The minimum is 5%. The taxing has been set to 5%."
					if(usr.Village=="Leaf")
						Leaf_Tax_Rate=5
					if(usr.Village=="Rain")
						Rain_Tax_Rate=5
					if(usr.Village=="Rock")
						Rock_Tax_Rate=5
					if(usr.Village=="Sound")
						Sound_Tax_Rate=5
				if(Question>90)
					usr<<"The maximum is 90%. The taxing has been set to 90%."
					if(usr.Village=="Leaf")
						Leaf_Tax_Rate=90
					if(usr.Village=="Rain")
						Rain_Tax_Rate=90
					if(usr.Village=="Rock")
						Rock_Tax_Rate=90
					if(usr.Village=="Sound")
						Sound_Tax_Rate=90
				else
					usr<<"The taxing has been set to [Question]%."
					if(usr.Village=="Leaf")
						Leaf_Tax_Rate=Question
					if(usr.Village=="Rain")
						Rain_Tax_Rate=Question
					if(usr.Village=="Rock")
						Rock_Tax_Rate=Question
					if(usr.Village=="Sound")
						Sound_Tax_Rate=Question

			if(AZ=="Check Village Funds")
				if(usr.Village=="Leaf")
					usr<<"Current Money: [y2k_Uncondense_Num(LeafVillagePool)]"
					usr<<"Tax-Rate: [Leaf_Tax_Rate]"
				if(usr.Village=="Rain")
					usr<<"Current Money: [y2k_Uncondense_Num(RainVillagePool)]"
					usr<<"Tax-Rate: [Rain_Tax_Rate]"
				if(usr.Village=="Sound")
					usr<<"Current Money: [y2k_Uncondense_Num(SoundVillagePool)]"
					usr<<"Tax-Rate: [Sound_Tax_Rate]"
				if(usr.Village=="Rock")
					usr<<"Current Money: [y2k_Uncondense_Num(RockVillagePool)]"
					usr<<"Tax-Rate: [Rock_Tax_Rate]"
			if(AZ=="Donate To Village")
				if(usr.Village=="Cloud")
					usr<<"Unavailable.";return
				var/Question=input(usr,"How much would you like to donate to your Village from your current Funds?","Donation") as num
				if(Question<=0||usr.Ryo<Question)
					usr<<"Error! This isn't possible! Be sure to check your funds again, I'm sure you've made a mistake!"
					return
				usr.Ryo-=Question;usr<<"Trasaction Successful."
				if(usr.Village=="Leaf")
					LeafVillagePool+=Question
				if(usr.Village=="Rock")
					RockVillagePool+=Question
				if(usr.Village=="Sound")
					SoundVillagePool+=Question
				if(usr.Village=="Rain")
					RainVillagePool+=Question
			if(AZ=="Distribute Village's Funding")
				var/list/Choices3=list("")
				Choices3+="Weapon's Funding"
				Choices3+="Jutsu Funding"
				var/ArZ=input("What category to you want to put money in? Note, this takes out money from the Village's General Income once a month, so careful how you spend.") in Choices3 + list("Cancel")
				if(ArZ=="Weapon's Funding")
					var/list/Choices4=list("")
					Choices4+="Shuriken"
					Choices4+="Kunai"
					Choices4+="Senbon"
					Choices4+="Swords"
					Choices4+="Daggers"
	//				Choices4+="Scythes"
					Choices4+="Staves"
	//				Choices4+="Claws"





		if(AX=="Leave Village")
			if(usr.VillageCouncil&&usr.rank!="Hokage"&&usr.rank!="Amekoutei"&&usr.rank!="Otokami"&&usr.rank!="Tsuchikage"&&usr.rank!="Raikage")
				usr<<"You are an important position to this Village. You can't leave just like that, resign first.";return
			if(usr.rank!="Academy Student")
				switch(input(usr,"Are you sure you want to leave your village? This may ultimately be a bad idea. The Village will also be notified when you leave and you'll automatically be placed with a bounty! Think about this clearly!","Leave?") in list("Yes","No"))
					if("Yes")
						switch(input(usr,"Are you positive?! This may be a bad idea!?","Leave?") in list("Yes","No"))
							if("Yes")
								var/art=0
								if(usr.blevel=="D"|usr.blevel=="C"|usr.blevel=="B"|usr.blevel=="A"|usr.blevel=="S")
									art+=rand(1000,5000)
								if(usr.blevel=="C"|usr.blevel=="B"|usr.blevel=="A"|usr.blevel=="S")
									art+=rand(5000,10000)
								if(usr.blevel=="B"|usr.blevel=="A"|usr.blevel=="S")
									art+=rand(10000,50000)
								if(usr.blevel=="A"|usr.blevel=="S")
									art+=rand(50000,100000)
								if(usr.blevel=="S")
									art+=rand(100000,500000)
								usr.bounty+=art;usr.VMorale=0;usr.Village = "Missing";usr.SoundOrganization=0;usr.VillageCouncil=0;usr.Anbu=0;usr.KonohaMilitaryPoliceForceMember=0
							else
								return
					if("No")
						return
			else
				usr<<"It's too early to leave the village!";return

		if(AX=="Village Who")
			usr<<"<font color=yellow>Online-Tracked [usr.Village] Village Members -"
			for(var/mob/M in world)
				if(M.Village == usr.Village&&M.client&&M.VillageGPS)
				//	if(M:altername==null) usr<<"<font color=green>[M.SecondName], [M.FirstName]"
				//	else usr<<"<font color=green>[M:altername]"
					usr<<"<font color=green>[M.SecondName], [M.FirstName]"

		if(AX=="Advanced Village Who")
			usr<<"Your Headband is using extra chakra out of the system to gather all Village Members who are on, headband or not."
			sleep(50)
			usr<<"<font color=yellow>Online-Tracked [usr.Village] Village Members -"
			for(var/mob/M in world)
				if(M.Village == usr.Village&&M.client)
				//	if(M:altername==null) usr<<"<font color=green>[M.SecondName], [M.FirstName]"
				//	else usr<<"<font color=green>[M:altername]"
					usr<<"<font color=green>[M.SecondName], [M.FirstName]"

		if(AX=="Membership Check")
			winset(src,"Membership","is-visible=true")
			usr<<output(null,"Membership.Name")
			usr<<output(null,"Membership.Info")
			usr<<output("[usr.name]", "Membership.Name")
			usr<<output("Class Level: [usr.blevel]</br>Rank: [usr.rank]</br>Village Morale: [usr.VMorale]</br>Donations To The Village: [usr.DonationsMade]</br>Extra Ranks:", "Membership.Info")
			if(usr.VillageCouncil==2)
				usr<<output("Military Village Council Member", "Membership.Info")
			if(usr.VillageCouncil==3)
				usr<<output("Political Village Council Member", "Membership.Info")
			if(usr.Anbu)
				usr<<output("ANBU Officer", "Membership.Info")
			if(usr.KonohaMilitaryPoliceForceMember)
				usr<<output("Konoha Military Police Force Officer", "Membership.Info")
			if(usr.SoundOrganization)
				if(src.SoundOrganizationRank>5)
					usr<<output("Sound Organization Member", "Membership.Info")
				else
					usr<<output("Sound Organization Administrator", "Membership.Info")
			if(usr.IronGateMember)
				if(usr.IronGateLeader)
					usr<<output("Iron Gates Leader([usr.IRank])", "Membership.Info")
				else
					usr<<output("Iron Gates Member([usr.IRank])", "Membership.Info")
			if(usr.HunterNinMember)
				usr<<output("Hunter-Nin", "Membership.Info")