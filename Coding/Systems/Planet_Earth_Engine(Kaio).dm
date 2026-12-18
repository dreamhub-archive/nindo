var/TimeBetweenShift=18000//18000//Default 30 minutes

proc
	SaveDay()
		var/savefile/F = new("World Save Files/Time.sav")

		F["Season"]<<Season
		F["Month"]<<Month
		F["Day"]<<Day
		F["Year"]<<Year
		F["TimeOfDay"]<<TimeOfDay

	LoadDay()
		var/savefile/F = new("World Save Files/Time.sav")
		if(F)
			F["Season"]>>Season
			F["Month"]>>Month
			F["Day"]>>Day
			F["Year"]>>Year
			F["TimeOfDay"]>>TimeOfDay
/*
The Planet Earth Engine works by giving the game itself a calender of time.
The Calender is a simple one but I guess it can effected in your own way,
But it allows the game to have Seasons.

It starts off at Year 3000. You can set it at any Year pending on the storyline
if you're still doing that.
This should all be savable.
*/

var
	Season="Winter"

	Month=10
	Day=1
	Year=3000

	TimeOfDay="Morning"

/*There's 5 Phases. Morning, Day, Afternoon, Evening and Night. Repeat.
After all Phases are done, the Day is increased. So everytime it becomes
Morning.

Did not include leap years and all the complicated Calender specifics...
Just made everything equal. Ex. 3 Months in a Season.*/

proc
	ChangeTimeOfDay()
		if(TimeOfDay=="Evening")
			TimeOfDay="Night"
		else if(TimeOfDay=="Night")
			TimeOfDay="Morning"
			Adjust_Date()
		else if(TimeOfDay=="Morning")
			TimeOfDay="Day"
		else if(TimeOfDay=="Day")
			TimeOfDay="Afternoon"
		else if(TimeOfDay=="Afternoon")
			TimeOfDay="Evening"
		SaveDay()
		spawn(TimeBetweenShift)
			ChangeTimeOfDay()
proc
	Adjust_Date()
		Day+=1
		if(Month==2&&Day>28)
			Month+=1
			Day=1
		if(Month==4&&Day>30||Month==6&&Day>30||Month==9&&Day>30||Month==11&&Day>30)
			Month+=1
			Day=1
		else
			if(Day>31)
				Month+=1
				Day=1

		if(Month>12)
			Year+=1
			Month=1
			Day=1
			Season="Spring"

		if(Month>3)
			Season="Summer"
			for(var/obj/Landscape/Trees/A in world)
				if(A.SeasonChangeable)
					A.Change_Season()
		if(Month>6)
			Season="Fall"
			for(var/obj/Landscape/Trees/A in world)
				if(A.SeasonChangeable)
					A.Change_Season()
		if(Month>9)
			Season="Winter"
			for(var/obj/Landscape/Trees/A in world)
				if(A.SeasonChangeable)
					A.Change_Season()

		if(Day==7||Day==14||Day==21||Day==28)
			LeafWinningNumber=rand(0,999999)
			RockWinningNumber=rand(0,999999)
			SoundWinningNumber=rand(0,999999)
			RainWinningNumber=rand(0,999999)
		if(Day==10||Day==20||Day==30)
			Chuunin_Exam_Start()
/*There's also a Weather System.*/
var
	Rain
	Rain2
	Rain3
	Rain4
	Lightning
	Lightning2
	Mist
	SecondMist=21
/*
What this works is that every hour is sets up a randomfier.
Between 1-50 it'll place whichever type of Weather on that map.
Thus Weather is not controlled. Lol. Just random, but no one will notice.
You can increase the Randomfier also.

Also, this works easily with the Check proc because the Check proc actually
Checks to see which maps can't have these effects on(indoor maps.)
*/

