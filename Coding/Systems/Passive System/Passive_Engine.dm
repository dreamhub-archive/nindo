mob/var/PassivePoints=40//40 for sake of testing.
mob/var/tmp/ClickPassive=0
mob/var/list/Passives=list("")
//This variable is the container for all the passives. Yeah.
mob/var/PassiveLimit=40
mob/var/tmp/list/Potential_Passives=list("")
//This variable is the container for all Potential Passives.
//Thus deletes in login.


obj/Passives
	icon='Icons/HUD/Passives.dmi'
	icon_state=""
	var
		Description="" //The Description of the Passive.
		Cost=0 //How many points it requires to buy this shit.
		//Also the number of Points it requires to increase this shit.

		list/Can_Teach=list("")
/*If this Passive can teach another passive place it right here.
You'd have to spell out the whole field of it.
Not very good with lists so you can experiment with this to make it work better.*/
		list/CantHave=list("")//Works like above, except this determines
//What you can't have for this to be available.
		NumberRequirement=0
/*Number Required for it to teach shit... I'm sure this cna be done with
a list to correspond to the above list, but...Meh.*/

		//Player Based Vars
		Owned=0
		Owner
		Mastery=1//The Mastery your Passive is at.
		//I set the base to 1 since having it should automatically be one.
		Max_Mastery=1//The Maximum your Passive can be at.
		//You can also set this to "No Limit."
	DblClick()
		if(usr.ClickPassive)
			return
		usr.ClickPassive=1
		if(src.Owned)
			var/X=input("Would you like to increase [src.name] for [src.Cost] Passive Points?","Passives") in list("Yes","No")
			if(X=="Yes")
				if(src.Max_Mastery=="No Limit")
					var/Xt=input("Would you like to put multiple Set Of Points into [src.name]?","Passives") in list("Yes","No")
					if(Xt=="Yes")
						var/Points = input(usr,"How many Set of [src.Cost] Passive Points would you like to put in? (1 Set = [src.Cost] Passive Points)",) as num
						if(Points<0)
							Points=0
						if(Points*src.Cost>usr.PassivePoints)
							usr<<"You don't have enough Passive Points.";usr.ClickPassive=0;return
				//		if(src.Mastery+Points>src.Max_Mastery)
				//			usr<<"That's more than the amount of Passive Points that can go into this Passive.";usr.ClickPassive=0;return
						usr.PassivePoints-=Points*src.Cost
						usr.ClickPassive=0
						src.Increase_Passive_Points(Points)
						usr.ReupdatePassives()
					else
						if(usr.PassivePoints>=src.Cost)
							usr.ClickPassive=0
							usr.PassivePoints-=src.Cost
							src.Increase_Passive_Points(1)
							usr.ReupdatePassives()
						else
							usr<<"You need at least [src.Cost] to increase this Passive."
							usr.ClickPassive=0
							return
				else
					if(src.Mastery<src.Max_Mastery)
						if(usr.PassivePoints>=src.Cost)
							var/Xt=input("Would you like to put multiple Set Of Points into [src.name]?","Passives") in list("Yes","No")
							if(Xt=="Yes")
								var/Points = input(usr,"How many Set of [src.Cost] Passive Points would you like to put in? (1 Set = [src.Cost] Passive Points)",) as num
								if(Points<0)
									Points=0
								if(Points*src.Cost>usr.PassivePoints)
									usr<<"You don't have enough Passive Points.";usr.ClickPassive=0;return
								if(src.Mastery+Points>src.Max_Mastery)
									usr<<"That's more than the amount of Passive Points that can go into this Passive.";usr.ClickPassive=0;return
								usr.PassivePoints-=Points*src.Cost
								usr.ClickPassive=0
								src.Increase_Passive_Points(Points)
								usr.ReupdatePassives()
							else
								if(usr.PassivePoints>=src.Cost)
									usr.ClickPassive=0
									usr.PassivePoints-=src.Cost
									src.Increase_Passive_Points(1)
									usr.ReupdatePassives()
								else
									usr<<"You need at least [src.Cost] to increase this Passive."
									usr.ClickPassive=0
									return
						else
							usr<<"You need at least [src.Cost] to increase this Passive."
							usr.ClickPassive=0
							return
					else
						usr<<"Your Mastery is already maxed out.";usr.ClickPassive=0
		else
			var/X=input("Would you like to learn this Passive for [src.Cost] Passive Points?","Passives") in list("Yes","No")
			if(X=="Yes")
				var/Count=0
				for(var/obj/Passives/A in usr.Passives)
					Count++
				if(Count>(usr.PassiveLimit-1))
					usr<<"You've already learned [usr.PassiveLimit] Passives! You've reached your limit! (Try leveling up a bit more to see if you can extend that limit, otherwise learn with what you have.)";usr.ClickPassive=0;return
				if(usr.PassivePoints>=src.Cost)
					usr.PassivePoints-=src.Cost
					usr.ClickPassive=0
					src.Owned=1
					src.Owner="[usr]"
	//				src.loc=usr.Passives
					usr.Passives+=src
					usr.ReupdatePassives()
					if(src.name=="Gentle Fist"||src.name=="Strong Fist"||src.name=="Pressure Assault"||src.name=="Quick Fist"||src.name=="Wolf Style Fist")
						src.Cost=3
					if(src.name=="Fire Style"||src.name=="Water Style"||src.name=="Lightning Style"||src.name=="Wind Style"||src.name=="Earth Style")
						for(var/obj/Passives/Elemental/Fire_Style_Passives/Fire_Style/A in usr.Potential_Passives)
							if(!A.Owned)
								del(A)
						for(var/obj/Passives/Elemental/Water_Style_Passives/Water_Style/A in usr.Potential_Passives)
							if(!A.Owned)
								del(A)
						for(var/obj/Passives/Elemental/Wind_Style_Passives/Wind_Style/A in usr.Potential_Passives)
							if(!A.Owned)
								del(A)
						for(var/obj/Passives/Elemental/Earth_Style_Passives/Earth_Style/A in usr.Potential_Passives)
							if(!A.Owned)
								del(A)
						for(var/obj/Passives/Elemental/Lightning_Style_Passives/Lightning_Style/A in usr.Potential_Passives)
							if(!A.Owned)
								del(A)
					usr.ReupdatePassives()
				else
					usr<<"You don't have enough Passive Points to learn this. ([usr.PassivePoints]/[src.Cost])"
		usr.ClickPassive=0
	Click()
		usr.ReupdatePassives()
		usr<<output(null,"Skills.Name")
		usr<<output(null,"Skills.Info")
		usr<<output("[src.name]", "Skills.Name")
		if(src.Owned)
			usr<<output("[src.Description]</br></br>[src.Mastery]/[src.Max_Mastery]", "Skills.Info")
		else
			usr<<output("[src.Description]</br></br>Limit: [src.Max_Mastery]", "Skills.Info")

	proc
		Increase_Passive_Points(Number)//On Login you make it pass this proc
		//Through eveyr Passive with the Number set to 0 so it checks
		//for Potential Passives.
			if(src.Max_Mastery=="No Limit"||src.Mastery<src.Max_Mastery)
				src.Mastery+=Number
			//	if(src.Mastery>src.Max_Mastery)
			//		src.Mastery=src.Max_Mastery



