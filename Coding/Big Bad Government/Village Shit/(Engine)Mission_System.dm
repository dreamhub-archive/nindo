mob/var/tmp
	OnMission=0
mob/var/tmp
	CurrentMission=""
	TimeLimit=0
	NumberOfSteps=0
mob/var
	FailedMissions=0

mob/var/tmp
	Planted=0
	Wood_Cut=0
	Clothing_Hanged=0
	Log_Rearrange=0
	Trash_Pickup=0
obj/MissionStuff
	Hidden_Scroll
		icon = 'Icons/HUD/Pickupables.dmi'
		icon_state="gay scroll"
		layer=8
		New()
			..()
			spawn(1200)
				del(src)
		var
			Owner
		verb
			Get()
				set src in oview(1)
				if(src.Owner!=usr)
					usr<<"This scroll isn't yours!";return
				if(usr.CurrentMission=="(D)Find The Hidden Scroll"||usr.CurrentMission=="(D)Find The Hidden Scroll Lv.2"||usr.CurrentMission=="(B)Find The Hidden Scroll Lv.3"||usr.CurrentMission=="(A)Find The Hidden Scroll Lv.4")
					usr.RewardMission()
				del(src)
	Trash
		icon='Icons/Map/Turfs/Cityscape.dmi'
		icon_state="Trash"
		density=0
		New()
			spawn()
				src.pixel_x=rand(1,24)
				src.pixel_y=rand(1,24)
			..()
		verb
			Command()
				set src in oview(1)
				set hidden=1
				if(usr.CurrentMission=="(E)Pick-Up The Trash In the Water"&&src.icon_state=="Trash")
					usr.Trash_Pickup++;usr<<"You picked up the Trash! ([usr.Trash_Pickup]/10)"
					src.icon_state=""
					spawn(600)
						src.icon_state="Trash";src.pixel_x=rand(1,24);src.pixel_y=rand(1,24)
				else
					if(src.icon_state=="Trash")
						usr<<"Disgusting! Who'd leave Garbage here?";return
	Poster
		icon='Icons/Map/Turfs/Cityscape.dmi'
		icon_state="Poster"
		layer=4
		var
			PosterGuy
		verb
			Command()
				set src in oview(1)
				set hidden=1
				if(usr.CurrentMission!="(E)Poster Retrieve"||src.PosterGuy!=usr)
					usr<<"What a pretty poster!";return
				usr<<"This is the one you gotta rip off! Let's go!"
				usr.RewardMission()
				usr<<"<font face=verdana>You ripped off the [src]"
				del(src)
	Farmer_Stuff
		icon='Icons/Map/Turfs/Landscape.dmi'
		Planting
			icon_state="Planted1"
			verb
				Command()
					set src in oview(1)
					set hidden=1
					if(src.icon_state=="Planted1"||src.icon_state=="Planted2"||src.icon_state=="Planted3")
						usr.Planted++
						if(usr.CurrentMission=="(D)Help The Takuto Family's Farm")
							usr<<"You water the soil! {[usr.Planted]/10}"
						else
							usr<<"You water the soil!"
						if(src.icon_state=="Planted1")
							src.icon_state="DPlanted1"
							spawn(60)
								src.icon_state="Planted1"
						if(src.icon_state=="Planted2")
							src.icon_state="DPlanted2"
							spawn(60)
								src.icon_state="Planted2"
						if(src.icon_state=="Planted3")
							src.icon_state="DPlanted3"
							spawn(60)
								src.icon_state="Planted3"
						usr<<sound('SFX/WaterPour.wav',0)
					else
						usr<<"This soil already seems watered...";return
		Clothing_Line
			density=1
			icon_state="Line"
			verb
				Command()
					set src in oview(1)
					set hidden=1
					if(src.icon_state=="Line1")
						usr.Clothing_Hanged++
						if(usr.CurrentMission=="(D)Help The Takuto Family's Farm")
							usr<<"You hang the Wet Clothes up to dry! {[usr.Clothing_Hanged]/10}"
						else
							usr<<"You hang the Wet Clothes up to dry!"
						src.icon_state=pick("Line1Clothing","Line1Clothing1","Line1Clothing2")
						spawn(600)
							src.icon_state="Line1"
					else
						return
		Uncut_Wood
			density=1
			icon_state="Uncut Wood"
			verb
				Command()
					set src in oview(1)
					set hidden=1
					if(src.icon_state=="Uncut Wood")
						usr.Wood_Cut++
						if(usr.CurrentMission=="(D)Help The Takuto Family's Farm")
							usr<<"You cut the wood using the Axe! {[usr.Wood_Cut]/10}"
						else
							usr<<"You cut the wood using the Axe!"
						var/ranr=rand(1,3)
						if(ranr==1)
							usr.Left_Hand_Attack()
						if(ranr==2)
							usr.Right_Hand_Attack()
						else
							usr.Kick()
						src.icon_state="Uncut Wood3"
						spawn(600)
							src.icon_state="Uncut Wood"
						usr<<sound('SFX/WoodBreak.wav',0)
					else
						return
		Logs
			density=1
			icon_state="Logsz"
			verb
				Command()
					set src in oview(1)
					set hidden=1
					if(src.icon_state=="Logsz"||src.icon_state=="Messy Logs")
						usr.Log_Rearrange++
						if(usr.CurrentMission=="(D)Help The Takuto Family's Farm")
							usr<<"You rearrange the Logs to be neater! {[usr.Log_Rearrange]/10}"
						else
							usr<<"You rearrange the Logs to be neater!"
						var/ranr=rand(1,2)
						if(ranr==1)
							usr.Left_Hand_Attack()
						else
							usr.Right_Hand_Attack()
						src.icon_state="Nice Logs"
						spawn(600)
							src.icon_state=pick("Logsz","Messy Logs")
						usr<<sound('SFX/WoodFix.wav',0)
					else
						return



