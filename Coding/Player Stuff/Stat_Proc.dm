
mob/proc
	LevelUp()
		src<<"You've leveled up, maxing your passive points at 40!"
		src.PassivePoints+=40
		src.EXP=0
		/*
		var/Rate=2/src.Level
		Rate=Rate+1
		*/
		var/Rate=2
		if(Level>2)
			Rate=1.9
		if(Level>3)
			Rate=1.8
		if(Level==5)
			Rate=1

		if(Level>8)
			Rate=1.7

		if(Level==10)
			Rate=1

		if(Level>11)
			Rate=1.6
		if(Level>13)
			Rate=1.5

		if(Level==15)
			Rate=1

		if(Level>17)
			Rate=1.4
		if(Level==20)
			Rate=1

		if(Level>20)
			Rate=1.3
		if(Level>23)
			Rate=1.2

		if(Level==20)
			Rate=1

		if(Level>26)
			Rate=1.1
		if(Level>29)
			Rate=1.09
		if(Level==30)
			Rate=1

		if(Level>32)
			Rate=1.08
		if(Level==35)
			Rate=1
		if(Level>35)
			Rate=1.07
		if(Level>38)
			Rate=1.06
		if(Level>41)
			Rate=1.05
		if(Level>44)
			Rate=1.04
		if(Level>47)
			Rate=1.03
		if(Level>50)
			Rate=1.02
		if(Level>53)
			Rate=1.01
		src.Max_EXP=src.Max_EXP*Rate
		src.Level+=1
		if(src.Level==20)
			src<<"Your Maximum Passives Limit has increased to 50."
			src.PassiveLimit=50
			src.Reached50=0
		if(src.Level==30)
			src<<"Your Maximum Passives Limit has increased to 60."
			src.PassiveLimit=60
			src.Reached50=0
		if(src.Level==40)
			src<<"Your Maximum Passives Limit has increased to 70."
			src.PassiveLimit=70
			src.Reached50=0
mob/var/PassiveBank=0
mob
	Stat()
		sleep(1)
		if(src.Vitality<1)
			src.Vitality=0

		if(!src.client)
			return
		if(src.Diving)
			src<<sound('SFX/Underwater.wav',0,0,0,500)
		if(src.PlayerAlreadyLoggedIn)
			statpanel("Info")
			if(src.StruggleAgainstDeath>0)
				stat("Struggle: [((src.Struggle)/(src.StruggleAgainstDeath))*100]%")
			if(src.GateIn!=""&&src.GateIn!=null)
				src.Sprinting=1
			stat("-------------------{[usr]}-------------------")
			var/WhatMonthItIs="January"
			if(src.MonthBorn==2) WhatMonthItIs="February"
			if(src.MonthBorn==3) WhatMonthItIs="March"
			if(src.MonthBorn==4) WhatMonthItIs="April"
			if(src.MonthBorn==5) WhatMonthItIs="May"
			if(src.MonthBorn==6) WhatMonthItIs="June"
			if(src.MonthBorn==7) WhatMonthItIs="July"
			if(src.MonthBorn==8) WhatMonthItIs="August"
			if(src.MonthBorn==9) WhatMonthItIs="September"
			if(src.MonthBorn==10) WhatMonthItIs="October"
			if(src.MonthBorn==11) WhatMonthItIs="November"
			if(src.MonthBorn==12) WhatMonthItIs="December"

			stat("Birthday: [WhatMonthItIs] [DateBorn], [YearBorn]")
			var/Age=(Year-YearBorn)
			if(MonthBorn<Month)
				Age-=1
			else if(MonthBorn==Month)
				if(DateBorn<Day)
					Age-=1
			stat("Age: [Age]")
			if(src.Clockworks)
				stat("Physical Age: [Age]")
			if(src.Village!="Missing")
				stat("Village: [Village]")
				stat("Village Morale: [VMorale]")
			if(src.Clan!="Basic")
				stat("Clan: [Clan]")
			stat("Rank: [rank]")
			stat("Class: [blevel]")
			stat("Bounty: [y2k_Uncondense_Num(bounty)]")