mob/var/tmp/PassiveOn=0
mob/GainedAfterLogIn/verb/CheckPassive()
	if(usr.PassiveOn)
		winset(src,"Skills","is-visible=false")
		usr.PassiveOn=0
	else
		winset(src,"Skills","is-visible=true")
		usr.PassiveOn=1
		usr.ReupdatePassives()
		var/Count=0
		for(var/obj/Passives/A in usr.Passives)
			Count++
		usr<<"You currently have [Count] Passives. Your current Passive Limit is [usr.PassiveLimit]. (Hopefully there will be a better way to show this soon.)"


mob/proc/ReupdatePassives()
//	set background = 1
	if(!src.client)
		return
	usr.Give_Starting_Passives()
	usr.Passive_Variable_Transfer()
	var/X=0
	for(var/obj/Passives/O in src.Passives)//Loop through all the items in the players contents
		winset(src, "Skills.Passives", "current-cell=1,[++X]")	//Add multiple cells horizontally for each obj
		src << output(O, "Skills.Passives")//Send the obj's in src.contents to the Grid
	winset(src,"Skills.Passives", "cells=[X]")
	var/XX=0
	//Checks here to see if any Potential Passives are in Passives.
	for(var/obj/Passives/O in src.Potential_Passives)
		if(O.type in src.Passives)
			del(O)
	for(var/obj/Passives/O in src.Potential_Passives)//Loop through all the items in the players contents
		winset(src, "Skills.LearnablePassives", "current-cell=1,[++XX]")	//Add multiple cells horizontally for each obj
		src << output(O, "Skills.LearnablePassives")//Send the obj's in src.contents to the Grid
	winset(src,"Skills.LearnablePassives", "cells=[XX]")

mob/proc/GivePassivePoints(Amount)
	src<<"You've earned [Amount] Passive Points!"
	src.PassivePoints+=Amount