obj/Villages
	War_Mission_Papers
		icon='Icons/Map/Turfs/Interior.dmi'
		icon_state="Papers"
		var
			Village=""
		verb/Command()
			set src in oview(1)
			set name="Command"
			set hidden=1
			if(usr.alreadytalkingtohim)
				return
			if(usr.Village!=src.Village)
				usr<<"...You're not in this village.";return
			if(usr.rank=="Academy Student")
				usr<<"You must be atleast a Genin to do a any missions.";return
			else
				var/list/Choices=list("")
				usr.alreadytalkingtohim=1
				Choices+="(B)Take Over A Village Communication Tower"
				Choices+="(A)Retrieve The Hidden Ninja Scroll"
				var/AX=input("What mission would you like information on?") in Choices + list("Cancel")
				if(AX=="(B)Take Over A Village Communication Tower")
					usr<<"<b>(B)Take Over A Village Communication Tower:</b></br>Although you may not know it the Village Communication Tower is how our Ninja are able to communicate through holding our Headbands. \
					We need you to try to get as many Communications for us! To take over a Tower, you'd have to have an understanding of Chakra Control and a Feel with Chakra. Just by placing your hands on it and \
					wearing your Headband! It should be fairly easy, but look out for enemy ninja!</br>\
					<b>Passive Reward: 20</b>"
				if(AX=="(A)Retrieve The Hidden Ninja Scroll")
					usr<<"<b>(A)Retrieve The Hidden Ninja Scroll:</b></br>Inside the scroll is a powerful insignia that gives the Village an infinite amount of Energy to be used! Please retrieve it and bring it back to the\
					Village and place it on the Pedestal! Each Village fights for it.</br><b>Scroll's Location: [ScrollIsIn]</b></br>\
					<b>Passive Reward: 20</b>"
				if(AX=="Cancel")
					usr.alreadytalkingtohim=0
					return
				usr.alreadytalkingtohim=0
	Mission_Papers
		icon='Icons/Map/Turfs/Interior.dmi'
		icon_state="Papers"
		var
			Village=""
		verb/Command()
			set src in oview(1)
			set name="Command"
			set hidden=1
			if(usr.Village!=src.Village)
				usr<<"...You're not in this village.";return
			if(usr.rank=="Academy Student")
				usr<<"You must be atleast a Genin to do a any missions.";return
			if(usr.CurrentMission!=""||usr.alreadytalkingtohim)
				return
			else
				usr.alreadytalkingtohim=1
				var/list/Choices=list("")
				Choices+="(E)Jog Walk";Choices+="(E)Poster Retrieve"
				if(usr.Village=="Leaf"||usr.Village=="Sound")
					Choices+="(E)Pick-Up The Trash In the Water"
				if(usr.blevel=="D"||usr.blevel=="C"||usr.blevel=="B"||usr.blevel=="A"||usr.blevel=="S")
					Choices+="(D)Find The Hidden Scroll"
					Choices+="(D)Jog Walk Lv.2";Choices+="(D)Jog Walk Lv.3"
					Choices+="(D)Find The Hidden Scroll Lv.2"
					if(usr.Village=="Leaf")
						Choices+="(D)Help The Takuto Family's Farm"
				if(usr.blevel=="C"||usr.blevel=="B"||usr.blevel=="A"||usr.blevel=="S")
					if(usr.Village=="Leaf"||usr.Village=="Rock")
						Choices+="(C)Kill The Mountain Tiger"
					Choices+="(C)Kill A Wolf";Choices+="(C)Find The Wolf Mane"
					Choices+="(C)Kill A Fierce Wolf";Choices+="(C)Find The Dark Wolf Mane"
				if(usr.rank=="Chuunin")
					Choices+="(B)Apply For Special Jounin"
				if(usr.blevel=="B"||usr.blevel=="A"||usr.blevel=="S")
					Choices+="(B)Find The Hidden Scroll Lv.3"
				//	Choices+="Kill A Wolf"
				if(usr.blevel=="A"||usr.blevel=="S")
					Choices+="(A)Jog Walk Lv.4"
					Choices+="(A)Find The Hidden Scroll Lv.4"
				var/MissionDescription=""
				var/Award=0;var/Award2=0;var/Award3=0//Default for NP/Award3
				var/TimeLimit=300//Default
				var/AX=input("What mission would you like to choose?") in Choices + list("Cancel")
				if(AX=="Cancel")
					usr.alreadytalkingtohim=0
					return
				if(AX=="(C)Kill A Wolf"||AX=="(C)Find The Wolf Mane"||AX=="(C)Kill A Fierce Wolf"||AX=="(C)Find The Dark Wolf Mane"||AX=="(C)Kill The Mountain Tiger")
					usr<<"Mission currently unavailable!";usr.alreadytalkingtohim=0;return