//			stat("Weight: [y2k_Uncondense_Num(ItemWeight)]")
			stat("-------------------{Vitals}-------------------")
			stat("Vitality: [(Vitality/Max_Vitality)*100]%")
			stat("- Bones: [(Bone/Max_Bone)*100]%")
			stat("- Blood: [(Blood/Max_Blood)*100]%")
			stat("- Organs: [(Organ/Max_Organ)*100]%")
			stat("")
			stat("Stamina: [(Stamina/Max_Stamina)*100]%")
			if(src.Calorie_Counter)
				stat("- Calories: [calories]")
			stat("")
			stat("Chakra: [(Chakra/Max_Chakra)*100]%")
			stat("Chakra Reservoir: [(ChakraResevoir/MaxChakraResevoir)*100]%")
			if(src.Vitality<=0)
				if(!src.knockedout)
					src.Death(src)
			if(src.InGenjutsu=="Kiga")
				stat("Hunger: 100%")
			else
				stat("Hunger: [hunger]%")
			if(src.InGenjutsu=="Nodono Kawaki")
				stat("Thirst: 100%")
			else
				stat("Thirst: [thirst]%")

			var/A=src.Max_Physique+src.Max_Capacity+src.Max_Control
			if(A<1) A=1
			var/tt=(src.Physique/A)*10
			var/nn=(src.Capacity/A)*10
			var/gg=(src.Control/A)*10
			stat("-------------------{Stats}-------------------")
			stat("Physique: [tt*10]%")
			stat("Capacity: [nn*10]%")
			stat("Control: [gg*10]%")
//			if(src.JutsuInLearning!="")
/*				stat("----------------{Experience}-----------------")
				stat("Currently Learning: [JutsuInLearning]")
				stat("EXP Until Technique Learnt: [JutsuEXPCost] out of [JutsuMEXPCost]")
				stat("Jutsu Type: [TypeLearning]")
			if(src.JutsuDelay>0)
				stat("How Long Until You Can Learn Another Technique: [JutsuDelay]")*/
			stat("-------------------{Else}--------------------")
			stat("Level: [Level] ([EXP]/[Max_EXP])")
			if(src.EXP>=src.Max_EXP)
				src.LevelUp()
			if(src.PassivePoints>40)
				var/Add=src.PassivePoints
				Add-=40
				src.PassiveBank+=Add
				src.PassivePoints=40
			if(src.PassivePoints<40)
				if(src.PassiveBank>0)
					var/AmountNeeded=40-src.PassivePoints
					if(AmountNeeded>src.PassiveBank)
						src.PassivePoints+=src.PassiveBank
						src.PassiveBank-=src.PassiveBank
					if(AmountNeeded<src.PassiveBank)
						src.PassiveBank-=AmountNeeded
						src.PassivePoints+=AmountNeeded
			stat("Passive Points: [PassivePoints] (Stored Up Passives: [PassiveBank]")
			if(src.Sand_Watch)
				stat("Sand Amount: [Sand_On_Body] Grams")
			if(src.To_The_Queen)
				stat("Destruction Bugs: [Konchuu]")
//			if(src.CanNavigate)
//				stat("Location:X [usr.x] Y [usr.y]")
			stat("Ryo: [y2k_Uncondense_Num(Ryo)]")
			stat("Banked Ryo: [y2k_Uncondense_Num(goldinbank)]")
			if(Sand_On_Body>1000)
				Sprinting=0

			statpanel("Missions")
			if(src.CurrentMission!="")
				stat("-------------------{Info}-------------------")
				stat("Current Mission: [CurrentMission]")
				stat("Time Limit: [TimeLimit]")
				if(findtext(src.CurrentMission,"Jog Walk",1,0))
					stat("Amount of Steps Taken: [NumberOfSteps]")
					if(src.NumberOfSteps>=1000&&src.CurrentMission=="(E)Jog Walk"||src.NumberOfSteps>=2000&&src.CurrentMission=="(D)Jog Walk Lv.2"||src.NumberOfSteps>=4000&&src.CurrentMission=="(D)Jog Walk Lv.3"||src.NumberOfSteps>=1000000&&src.CurrentMission=="(A)Jog Walk Lv.4")
						src.RewardMission()
			stat("-------------------{Mission Stats}-------------------")
			stat("E Missions: [emission]")
			stat("D Missions: [dmission]")
			stat("C Missions: [cmission]")
			stat("B Missions: [bmission]")
			stat("A Missions: [amission]")
			stat("S Missions: [smission]")
			var/MissioNPassed=src.dmission+src.cmission+src.bmission+src.amission+src.smission
			stat("Passed Missions: [MissioNPassed]")
			stat("Failed Missions: [FailedMissions]")
			stat("Success Rate: [MissioNPassed-FailedMissions]")
			var/ARARA=src.kills-src.deaths
			if(src.Village!="Missing")
				ARARA+=(src.dmission*0.1)+(src.cmission*0.2)+(src.bmission*0.4)+(src.amission*0.8)+(src.smission*1.6)
			if(ARARA<0)
				ARARA=0
			stat("Class Level: [y2k_Uncondense_Num(ARARA)]")
			src.Update()