world/proc
	Change_Weather(lolwut)
		var/ProbabilityOfRain=50
		if(Season=="Summer")
			ProbabilityOfRain=1
		//This sets the Probability of assured Rain.
		Rain=0
		Rain2=0
		Rain3=0
		Rain4=0
		Lightning=0
		Mist=0
		Lightning2=0
		SecondMist=21 //Mystic Forest
		if(prob(ProbabilityOfRain))
			Rain=rand(1,30)
			if(prob(50)) Rain=10//Set this to the map of Rain Village.
			Rain2=rand(1,50)
			if(prob(50)) Rain2=10//Set this to the map of Rain Village.
			Rain3=rand(1,50)
			if(prob(50)) Rain3=10//Set this to the map of Rain Village.
			Rain4=rand(1,50)
			if(prob(50)) Rain4=10//Set this to the map of Rain Village.
			if(prob(25))
				Mist=pick(Rain,Rain2,Rain3,Rain4)
				//Chance toh ave mist, chance to not have Mist.
				//Probability low and can only happen when it Rains.
			if(prob(5))
				SecondMist=pick(Rain,Rain2,Rain3,Rain4)
			if(lolwut)
				Rain=44
			if(Season=="Winter")
				var/obj/A=new();A.loc=locate(50,50,Rain)
				var/obj/AA=new();AA.loc=locate(50,50,Rain2)
				var/obj/AAA=new();AAA.loc=locate(50,50,Rain3)
				var/obj/AAAA=new();AAAA.loc=locate(50,50,Rain4)
				spawn()
					for(var/obj/Landscape/Trees/Pine_Tree/T in oview(50,A))
						if(T.icon=='Tree8.dmi')
							T.icon_state="WinterTree2"
					for(var/turf/Landscape/T in oview(50,A))
						if(T.icon=='Landscape.dmi')
							T.icon='LandscapeSnow.dmi'
							spawn(36000)
								if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
									if(T.icon=='LandscapeSnow.dmi')
										T.icon='Landscape.dmi'
						if(T.icon=='LandscapeSnow.dmi')
							T.icon='LandscapeSnow2.dmi'
							spawn(36000)
								if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
									if(T.icon=='LandscapeSnow2.dmi')
										T.icon='LandscapeSnow.dmi'
										spawn(36000)
											if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
												T.icon='Landscape.dmi'
						sleep(1)
					for(var/turf/Landscape/T in oview(50,A))
						if(T.icon=='Landscape.dmi')
							T.icon='LandscapeSnow.dmi'
							spawn(36000)
								if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
									if(T.icon=='LandscapeSnow.dmi')
										T.icon='Landscape.dmi'
						if(T.icon=='LandscapeSnow.dmi')
							T.icon='LandscapeSnow2.dmi'
							spawn(36000)
								if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
									if(T.icon=='LandscapeSnow2.dmi')
										T.icon='LandscapeSnow.dmi'
										spawn(36000)
											if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
												T.icon='Landscape.dmi'
						sleep(1)
					for(var/turf/Landscape/T in oview(50,A))
						if(T.icon=='Landscape.dmi')
							T.icon='LandscapeSnow.dmi'
							spawn(36000)
								if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
									if(T.icon=='LandscapeSnow.dmi')
										T.icon='Landscape.dmi'
						if(T.icon=='LandscapeSnow.dmi')
							T.icon='LandscapeSnow2.dmi'
							spawn(36000)
								if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
									if(T.icon=='LandscapeSnow2.dmi')
										T.icon='LandscapeSnow.dmi'
										spawn(36000)
											if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
												T.icon='Landscape.dmi'
						sleep(1)
					for(var/turf/Landscape/T in oview(50,A))
						if(T.icon=='Landscape.dmi')
							T.icon='LandscapeSnow.dmi'
							spawn(36000)
								if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
									if(T.icon=='LandscapeSnow.dmi')
										T.icon='Landscape.dmi'
						if(T.icon=='LandscapeSnow.dmi')
							T.icon='LandscapeSnow2.dmi'
							spawn(36000)
								if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
									if(T.icon=='LandscapeSnow2.dmi')
										T.icon='LandscapeSnow.dmi'
										spawn(36000)
											if(T.z!=Rain&&T.z!=Rain2&&T.z!=Rain3&&T.z!=Rain4)
												T.icon='Landscape.dmi'
						sleep(1)
					del(A);del(AA);del(AAA);del(AAAA)

		var/ProbabilityOfLightning=50
		//This sets the Probability of assured Lightning.
		if(Season=="Winter")
			ProbabilityOfLightning=1
		if(prob(ProbabilityOfLightning))
			Lightning=rand(1,1+ProbabilityOfLightning)
			if(Lightning<30&&prob(50))
				Lightning=pick(Rain,Rain2,Rain3,Rain4)
			Lightning2=rand(1,1+ProbabilityOfLightning)
			if(Lightning2<30&&prob(50))
				Lightning=pick(Rain,Rain2,Rain3,Rain4)
		spawn(rand(18000,36000))
			Change_Weather()
			//Resets this every 30 minutes to one hour



obj/ScreenStuff
	mouse_opacity=0
	Diving
		icon='Icons/HUD/Weather.dmi'
		screen_loc="1,1 to 19,19"
		layer=MOB_LAYER+10
		icon_state="Water"
		mouse_opacity=1
	TimeOfDay
		icon='Icons/HUD/Weather.dmi'
		screen_loc="1,1 to 19,19"
		layer=MOB_LAYER+10
		Morning
			icon_state="Morning"
		Afternoon
			icon_state="Afternoon"
		Evening
			icon_state="Night"
		Night
			icon_state="DarkNight"
	Weather
		icon='Icons/HUD/Weather.dmi'
		screen_loc="1,1 to 19,19"
		layer=MOB_LAYER+10
		Rain
			icon_state="Rain"
		Snow
			icon_state="Snow"
		Lightning
			icon_state="Lightning"
		Mist
			icon='WeatherFog.png'
			screen_loc="1,1"
			mouse_opacity=1
		Mist2
			icon='WeatherFog.png'
			screen_loc="1,1"
			mouse_opacity=0