//E Rank Missions
				if(AX=="(E)Jog Walk")
					MissionDescription="Ninja Health weekly would like you to go on a self-training excercise! To promote waste of calories, and of course, healthy exercise skills; we ask you to make a quick jog! All we need is for you to run at maximum speed for 1000 steps? Not so bad right?"
					Award=1500;Award2=1
				if(AX=="(E)Poster Retrieve")
					MissionDescription="Hey, you! If you're reading this, we have a really simple mission for you! We left our Posters on the wall, could you retrieve it for us?"
					Award=1000;Award2=1
				if(AX=="(E)Pick-Up The Trash In the Water")
					MissionDescription="Trash is always left constantly in the Village Water, and it's annoying! Somebody needs to go there and pick them up, just clean up 10 pieces of garbage for us! Thank you!"
					Award=1000;Award2=1
//D Rank Missions
				if(AX=="(D)Jog Walk Lv.2")
					MissionDescription="Ninja Health weekly would like you to go on a self-training excercise! To promote waste of calories, and of course, healthy exercise skills; we ask you to make a quick jog! All we need is for you to run at maximum speed for 2000 steps? It's not mandatory!"
					Award=8500;Award2=3
				if(AX=="(D)Jog Walk Lv.3")
					MissionDescription="Ninja Health weekly would like you to go on a self-training excercise! To promote waste of calories, and of course, healthy exercise skills; we ask you to make a quick jog! All we need is for you to run at maximum speed for 4000 steps? You don't have to do this!!"
					Award=10000;Award2=5
					TimeLimit=600
				if(AX=="(D)Find The Hidden Scroll")
					MissionDescription="Ninja Training Exercise! There's a Hidden Scroll in the Village with your name on it, try and find it! It can be anywhere, but it's part of your duty to get it!"
					Award=5000;Award2=2
				if(AX=="(D)Find The Hidden Scroll Lv.2")
					MissionDescription="Ninja Training Exercise! Let's see you find the Hidden Scroll, but this time you're working with a clock! Good luck!"
					TimeLimit=100;Award=7500;Award2=3

				if(AX=="(D)Help The Takuto Family's Farm")
					MissionDescription="The Takuto Family Farm is a regular to the Leaf Village as it provides us with proper resources that we sell to the village. Help them out with whatever they need help with, just head down South towards the Farm and ask nicely what you should be doing!"
					TimeLimit=1800;Award=7500;Award2=5
//B Rank Mission
				if(AX=="(B)Find The Hidden Scroll Lv.3")
					MissionDescription="Ninja Training Exercise! There's a Hidden Ninja Scroll in the enemy Village! Think you can rush in and get it in time and come back? You have approximately 30 minutes! So get to it!"
					TimeLimit=1800
					Award=25000;Award2=15
//A Rank Mission
				if(AX=="(A)Jog Walk Lv.4")
					MissionDescription="We need you to run 1,000,000 steps! If you do this, God Bless your Soul you crazy ****."
					Award=250000;Award2=25;Award3=0.25
					TimeLimit=1800
				if(AX=="(A)Find The Hidden Scroll Lv.4")
					MissionDescription="Ninja Training Exercise! There's a Hidden Ninja Scroll somewhere in the world! You have all day to find it!!! All we can do is give you the coordinates, but we can't give you the map? Do you accept this horribly unfair challenge?"
					TimeLimit=86400
					Award=250000;Award2=40;Award3=0.25
				if(AX=="(B)Apply For Special Jounin")
					usr<<"You send in your application to apply to become Special Jounin. Wait a little bit for their response from the higher ups."
					var/Point=0

					var/Count=0
					for(var/obj/Passives/A in usr.Passives)
						Count++
						if(A.Mastery>49)
							Point++
						if(A.Mastery>79)
							Point++
						if(A.Mastery>99)
							Point++

						if(Count>29)
							Point++
						if(Count>39)
							Point++
						if(Count>49)
							Point++
						if(Count>59)
							Point++
					if(Count<30)
						Point--

					if(usr.Level<20)
						Point--
					if(usr.Level>19)
						Point++
					if(usr.Level>29)
						Point++
					if(usr.Level>39)
						Point++
					if(usr.Level>49)
						Point++
					if(usr.Level>59)
						Point++

					if(usr.blevel=="D")
						Point--
					if(usr.blevel=="B")
						Point++
					if(usr.blevel=="A")
						Point+=2
					if(usr.blevel=="S")
						Point+=3

					var/MissionPassed=usr.dmission+usr.cmission+usr.bmission+usr.amission+usr.smission
					if(MissionPassed<30)
						Point--
					if(MissionPassed>29)
						Point++
					if(MissionPassed>39)
						Point++
					if(MissionPassed>49)
						Point++
					if(MissionPassed>59)
						Point++

					var/ARARA=usr.kills-usr.deaths
					if(ARARA<0)
						Point--
					if(ARARA<10)
						Point--
					if(ARARA<20)
						Point--
					if(ARARA>19)
						Point++
					if(ARARA>29)
						Point++
					if(ARARA>39)
						Point++
					if(ARARA>49)
						Point++

					sleep(100)
					if(usr.Village==src.Village)
						usr<<"You've scored a [Point]/23 on the examination."
						if(Point>18)
							usr<<"You have passed and been promoted to a Special Jounin! You've been granted 1 Moon Token, along with 25,000 Ryo and your Passive Points maxed out."
							usr.rank="Special Jounin";usr.NP+=1;usr.PassivePoints+=40;usr.Ryo+=25000
						else
							usr<<"You have failed the Special Jounin examination. Maybe try again in the future?"

					usr.alreadytalkingtohim=0;return

				usr<<"<b><font face=verdana>[MissionDescription]"
				usr<<"<b><font face=verdana>Award: </br>[Award] Ryo.</br>[Award2] Passive Points."
				if(Award3>0)
					src<<"<b><font face=verdana>[Award3] NP."
				switch(input(usr,"Would you like to take this mission?","Mission") in list("Yes","No"))
					if("Yes")
						usr.GiveMission(AX,TimeLimit,Award,Award2,Award3)
				usr.alreadytalkingtohim=0

mob/proc/GiveMission(MissionName,TimeLimit,Award,Award2,Award3,MissionDescription)
	if(MissionName=="(E)Jog Walk"||MissionName=="(D)Jog Walk Lv.2"||MissionName=="(D)Jog Walk Lv.3"||MissionName=="(A)Jog Walk Lv.4")
		src.NumberOfSteps=0
	if(MissionName=="(E)Poster Retrieve")
		var/obj/MissionStuff/Poster/A=new();A.PosterGuy=src
		if(src.Village=="Leaf")
			A.loc=locate(rand(50,54),43,44)
		if(src.Village=="Sound")
			A.loc=locate(rand(30,32),63,5)
		if(src.Village=="Rain")
			if(prob(50))
				A.loc=locate(rand(32,34),29,10)
			else
				A.loc=locate(rand(37,39),29,10)
		src<<"<b><font face=verdana>The Poster is located at [A.x],[A.y]!"
	if(MissionName=="(D)Find The Hidden Scroll"||MissionName=="(D)Find The Hidden Scroll Lv.2"||MissionName=="(B)Find The Hidden Scroll Lv.3"||MissionName=="(A)Find The Hidden Scroll Lv.4")
		var/obj/MissionStuff/Hidden_Scroll/A=new()
		NewLoc
		var/X=rand(1,100);var/Y=rand(1,100);var/Z
		if(src.Village=="Leaf"){Z=44}
		if(src.Village=="Rock"){Z=41}
		if(src.Village=="Rain"){Z=10}
		if(src.Village=="Sound"){Z=5}
		var/specificlocation=locate(X,Y,Z)
		for(var/turf/T in range(0,specificlocation))
			if(T.density)
				goto NewLoc
		for(var/turf/Landscape/Volcano_Terrain/Lava/T in range(0,specificlocation))
			if(T.density)
				goto NewLoc
		A.loc=specificlocation;A.Owner=src
		if(A.loc==null)
			goto NewLoc
		src<<"<b><font face=verdana>The Scroll is located at [A.x],[A.y]!"
	if(MissionName=="(D)Help The Takuto Family's Farm")
		src.Planted=0;src.Wood_Cut=0;src.Clothing_Hanged=0;src.Log_Rearrange=0
	src.CurrentMission=MissionName;src.TimeLimit=TimeLimit
	src<<"Be sure to check your Mission Tab for any more info!"
//	if(src.guild_member)
//		for(var/mob/M in world)
//			if(M.guild_name==src.guild_name)
//				if(M!=src)
//					M.AlertSquadMatesofMission(src)

mob/NPC
	Generic_Talkers
		Mission_Guys
			Farmers
				rank="Farmer"
				Joe
					Gender="Male"
					name="Takuto, Joe(NPC)"
					Command()
						set src in oview(1)
						set name="Command"
						set hidden=1
						if(usr.alreadytalkingtohim)
							return
						usr.alreadytalkingtohim=1
						if(usr.CurrentMission=="(D)Help The Takuto Family's Farm")
							if(usr.Planted>9&&usr.Wood_Cut>9&&usr.Clothing_Hanged>9&&usr.Log_Rearrange>9)
								usr<<"Thanks partner! It's been a great help!"
								usr.RewardMission()
							else
								usr<<"Hey there partner! You must be the Ninja sent here to help with the Farm work! Oh golly gee, how I doo love my Leaf Village ninjas, helping out in crisis! Come back to me and I'll give you the payment, all we need from you is to Water 10 of them seeds, Cut 10 logs of Wood, Hang 10 Clothes to Dry and Fix up 10 logs! Sounds easy, right partner? Hop to it!"
						else
							usr<<"Well howdy doo, partner!"
						usr.alreadytalkingtohim=0

mob/proc/RewardMission()
	if(src.CurrentMission=="")
		return
	src<<"Congratulations! Here's your reward!"
	var/PassiveReward=0
	var/NinjaPointReward=0
	var/MoneyGain=0
	var/MissionRankZ="D"
	if(findtext(src.CurrentMission,"(E)",1,0))
		MissionRankZ="E"
	if(findtext(src.CurrentMission,"(D)",1,0))
		MissionRankZ="D"
	if(findtext(src.CurrentMission,"(C)",1,0))
		MissionRankZ="C"
	if(findtext(src.CurrentMission,"(B)",1,0))
		MissionRankZ="B"
	if(findtext(src.CurrentMission,"(A)",1,0))
		MissionRankZ="A"
	if(findtext(src.CurrentMission,"(S)",1,0))
		MissionRankZ="S"

	if(src.CurrentMission=="(E)Pick-Up The Trash In the Water")
		MoneyGain=1000
		PassiveReward=2

	if(src.CurrentMission=="(E)Jog Walk")
		src.NumberOfSteps=0
		MoneyGain=1500
		PassiveReward=1
	if(src.CurrentMission=="(E)Poster Retrieve")
		MoneyGain=1000
		PassiveReward=1
	if(src.CurrentMission=="(D)Jog Walk Lv.2")
		src.NumberOfSteps=0
		MoneyGain=8500
		PassiveReward=3
	if(src.CurrentMission=="(D)Jog Walk Lv.3")
		src.NumberOfSteps=0
		MoneyGain=10000
		PassiveReward=5
	if(src.CurrentMission=="(A)Jog Walk Lv.4")
		src.NumberOfSteps=0
		MoneyGain=250000
		PassiveReward=25
		NinjaPointReward=0.25

	if(src.CurrentMission=="(D)Help The Takuto Family's Farm")
		MoneyGain=7500
		PassiveReward=5

	if(src.CurrentMission=="(D)Find The Hidden Scroll")
		MoneyGain=5000
		PassiveReward=2
	if(src.CurrentMission=="(D)Find The Hidden Scroll Lv.2")
		MoneyGain=7500
		PassiveReward=3
	if(src.CurrentMission=="(B)Find The Hidden Scroll Lv.3")
		MoneyGain=25000
		PassiveReward=15
	if(src.CurrentMission=="(A)Find The Hidden Scroll Lv.4")
		MoneyGain=250000
		PassiveReward=40
		NinjaPointReward=0.25


	var/Tax=0
	if(src.Village=="Leaf")
		Tax=MoneyGain*(Leaf_Tax_Rate*0.01);LeafVillagePool+=Tax
	if(src.Village=="Rock")
		Tax=MoneyGain*(Rock_Tax_Rate*0.01);RockVillagePool+=Tax
	if(src.Village=="Rain")
		Tax=MoneyGain*(Rain_Tax_Rate*0.01);RainVillagePool+=Tax
	if(src.Village=="Sound")
		Tax=MoneyGain*(Sound_Tax_Rate*0.01);SoundVillagePool+=Tax
	if(Tax<0) world<<"Error, Error! [Village]'s tax is set to an incorrect number!";Tax=0
	MoneyGain-=Tax
	src<<"The Village has Taxed you [Tax] Ryo. Your reward is [MoneyGain]!"
	src<<"You've also earned [PassiveReward] Passive Points!"
	if(NinjaPointReward>0)
		src<<"Lucky you got [NinjaPointReward] Moon Tokens! No way?"
	src.PassivePoints+=PassiveReward;src.Ryo+=MoneyGain;src.NP+=NinjaPointReward

	if(MissionRankZ=="S")
		src.smission+=1;src.VMorale+=3;src<<"Your Village Morale went up by 3!"
	if(MissionRankZ=="A")
		src.amission+=1;src.VMorale+=2.5;src<<"Your Village Morale went up by 2.5!"
	if(MissionRankZ=="B")
		src.bmission+=1;src.VMorale+=2;src<<"Your Village Morale went up by 2!"
	if(MissionRankZ=="C")
		src.cmission+=1;src.VMorale+=1.5;src<<"Your Village Morale went up by 1.5!"
	if(MissionRankZ=="D")
		src.dmission+=1;src.VMorale+=1;src<<"Your Village Morale went up by 1!"
	if(MissionRankZ=="E")
		src.emission+=1;src.VMorale+=0.5;src<<"Your Village Morale went up by 0.5!"

	src.CurrentMission=""

	SaveVillageStuff()
