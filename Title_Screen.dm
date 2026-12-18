mob/var/tmp/OpenedInv
mob/var/tmp/OpenedJutsu=0
mob/GainedAfterLogIn/verb
	CheckJutsu()
		set hidden=1
		if(src.OpenedJutsu)
			winset(usr,"Stats_Grid","is-visible=false")
			winset(usr,"Jutsus","is-visible=false")
			src.OpenedJutsu=0
		else
			src.OpenedJutsu=1;src.ReupdateTechniques()
			winset(usr,"Stats_Grid","is-visible=true")
			usr<<output(null,"output2")
			winset(usr,"Jutsus","is-visible=true")


/*
mob/GainedAfterLogIn/verb
	InvWindow()
		set hidden=1
		usr.InvWindowz()
mob/proc/InvWindowz()
	if(!client) return

	if(src.OpenedInv)
		src << output(null,"InventoryStuff_out")
		winset(src,"InventoryStuff","is-visible=false")
	else
//		src << output(prompt,"InventoryStuff_out")
		winset(src,"InventoryStuff","title=\"[title]\"")
		winset(src,"InventoryStuff","is-visible=true")
*/
mob/var/tmp
	Creating=0
	villageselected=0
mob/Login()
	src.ControlClients=list(src.client)
	src.Alpha_Testing_Message()
	var/T=rand(1,4)
	if(T==1)
		src.loc=locate(10,10,1)
	if(T==2)
		src.loc=locate(29,10,1)
	if(T==3)
		src.loc=locate(48,10,1)
	if(T==4)
		src.loc=locate(67,10,1)
	src.invisibility=101
client
	New()
		if(copytext(src.key,1,7) == "Guest-")//if 'Guest-' is found within the first 7 letters of the key, it doesn't let them through
			src<<"Guest logins are currently restricted, please log in under a valid key."
			del(src)//kick them out of the game
		..()

mob/Logout()
	for(var/obj/Jutsu/A in src.JutsuList)
		spawn()
			del(A)
	for(var/mob/A in src.JutsuList)
		if(!A.client)
			spawn()
				del(A)
	for(var/obj/A in src.SusanooList)
		spawn()
			del(A)
	for(var/obj/Jutsu/A in world)
		spawn()
			if(A.Owner==src)
				del(A)
	if(src.HasHiddenScroll)
		world<<"<font color=red size=2><b>[src] logged out while holding the Hidden Ninja Scroll, dropping it."
		for(var/obj/Hidden_Ninja_Scroll/H in src.contents)
			H.loc=src.loc
			H.VillageIn=""
	if(src.InHenge)
		src.overlays=null;src.icon=src.Oicon
		src.overlays+=src.HairBase
		src.overlays+=src.HairBangs
		src.overlays+=src.HairTop
		src.overlays+=src.HairBack
		src.overlays+=usr.Overlays;src.firing=0
		src.name=src.savedname;src.InHenge=0
	sleep(50)
	..()
turf
	Background
		icon='creation screen copy3.png'
		layer=999
	Title_Screen
		icon='Title_Screen.dmi'
		layer=999
		Click()
			if(usr.PlayerAlreadyLoggedIn)
				return
			var/count=0
			for(var/obj/CreationScreen/NewGame/A in usr.client.screen)
				count+=1
			for(var/obj/CreationScreen/LoadGame/B in usr.client.screen)
				count+=1
			for(var/obj/CreationScreen/DelGame/C in usr.client.screen)
				count+=1
			if(count<2)
				usr<<sound('SFX/click1.wav',0)
				usr.client.screen+=new/obj/CreationScreen/NewGame
				usr.client.screen+=new/obj/CreationScreen/LoadGame
				usr.client.screen+=new/obj/CreationScreen/DelGame

turf/CreationScreen
	layer=1001
obj/CreationScreen/NewGame
	icon='Icons/Hud/New.dmi'
	icon_state="1"
	screen_loc="6,6"
	layer=1001
	New()
		..()
		overlays+=/obj/CreationScreen/NewGame/A
		overlays+=/obj/CreationScreen/NewGame/B
	Click()
		var/firstletter=copytext(usr.ckey, 1, 2)
		if(fexists("Saves/[firstletter]/[usr.ckey].sav"))
			usr<<"You have a character on this server. Delete it if you want to create a new character!";return
		else
			if(usr.Creating)
				return 0
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"The game believes you logged in, by that logic you can't create a new character. If you are logging in, please wait patiently for it is loading. Otherwise, relog and try again <b>without pressing the load button.</b>";return
			usr<<sound('SFX/click1.wav',0)
			usr.Creating=1
			usr.loc=locate(10,29,1)
			usr.Frozen=1
			if(usr.client.gender=="male")
				usr.Gender="Male"
			if(usr.client.gender=="female")
				usr.Gender="Female"
			else
				usr.Gender="Male"
			usr<<"Choose your Village. After choosing your Village you will be directed to the Clan screen in which you can go back if you change your mind."
			for(var/obj/CreationScreen/LoadGame/A in usr.client.screen)
				del(A)
			for(var/obj/CreationScreen/DelGame/C in usr.client.screen)
				del(C)
			for(var/obj/CreationScreen/NewGame/B in usr.client.screen)
				del(B)
	A
		layer=1001
		icon_state="2";pixel_x = 32
	B
		layer=1001
		icon_state="3";pixel_x = 64
obj/CreationScreen/LoadGame
	icon='Icons/Hud/Load.dmi'
	icon_state="1"
	screen_loc="10,6"
	layer=1001
	New()
		..()
		overlays+=/obj/CreationScreen/LoadGame/A
		overlays+=/obj/CreationScreen/LoadGame/B
	Click()
		if(usr.PlayerAlreadyLoggedIn)
			for(var/obj/CreationScreen/NewGame/D in usr.client.screen)
				del(D)
			for(var/obj/CreationScreen/DelGame/E in usr.client.screen)
				del(E)
			for(var/obj/CreationScreen/LoadGame/F in usr.client.screen)
				del(F)
		//	usr<<"Loading..."
			return
//		usr<<sound('SFX/click1.wav',0)
	//	usr.LoadPlayer()
		usr.LoadPlayer()
		for(var/obj/CreationScreen/NewGame/A in usr.client.screen)
			del(A)
		for(var/obj/CreationScreen/DelGame/C in usr.client.screen)
			del(C)
		for(var/obj/CreationScreen/LoadGame/B in usr.client.screen)
			del(B)

	A
		layer=1001
		icon_state="2";pixel_x = 32
	B
		layer=1001
		icon_state="3";pixel_x = 64
obj/CreationScreen/DelGame
	icon='Icons/Hud/Del.dmi'
	icon_state="1"
	screen_loc="14,6"
	layer=1001
	New()
		..()
		overlays+=/obj/CreationScreen/DelGame/A
		overlays+=/obj/CreationScreen/DelGame/B
	Click()
		if(usr.PlayerAlreadyLoggedIn)
			usr<<"The game believes your character is logged in, meaning it is probably loading at the time. Please wait, and if nothing happens relog and try again <b>without pressing the load button.</b>";return
		usr<<sound('SFX/click1.wav',0)
		usr.DeleteChar()
	A
		layer=1001
		icon_state="2";pixel_x = 32
	B
		layer=1001
		icon_state="3";pixel_x = 64
obj/CreationScreen/QuitGame
	icon='Icons/Hud/Quit.dmi'
	icon_state="1"
	screen_loc="11,5"
	layer=1001
	New()
		..()
		overlays+=/obj/CreationScreen/QuitGame/A
		overlays+=/obj/CreationScreen/QuitGame/B
	Click()
		usr<<sound('SFX/click1.wav',0)
		usr<<"Bye bye."
		del(src)
	A
		layer=1001
		icon_state="2";pixel_x = 32
	B
		layer=1001
		icon_state="3";pixel_x = 64


mob/proc
	TakeAwayVillVar()
		src.Village=""
		src.BeginningVillage=""
		src.villageselected=1
turf/CreationScreen/Village
	icon='Icons/Hud/VillageSymbol.dmi'
	Leaf
		icon_state="Leaf"
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"Weird, pretty confident you have a character already."
				return
			usr<<"The Leaf Village is a famous Village for its will of fire it incoporates\
			 upon its Villagers. The Leaf's fire grows stronger each second, holding some of the most diverse Clans."
			usr.loc=locate(10,10,2)
			usr.TakeAwayVillVar()
			usr.Village="Leaf"
			usr.BeginningVillage="Leaf"
			usr.villageselected=1
			usr.client.screen+=new/obj/CreationScreen/Clans/Next
			usr.ClanCreate=1
			usr.Frozen=0
			usr.density=0
			spawn(10)
				usr<<"<i><b>You can scroll from Left to Right using the keyboard to select your Clans. The one without any symbol or color is a Non-Clan member.</b></i>"

	Rain
		icon_state="Rain"
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"Weird, pretty confident you have a character already."
				return
			usr<<"The Rain Village is a village off upon the water that\
			 survived the war, taking in the Mist Village. The Rain Village is known \
			 for its powerful ninja holding Kekkai Genkai and their cold-rain attitudes."
			usr.loc=locate(10,30,2)
			usr.TakeAwayVillVar()
			usr.Village="Rain"
			usr.BeginningVillage="Rain"
			usr.villageselected=1
			usr.client.screen+=new/obj/CreationScreen/Clans/Next
			usr.ClanCreate=1
			usr.Frozen=0
			usr.density=0
			spawn(10)
				usr<<"<i><b>You can scroll from Left to Right using the keyboard to select your Clans. The one without any symbol or color is a Non-Clan member.</b></i>"

	Rock
		icon_state="Rock"
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"Weird, pretty confident you have a character already."
				return
			usr<<"The Rock Village is the highest up north village in the game,\
			also being the safest within their great endurance. The ninja there are tough like a rock being very powerful in military and strength.\
			During the war they survived, taking in both Cloud and Sand."
			usr.loc=locate(10,50,2)
			usr.TakeAwayVillVar()
			usr.Village="Rock"
			usr.BeginningVillage="Rock"
			usr.villageselected=1
			usr.client.screen+=new/obj/CreationScreen/Clans/Next
			usr.ClanCreate=1
			usr.Frozen=0
			usr.density=0
			spawn(10)
				usr<<"<i><b>You can scroll from Left to Right using the keyboard to select your Clans. The one without any symbol or color is a Non-Clan member.</b></i>"

	Sound
		icon_state="Sound"
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"Weird, pretty confident you have a character already."
				return
			usr<<"The Sound Village is a powerful and tactical village.\
			The ninja of Sound are very intellectual and the master village of Medical Arts. \
			Experimentation always occurs within Sound."
			usr.loc=locate(10,70,2)
			usr.TakeAwayVillVar()
			usr.Village="Sound"
			usr.BeginningVillage="Sound"
			usr.villageselected=1
			usr.client.screen+=new/obj/CreationScreen/Clans/Next
			usr.ClanCreate=1
			usr.Frozen=0
			usr.density=0
			spawn(10)
				usr<<"<i><b>You can scroll from Left to Right using the keyboard to select your Clans. The one without any symbol or color is a Non-Clan member.</b></i>"

mob/var/tmp/ClanCreate=0
obj/CreationScreen/Clans
	layer=9999
	Next
		icon='Icons/Hud/ClanSymbol.dmi'
		icon_state="Back"
		screen_loc="19,1"
		Click()
			if(usr.PlayerAlreadyLoggedIn)
				return
			usr.loc=locate(10,29,1)
			usr.density=1
			usr.Frozen=1
			for(var/obj/CreationScreen/Clans/Clans_Description/A in usr.client.screen)
				del(A)
			for(var/obj/CreationScreen/Clans/Select_Clan/A in usr.client.screen)
				del(A)
			del(src)
	Clans_Description
		icon='Icons/HUD/ClanDescription.dmi'
		screen_loc="1,1"
		icon_state=""
	Select_Clan
		icon='Icons/Hud/ClanSymbol.dmi'
		icon_state="Yes"
		screen_loc="10,1"
		var
			Clan=""
		Click()
			if(usr.PlayerAlreadyLoggedIn)
				return
			var/Message="Do you want to be apart of the [src.Clan]?"
			if(Clan=="Basic")
				Message="Do you want to belong to no Clan?"
			switch(input(usr,"[Message]", text) in list ("Yes","No"))
				if("Yes")
					usr.Clan=src.Clan
					usr.GoNext()
					usr.ClanCreate=0
turf/CreationScreen/Clans
	icon='Icons/Hud/ClanSelectNew.dmi'
	Basic
		icon_state="Basic"
		var/Selected=0
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"The game assumes you have a character. Post this bug to the forums."
				return
			for(var/obj/CreationScreen/Clans/Clans_Description/A in usr.client.screen)
				del(A)
			for(var/obj/CreationScreen/Clans/Select_Clan/A in usr.client.screen)
				del(A)
			var/obj/CreationScreen/Clans/Select_Clan/A=new();A.Clan=src.icon_state
			var/obj/CreationScreen/Clans/Clans_Description/B=new();B.icon_state=src.icon_state
			usr.client.screen+=A;usr.client.screen+=B

	Leaf
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"The game assumes you have a character. Post this bug to the forums."
				return
			for(var/obj/CreationScreen/Clans/Clans_Description/A in usr.client.screen)
				del(A)
			for(var/obj/CreationScreen/Clans/Select_Clan/A in usr.client.screen)
				del(A)
			var/obj/CreationScreen/Clans/Select_Clan/A=new();A.Clan=src.icon_state
			var/obj/CreationScreen/Clans/Clans_Description/B=new();B.icon_state=src.icon_state
			usr.client.screen+=A;usr.client.screen+=B
		Aburame
			icon_state="Aburame"
		Akimichi
			icon_state="Akimichi"
		Hyuuga
			icon_state="Hyuuga"
		Inuzuka
			icon_state="Inuzuka"
		Kaji
			icon_state="Kaji"
		Kusakin
			icon_state="Kusakin"
		Kurama
			icon_state="Kurama"
		Nara
			icon_state="Nara"
		Yamanaka
			icon_state="Yamanaka"
	Rock
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"The game assumes you have a character. Post this bug to the forums."
				return
			for(var/obj/CreationScreen/Clans/Clans_Description/A in usr.client.screen)
				del(A)
			for(var/obj/CreationScreen/Clans/Select_Clan/A in usr.client.screen)
				del(A)
			var/obj/CreationScreen/Clans/Select_Clan/A=new();A.Clan=src.icon_state
			var/obj/CreationScreen/Clans/Clans_Description/B=new();B.icon_state=src.icon_state
			usr.client.screen+=A;usr.client.screen+=B
		Fuzei
			icon_state="Fuzei"
		Iwazuka
			icon_state="Iwazuka"
		Jinmetsu
			icon_state="Jinmetsu"
		Kamizuru
			icon_state="Kamizuru"
		Kagami
			icon_state="Kagami"
		Kiro
			icon_state="Kiro"
		Sabaku
			icon_state="Sabaku"
		Satou
			icon_state="Satou"
		Shinto
			icon_state="Shinto"
		Yochi
			icon_state="Yochi"
	Rain
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"The game assumes you have a character. Post this bug to the forums."
				return
			for(var/obj/CreationScreen/Clans/Clans_Description/A in usr.client.screen)
				del(A)
			for(var/obj/CreationScreen/Clans/Select_Clan/A in usr.client.screen)
				del(A)
			var/obj/CreationScreen/Clans/Select_Clan/A=new();A.Clan=src.icon_state
			var/obj/CreationScreen/Clans/Clans_Description/B=new();B.icon_state=src.icon_state
			usr.client.screen+=A;usr.client.screen+=B
		Fuuma
			icon_state="Fuuma"
		Gogyou
			icon_state="Gogyou"
		Haku
			icon_state="Shiroi"
		Hoshigaki
			icon_state="Hoshigaki"
		Ketsueki
			icon_state="Ketsueki"
		Kiri
			icon_state="Kiri"
		Kyomou
			icon_state="Kyomou"
		Luna
			icon_state="Luna"
	Sound
		Click()
			usr<<sound('SFX/click1.wav',0)
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"The game assumes you have a character. Post this bug to the forums."
				return
			for(var/obj/CreationScreen/Clans/Clans_Description/A in usr.client.screen)
				del(A)
			for(var/obj/CreationScreen/Clans/Select_Clan/A in usr.client.screen)
				del(A)
			var/obj/CreationScreen/Clans/Select_Clan/A=new();A.Clan=src.icon_state
			var/obj/CreationScreen/Clans/Clans_Description/B=new();B.icon_state=src.icon_state
			usr.client.screen+=A;usr.client.screen+=B
		Kumojin
			icon_state="Kumojin"
		Kaguya
			icon_state="Kaguya"
		Itohara
			icon_state="Itohara"
		Yotsuki
			icon_state="Yotsuki"
		Uchiha
			icon_state="Uchiha"
		Urase
			icon_state="Urase"
mob/proc/Hair_Color_Determine()
	var/list/Hair_Choices=list("")
	Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black"//Higher probability of Black
	Hair_Choices+="Brown";Hair_Choices+="Brown";Hair_Choices+="Brown";Hair_Choices+="Brown"//Same probability of Brown
	Hair_Choices+="Blonde";Hair_Choices+="Blonde"
	Hair_Choices+="Red";Hair_Choices+="Red"

	if(usr.Village=="Leaf")
		Hair_Choices+="Pink";Hair_Choices+="White"
		if(usr.Clan=="Hyuuga")
			//Hyuuga have a small chacne to get Dark Blue Hair, but higher chance of Black hair.
			Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black"
			Hair_Choices+="Dark Blue";Hair_Choices+="Dark Blue";Hair_Choices+="Dark Blue"
		if(usr.Clan=="Yamanaka")
			Hair_Choices+="Blonde";Hair_Choices+="Blonde";Hair_Choices+="Blonde";Hair_Choices+="Blonde";Hair_Choices+="Blonde";Hair_Choices+="Blonde";Hair_Choices+="Blonde"
			Hair_Choices+="Blonde";Hair_Choices+="Blonde"
	if(usr.Village=="Rock")
		Hair_Choices+="White"
		if(usr.Clan=="Sabaku")
			//Sabaku have a higher chance to get Red hair. Along with Brown
			Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red"
			Hair_Choices+="Brown";Hair_Choices+="Brown";Hair_Choices+="Brown";Hair_Choices+="Brown"
	if(usr.Village=="Rain")
		Hair_Choices+="Black";Hair_Choices+="Blue";Hair_Choices+="Purple"
		if(usr.Clan=="Kyomou")
			//Kyomou has the highest chance to get Red hair.
			Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red";Hair_Choices+="Red"
	if(usr.Village=="Sound")
		Hair_Choices+="Pink";Hair_Choices+="White"
		if(usr.Clan=="Yotsuki")
			//Yotsuki have a really high chance of getting White hair.
			Hair_Choices+="White";Hair_Choices+="White";Hair_Choices+="White";Hair_Choices+="White";Hair_Choices+="White";Hair_Choices+="White";Hair_Choices+="White";Hair_Choices+="White";Hair_Choices+="White"
			Hair_Choices+="Blonde";Hair_Choices+="Blonde";Hair_Choices+="Blonde"
		if(usr.Clan=="Uchiha")
			//Uchiha have a really high chance of getting Black or Dark Blue Hair.
			Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black";Hair_Choices+="Black"
			Hair_Choices+="Dark Blue";Hair_Choices+="Dark Blue";Hair_Choices+="Dark Blue";Hair_Choices+="Dark Blue";Hair_Choices+="Dark Blue";Hair_Choices+="Dark Blue";Hair_Choices+="Dark Blue"
	var/Hair_Color=pick(Hair_Choices)
	if(Hair_Color=="Black")
		BHairBaseR=rand(0,10)
		BHairBaseG=rand(0,10)
		BHairBaseB=rand(0,10)
	if(Hair_Color=="Dark Blue")
		BHairBaseR=rand(0,10)
		BHairBaseG=rand(0,10)
		BHairBaseB=rand(15,50)
	if(Hair_Color=="Blue")
		BHairBaseR=rand(0,10)
		BHairBaseG=rand(0,10)
		BHairBaseB=rand(100,150)
	if(Hair_Color=="Purple")
		BHairBaseG=rand(0,10)
		BHairBaseB=rand(100,150)
		BHairBaseR=BHairBaseB-rand(10,25)
	if(Hair_Color=="Brown")
		BHairBaseR=rand(30,50)
		BHairBaseG=rand(1,30)
		BHairBaseB=rand(0,10)
	if(Hair_Color=="Blonde")
		BHairBaseR=rand(130,155)
		BHairBaseG=BHairBaseR
		BHairBaseB=rand(0,10)
	if(Hair_Color=="Red")
		BHairBaseR=rand(0,155)
		BHairBaseG=rand(0,10)
		BHairBaseB=rand(0,10)
	if(Hair_Color=="Pink")
		BHairBaseR=rand(0,155)
		BHairBaseG=rand(0,10)
		BHairBaseB=BHairBaseR-rand(25,75)
	if(Hair_Color=="White")
		BHairBaseR=rand(0,175)
		BHairBaseG=BHairBaseR
		BHairBaseB=BHairBaseR


	BHairTopR=BHairBaseR;BHairTopG=BHairBaseG;BHairTopB=BHairBaseB
	BHairBangsR=BHairBaseR;BHairBangsG=BHairBaseG;BHairBangsB=BHairBaseB
	BHairBackR=BHairBaseR;BHairBackG=BHairBaseG;BHairBackB=BHairBaseB

	HairBaseR=BHairBaseR;HairBaseG=BHairBaseG;HairBaseB=BHairBaseB
	HairBangsR=BHairBangsR;HairBangsG=BHairBangsG;HairBangsB=BHairBangsB
	HairTopR=BHairTopR;HairTopG=BHairTopG;HairTopB=BHairTopB
	HairBackR=BHairBackR;HairBackG=BHairBackG;HairBackB=BHairBackB

mob/proc/GoNext()
	for(var/obj/CreationScreen/Clans/A in usr.client.screen)
		del(A)
	src.density=1
	src<<"By default, your hair color has been chosen based off a Formula for your Village and your Clan. You can change it during the game by getting it dyed, but this is your <b>birth hair color.</b>"
	src.Hair_Color_Determine()


	src.Set_Hairstyle("Base",'BaseHairstyle.dmi');src.dir=SOUTH
	var/R=140;var/G=106;var/B=84
	if(usr.Clan=="Hyuuga")
		usr.EyeR=200;usr.EyeG=200;usr.EyeB=200
	src.BaseR=R;src.BaseG=G;src.BaseB=B;src.FixMyIcon()
	src.ClanCreate=0
	src.loc=locate(10,91,1)
	src.Refresh_example()



turf/CreationScreen
	mouse_opacity=2
	Board
		layer=2
		icon='HudCreate4.png'
		Arrow1
			icon='HUDCreate.dmi'
			ArrowLeft
				icon_state="Arrow1"
				Click()
					usr<<sound('SFX/click1.wav')
					usr.dir=WEST
					usr.Refresh_example()
			ArrowRight
				icon_state="Arrow2"
				Click()
					usr<<sound('SFX/click1.wav')
					usr.dir=EAST
					usr.Refresh_example()
			ArrowUp
				icon_state="Arrow3"
				Click()
					usr<<sound('SFX/click1.wav')
					usr.dir=NORTH
					usr.Refresh_example()
			ArrowDown
				icon_state="Arrow4"
				Click()
					usr<<sound('SFX/click1.wav')
					usr.dir=SOUTH
					usr.Refresh_example()
	GenderChoose
		icon='HUDCreate.dmi'
		Male
			icon_state="Male"
			Click()
			//Gonna set it so only subscribers can change genders.
			//For dicks trying to be a girl when they're a guy.
			//At least they'll have to pay to be a dick.
				usr.Gender="Male"
				usr.FixMyIcon()
		Female
			icon_state="Female"
			Click()
			//Gonna set it so only subscribers can change genders.
			//For dicks trying to be a girl when they're a guy.
			//At least they'll have to pay to be a dick.
				usr.Gender="Female"
				usr.FixMyIcon()
	Voice_Button
		icon='HUDCreate.dmi'
		icon_state="Voice Button"
		Click()
			usr<<sound('SFX/click1.wav')
			var/MaleVoiceLists=list("Rigid Voice","Motivated Voice","Intelligent Voice","Avenger Voice","Aggrivated Voice","Depressed Voice","Weird Voice","Strong Voice","Courageous Voice","Noble Voice","Innocent Voice","Brave Voice","Son Voice","Mute")
			var/FemaleVoiceLists=list("Cheery Voice","Serious Voice","Mature Voice","Tough Voice","Shy Voice","Mute")
			if(usr.Gender=="Male")


				usr.Voice=input("Choose your Voice.","Voice") in MaleVoiceLists
			if(usr.Gender=="Female")
				usr.Voice=input("Choose your Voice.","Voice") in FemaleVoiceLists
		Play
			icon_state="Arrow5"
			Click()
				usr<<sound('SFX/click1.wav')
				for(var/obj/Screener/WhereTheBaseIs/A in usr.client.screen)
					if(prob(50))
						flick("Attack2",A)
					else
						flick("Attack1",A)
				usr.Voice("Attack")
	SkinColor
		icon='HUDCreate.dmi'
		ColorUp
			icon_state="Arrow2"
			Click()
				usr<<sound('SFX/click1.wav')
				var/R=usr.BaseR+2;var/G=usr.BaseG+2;var/B=usr.BaseB+2
				usr.BaseR=R;usr.BaseG=G;usr.BaseB=B;usr.FixMyIcon()
				usr.Refresh_example()
		ColorDown
			icon_state="Arrow1"
			Click()
				usr<<sound('SFX/click1.wav')
				var/R=usr.BaseR-2;var/G=usr.BaseG-2;var/B=usr.BaseB-2
				usr.BaseR=R;usr.BaseG=G;usr.BaseB=B;usr.FixMyIcon()
				usr.Refresh_example()
		ColorVariant1
			icon_state="Color1"
			Click()
				usr<<sound('SFX/click1.wav')
				var/R=140;var/G=106;var/B=84
				usr.BaseR=R;usr.BaseG=G;usr.BaseB=B;usr.FixMyIcon()
				usr.Refresh_example()
		ColorVariant2
			icon_state="Color2"
			Click()
				usr<<sound('SFX/click1.wav')
				var/R=100;var/G=66;var/B=44
				usr.BaseR=R;usr.BaseG=G;usr.BaseB=B;usr.FixMyIcon()
				usr.Refresh_example()
		ColorVariant3
			icon_state="Color4"
			Click()
				usr<<sound('SFX/click1.wav')
				var/R=56;var/G=22;var/B=0
				usr.BaseR=R;usr.BaseG=G;usr.BaseB=B;usr.FixMyIcon()
				usr.Refresh_example()
	Eyecolor
		icon='HUDCreate.dmi'
		Black
			icon_state="EColor1"
			Click()
				usr<<sound('SFX/click1.wav')
				usr.EyeR=20;usr.EyeG=20;usr.EyeB=20
				if(usr.Clan=="Hyuuga")
					usr.EyeR=200;usr.EyeG=200;usr.EyeB=200
				usr.FixMyIcon()
		Green
			icon_state="EColor4"
			Click()
				usr<<sound('SFX/click1.wav')
				usr.EyeR=84;usr.EyeG=157;usr.EyeB=101
				if(usr.Clan=="Hyuuga")
					usr.EyeR=200;usr.EyeG=200;usr.EyeB=200
				usr.FixMyIcon()
		Purple
			icon_state="EColor6"
			Click()
				usr<<sound('SFX/click1.wav')
				usr.EyeR=101;usr.EyeG=91;usr.EyeB=161
				if(usr.Clan=="Hyuuga")
					usr.EyeR=200;usr.EyeG=200;usr.EyeB=200
				usr.FixMyIcon()
		Blue
			icon_state="EColor7"
			Click()
				usr<<sound('SFX/click1.wav')
				usr.EyeR=83;usr.EyeG=153;usr.EyeB=173
				if(usr.Clan=="Hyuuga")
					usr.EyeR=200;usr.EyeG=200;usr.EyeB=200
				usr.FixMyIcon()

obj/Screener/WhereTheBaseIs
	screen_loc="4,14"
mob/proc/Add_Eye_Color()
	src.overlays-='Eyes.dmi'
	src.overlays-='MaleEyes.dmi'
	if(src.Gender=="Male")
		src.overlays+='MaleEyes.dmi'
	if(src.Gender=="Female")
		src.overlays+='FemaleEyes.dmi'
	var/A='Eyes.dmi'
	A+=rgb(src.EyeR,src.EyeG,src.EyeB)
	src.overlays+=A
mob/proc/Refresh_example()
	for(var/obj/Screener/WhereTheBaseIs/A in src.client.screen)
		del(A)
	var/obj/Screener/WhereTheBaseIs/C=new()
	C.icon=src.icon;C.overlays=src.overlays;C.underlays=src.underlays;C.dir=src.dir
	src.client.screen+=C
mob/proc/FixMyIcon(ExampleRefresher=1)
	if(src.Clan=="Hoshigaki")
		var/Axz=rand(50,75)
		var/Axzz=rand(100,200)
		src.BaseR=Axz;src.BaseG=Axz;src.BaseB=Axzz
	if(src.Clan=="Ketsueki")
		src.BaseR=164;src.BaseG=119;src.BaseB=135
	src.icon=null;var/Base='Icons/Player/Base2.dmi';usr.overlays=null;usr.underlays=null
	if(src.BaseR>140)
		src.BaseR=140
	if(src.BaseG>106)
		src.BaseG=106
	if(src.BaseB>84)
		src.BaseB=84
	Base+=rgb(src.BaseR,src.BaseG,src.BaseB);src.icon=Base
	src.overlays-='MouthOverlay.dmi';src.overlays+='MouthOverlay.dmi'
	src.overlays-='Boxers.dmi';src.overlays-='Panties.dmi';src.overlays-='Bra.dmi'
	if(src.Gender=="Male")
		src.overlays+='Boxers.dmi'
	else
		src.overlays+='Panties.dmi'
		src.overlays+='Bra.dmi'
	for(var/obj/d in src.underlays)
		del(d)
	var/obj/A=new();A.icon='ShadowX3.dmi';A.pixel_y-=1
	src.underlays+=A
	usr.Add_Eye_Color()
	usr.overlays+=src.HairBase
	usr.overlays+=src.HairBangs
	usr.overlays+=src.HairTop
	usr.overlays+=src.HairBack
	if(ExampleRefresher)
		usr.Refresh_example()

mob/var/tmp/clicked=0
turf/CreationScreen
	Middle_Stat
		density=1
		Click()
			if(usr.clicked)
				return
			if(usr.PlayerAlreadyLoggedIn)
				usr<<"The game thinks you have stats already. Post this bug online."
				return

			usr.clicked=1
			Skill
			var/sk = 100
			var/Maximum=80
			var/Minimum=10
			var/b = input(usr,"What is your Physique? [Maximum] is the maximum you can use on this skill, [Minimum] is the minimum, and you have a total of [sk] points left.",) as num
			if(b<Minimum)
				usr<<"You've reached below the minimum so it's automatically set to the Minimum of [Minimum]."
				b=Minimum
			if(b>Maximum)
				usr<<"You've reached above the maximum so it's automatically set to the Maximum of [Maximum]."
				b=Maximum
			if(b>sk)
				usr<<"Nope, sorry you've used up too much of your Skill Points, start over."
				goto Skill
			sk -= b
			usr.Max_Physique=b/2
			usr.Physique=usr.Max_Physique
			//////////////////////////
			var/c = input(usr,"What is your Chakra Capacity? [Maximum] is the maximum you can use on this skill, [Minimum] is the minimum, and you have a total of [sk] points left.",) as num
			if(c<Minimum)
				usr<<"You've reached below the minimum so it's automatically set to the Minimum of [Minimum]."
				c=Minimum
			if(c>Maximum)
				usr<<"You've reached above the maximum so it's automatically set to the Maximum of [Maximum]."
				c=Maximum
			if(c>sk)
				usr<<"Nope, sorry you've used up too much of your Skill Points, start over."
				goto Skill
			sk -= c
			usr.Max_Capacity=c/2
			usr.Capacity=usr.Max_Capacity
			//////////////////////////
			var/d = input(usr,"What is your Chakra<b>'s</b> Control? [Maximum] is the maximum you can use on this skill, [Minimum] is the minimum, and you have a total of [sk] points left.",) as num
			if(d<Minimum)
				usr<<"You've reached below the minimum so it's automatically set to the Minimum of [Minimum]."
				d=Minimum
			if(d>Maximum)
				usr<<"You've reached above the maximum so it's automatically set to the Maximum of [Maximum]."
				d=Maximum
			if(d>sk)
				usr<<"Nope, sorry you've used up too much of your Skill Points, start over."
				goto Skill
			sk -= d
			usr.Max_Control=d/2
			usr.Control=usr.Max_Control
			if(sk>0)
				usr<<"You still have some Skill Points remaining, start over."
				goto Skill
			switch(input(usr,"You have [usr.Physique*2] Physical Potential, [usr.Capacity*2] Capacity Potential, and [usr.Control*2] Controlling Potential with [sk] Skill points remaining. Is This correct?",) in list ("Yes","No"))
				if("No")
					goto Skill
				else
					usr.clicked=0
	Help
		Click()
			usr.loc=locate(48,91,1)
	Tips
		Click()
			usr<<"Currently not in, sorry."
	Back
		Click()
			usr.loc=locate(29,91,1)
	Complete_Finish
		Click()
			if((usr.Max_Control+usr.Max_Physique+usr.Max_Capacity)<50)
				usr<<"You haven't picked out your Stats. Do that first.";return
			if(usr.clicked)
				return
			usr.clicked=1
			usr.Give_Starting_Passives()
			if(usr.Clan=="Kyomou")
				usr.ChakraColorR=180;usr.ChakraColorG=0;usr.ChakraColorB=0
			else
				usr.ChakraColorR=100;usr.ChakraColorG=100;usr.ChakraColorB=255
			usr.NameChoose()
			usr.cansave=1
			usr.desc=""
			usr.cansave=1
			usr.PlayerAlreadyLoggedIn=1
			usr.sight &= ~BLIND

			usr.verbs+=typesof(/mob/GainedAfterLogIn/verb)
			usr.Max_Vitality=1500;usr.Vitality=usr.Max_Vitality
			usr.Max_Stamina=usr.Max_Physique*150
			if(usr.Max_Stamina>7000)
				usr.Max_Stamina=7000
			if(usr.Max_Stamina<1500)
				usr.Max_Stamina=1500
			usr.Stamina=usr.Max_Stamina
			usr.Max_Chakra=usr.Capacity*200
			if(usr.Max_Chakra>10000)
				usr.Max_Chakra=10000
			usr.Chakra=usr.Max_Chakra
			if(usr.Clan=="Aburame")
				usr.Max_Chakra=2500;
				usr.Chakra=usr.Max_Chakra
			if(usr.Clan=="Hyuuga")
				usr.Give_Passive("Clans/Hyuuga/Hyuuga_Blood")
				usr.Give_Passive("Clans/Hyuuga/The_Eye_Of_Hyuuga")
				if(prob(50))
					usr.Give_Passive("Clans/Hyuuga/Lower_Branch")
				else
					usr.Give_Passive("Clans/Hyuuga/Upper_Branch")
			if(usr.Clan=="Kiro")
				usr.Give_Passive("Clans/Kiro/Kiro_Blood")
				usr.Give_Passive("Clans/Kiro/The_Eye_Of_Kami")
				usr.Give_Passive("Basic/Chakra_Control_Passives/Beginning_Chakra_Control")
				usr.Give_Passive("Basic/Chakra_Control_Passives/Basic_Chakra_Control")
				usr.Give_Passive("Basic/Chakra_Control_Passives/Adequate_Chakra_Control")
				usr.Give_Passive("Basic/Shape_Manipulation_Passives/Beginning_Shape_Manipulation")
				usr.Give_Passive("Basic/Shape_Manipulation_Passives/Basic_Shape_Manipulation")
				usr.Give_Passive("Basic/Shape_Manipulation_Passives/Adequate_Shape_Manipulation")


			if(usr.Clan=="Hoshigaki")
				usr.Max_Chakra=rand(7000,10000);usr.Chakra=usr.Max_Chakra
				usr.Give_Passive("Clans/Hoshigaki/Shark_Seal")
				usr.Give_Passive("Clans/Hoshigaki/Sharp_Stomach")
				usr.Give_Passive("Clans/Hoshigaki/Sharp_Skin")
				usr.Give_Passive("Clans/Hoshigaki/Water_Refreshmant")
			if(usr.Clan=="Iwazuka")
				usr.Give_Passive("Clans/Iwazuka/Iwazuka_Kinjutsu")
				usr.Give_Passive("Clans/Iwazuka/The_Tongue_Of_Iwazuka")
			if(usr.Clan=="Kaguya")
				usr.Give_Passive("Clans/Kaguya/Kaguya_Blood")
			if(usr.Clan=="Kamizuru")
				usr.Give_Passive("Clans/Kamizuru/Bee_Whisperer")
			if(usr.Clan=="Ketsueki")
				usr.Give_Passive("Clans/Ketsueki/Vamp_Seal");usr.Give_Passive("Clans/Ketsueki/The_Seal_Of_Vamp");usr.Give_Passive("Clans/Ketsueki/Acid_Blood")
				usr.Give_Passive("Clans/Ketsueki/Vampire");usr.Give_Passive("Clans/Ketsueki/Cease_Hunger")


			if(usr.Clan=="Fuuma")
				usr.Give_Passive("Clans/Fuuma/Fuuma_Tattoo")
			if(usr.Clan=="Kumojin")
				usr.Give_Passive("Clans/Kumojin/Kumojin_Blood");usr.Give_Passive("Clans/Kumojin/Spider_Genes")
			if(usr.Clan=="Kyomou")
				usr.Give_Passive("Clans/Kyomou/Kyomou_Blood")
				usr.Give_Passive("Clans/Kyomou/Akametsuki")
				usr.Give_Passive("Clans/Kyomou/Pixelated_Chakra")
			if(usr.Clan=="Shiroi")
				usr.Give_Passive("Clans/Shiroi/Yuki_Blood")
				usr.Give_Passive("Clans/Shiroi/Frozen_Water")
				usr.Give_Passive("Basic/Nature_Manipulation_Passives/Beginning_Nature_Manipulation")
				usr.Give_Passive("Basic/Nature_Manipulation_Passives/Basic_Nature_Manipulation")
				usr.Give_Passive("Basic/Nature_Manipulation_Passives/Adequate_Nature_Manipulation")
				usr.Give_Passive("Basic/Nature_Manipulation_Passives/Adept_Nature_Manipulation")
				usr.Give_Passive("Elemental/Release_Passives/Nature_Transformer")
				usr.Give_Passive("Elemental/Release_Passives/Two_Natures")
				usr.Give_Passive("Elemental/Water_Style_Passives/Water_Style")
				usr.Give_Passive("Elemental/Wind_Style_Passives/Wind_Style")
			if(usr.Clan=="Sabaku")
				usr.Give_Passive("Clans/Sabaku/Shukaku_Seal")
			if(usr.Clan=="Kusakin")
				usr.Give_Passive("Clans/Kusakin/Kusakin_Blood")
				usr.Give_Passive("Clans/Kusakin/Hashirama_Will")
				usr.Give_Passive("Basic/Nature_Manipulation_Passives/Beginning_Nature_Manipulation")
				usr.Give_Passive("Basic/Nature_Manipulation_Passives/Basic_Nature_Manipulation")
				usr.Give_Passive("Basic/Nature_Manipulation_Passives/Adequate_Nature_Manipulation")
				usr.Give_Passive("Basic/Nature_Manipulation_Passives/Adept_Nature_Manipulation")
				usr.Give_Passive("Elemental/Release_Passives/Nature_Transformer")
				usr.Give_Passive("Elemental/Release_Passives/Two_Natures")
				usr.Give_Passive("Elemental/Water_Style_Passives/Water_Style")
				usr.Give_Passive("Elemental/Earth_Style_Passives/Earth_Style")
			if(usr.Clan=="Kurama")
				if(prob(10))
					usr.Give_Passive("Clans/Kurama/Demon_Of_The_Fox")
			if(usr.Clan=="Urase")
				usr.Give_Passive("Clans/Urase/Urase_Bloodline")
				usr.Give_Passive("Clans/Urase/Bio_Web")
			if(usr.Clan=="Uchiha")
				usr.Give_Passive("Clans/Uchiha/Uchiha_Bloodline")

			if(usr.Max_Chakra<500)
				usr.Max_Chakra=500
			usr.loc=locate(46,65,11)
			if(usr.Village=="Leaf")
				if(usr.Clan=="Aburame")
					usr.loc=locate(82,64,48)
				if(usr.Clan=="Hyuuga")
					usr.loc=locate(83,29,44)
				if(usr.Clan=="Inuzuka")
					usr.loc=locate(14,87,45)
				if(usr.Clan=="Kaji")
					usr.loc=locate(50,35,43)
				if(usr.Clan=="Kurama")
					usr.loc=locate(88,81,44)
				if(usr.Clan=="Akimichi")
					usr.loc=locate(15,58,44)
				if(usr.Clan=="Nara")
					usr.loc=locate(9,85,44)
				if(usr.Clan=="Yamanaka")
					usr.loc=locate(12,25,44)
				else
					usr.loc=locate(74,71,49)
			if(usr.Village=="Rock")
				if(usr.Clan=="Fuzei")
					usr.loc=locate(15,91,36)
				if(usr.Clan=="Kamizuru")
					usr.loc=locate(77,90,50)
				if(usr.Clan=="Sabaku")
					usr.loc=locate(86,85,41)
				if(usr.Clan=="Satou")
					usr.loc=locate(21,73,41)
				else
					usr.loc=locate(15,41,41)
			if(usr.Village=="Sound")
				usr.loc=locate(86,73,4)
				if(usr.Clan=="Kaguya")
					usr.loc=locate(82,56,13)
				if(usr.Clan=="Kumojin")
					usr.loc=locate(60,78,3)
				//if(usr.Clan=="Yotsuki")
				//	usr.loc=locate(12,85,5)
				if(usr.Clan=="Uchiha")
					usr.loc=locate(55,87,5)
			if(usr.Village=="Rain")
				usr.loc=locate(50,48,10)
			for(var/mob/M in world)
				if(M.Village==usr.Village&&M.VillageGPS)
					M<<"<font color = #BB0EDA>Village Information:</font> [usr] has become a Genin of the village!"
			usr<<"You were given a couple of items to start your Genin career. Head into your Gear and equip your Headband and it'll be your navigation for you! Check out your Inventory, you were given 3 Scrolls to learn your first jutsu!"
			var/obj/Inventory/Throwable_Weapons/Kunai/Standard_Ninja_Knife/AAA=new();AAA.Amount=10;usr.ThrowableWeapons+=AAA
			var/obj/Inventory/Throwable_Weapons/Shuriken/Standard_Shuriken/AAB=new();AAB.Amount=10;usr.ThrowableWeapons+=AAB
			usr.rank ="Genin"
			var/obj/Inventory/Gear/Forehead/Headband/BAA=new();usr.Clothing+=BAA
			usr.Ryo=5000
			var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Subsitution_Jutsu/Rar=new()
			var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Clone_Jutsu/Rawr=new()
			var/obj/Inventory/Items/Learning_Scrolls/Ninjutsu/Basic_Scrolls/Ninjutsu_Scrolls/Transformation_Jutsu/Rawrr=new()
			usr.Items+=Rar
			usr.Items+=Rawr
			usr.Items+=Rawrr

			usr.MonthBorn=rand(1,12)
			usr.DateBorn=Day
			usr.YearBorn=Year-10

			if(usr.Clan=="Uchiha")
				var/obj/Inventory/Gear/Crests/Uchiha_Crest/C = new()
				usr.Clothing+=C
				usr<<"You've been given an Uchiha Crest Symbol to place on your clothing and show your clan pride."
			usr.clicked=0

	/*
		//	var/obj/Inventory/Gear/t/YourNewVillageShirt=new()
			var/RedAmountForShirt=0
			var/GreenAmountForShirt=0
			var/BlueAmountForShirt=0
			if(usr.Village=="Leaf")
				GreenAmountForShirt=4
				RedAmountForShirt=4
				BlueAmountForShirt=85
			if(usr.Village=="Sound")
				GreenAmountForShirt=150
				RedAmountForShirt=150
				BlueAmountForShirt=150
			YourNewVillageShirt.shirtred=RedAmountForShirt
			YourNewVillageShirt.shirtgreen=GreenAmountForShirt
			YourNewVillageShirt.shirtblue=BlueAmountForShirt

			usr.Clothing+=YourNewVillageShirt
			YourNewVillageShirt.Equipped=1;YourNewVillageShirt.colored=1;;YourNewVillageShirt.Overlay+=rgb(src.shirtred,src.shirtgreen,src.shirtblue);usr.overlays-=YourNewVillageShirt.Overlay;usr.overlays+=YourNewVillageShirt.Overlay
			*/
			var/obj/Inventory/Gear/Body/Shirt/YourNewVillageShirt=new()
			var/RedAmountForShirt=0
			var/GreenAmountForShirt=0
			var/BlueAmountForShirt=0
			if(usr.Village=="Leaf")
				GreenAmountForShirt=85
				RedAmountForShirt=4
				BlueAmountForShirt=4
			if(usr.Village=="Rain")
				GreenAmountForShirt=41
				RedAmountForShirt=55
				BlueAmountForShirt=122
			if(usr.Village=="Rock")
				GreenAmountForShirt=71
				RedAmountForShirt=101
				BlueAmountForShirt=37
			YourNewVillageShirt.shirtred=RedAmountForShirt
			YourNewVillageShirt.shirtgreen=GreenAmountForShirt
			YourNewVillageShirt.shirtblue=BlueAmountForShirt

			YourNewVillageShirt.Collar=0
			YourNewVillageShirt.Shirt_Length=1
			YourNewVillageShirt.Sleeves_Length=1

			var/obj/Inventory/Gear/Legs/Pants/YourNewVillagePants=new()
			var/RedAmountForPants=0
			var/GreenAmountForPants=0
			var/BlueAmountForPants=0
			if(usr.Village=="Leaf")
				GreenAmountForPants=4
				RedAmountForPants=4
				BlueAmountForPants=85
			if(usr.Village=="Sound")
				GreenAmountForPants=150
				RedAmountForPants=150
				BlueAmountForPants=150
			YourNewVillagePants.shirtred=RedAmountForPants
			YourNewVillagePants.shirtgreen=GreenAmountForPants
			YourNewVillagePants.shirtblue=BlueAmountForPants

			usr.Clothing+=YourNewVillageShirt
			YourNewVillageShirt.Equipped=1;YourNewVillageShirt.colored=1

			var/Are='Icons/Player/Clothes/0Shirts/Shirt_Base.dmi'
			Are+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
			YourNewVillageShirt.overlays+=Are
			if(YourNewVillageShirt.Collar>=1)
				var/A='Icons/Player/Clothes/0Shirts/Shirt_Collar-Add-On.dmi'
			//	YourNewVillageShirt.Overlay+=A
				A+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
				YourNewVillageShirt.overlays+=A

			if(YourNewVillageShirt.Collar==2)
				var/A='Icons/Player/Clothes/0Shirts/Shirt_Neckband-Add-On.dmi'
			//	YourNewVillageShirt.Overlay+=A
				A+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
				YourNewVillageShirt.overlays+=A

			if(YourNewVillageShirt.Shirt_Length>=1)
				var/A='Icons/Player/Clothes/0Shirts/Shirt_Extension(Normal).dmi'
			//	YourNewVillageShirt.Overlay+=A
				A+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
				YourNewVillageShirt.overlays+=A

			if(YourNewVillageShirt.Shirt_Length==2)
				var/A='Icons/Player/Clothes/0Shirts/Shirt_Extension(Long).dmi'
			//	YourNewVillageShirt.Overlay+=A
				A+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
				YourNewVillageShirt.overlays+=A

			if(YourNewVillageShirt.Sleeves_Length>=1)
				var/A='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(Normal).dmi'
			//	YourNewVillageShirt.Overlay+=A
				A+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
				YourNewVillageShirt.overlays+=A

			if(YourNewVillageShirt.Sleeves_Length>=2)
				var/A='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(Long).dmi'
			//	YourNewVillageShirt.Overlay+=A
				A+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
				YourNewVillageShirt.overlays+=A

			if(YourNewVillageShirt.Sleeves_Length==3)
				var/A='Icons/Player/Clothes/0Shirts/Shirt_Sleeves_Extension(ExtraLong).dmi'
			//	YourNewVillageShirt.Overlay+=A
				A+=rgb(YourNewVillageShirt.shirtred,YourNewVillageShirt.shirtgreen,YourNewVillageShirt.shirtblue)
				YourNewVillageShirt.overlays+=A

			usr.overlays-=YourNewVillageShirt.overlays;usr.overlays+=YourNewVillageShirt.overlays

			usr.Clothing+=YourNewVillagePants
			YourNewVillagePants.Equipped=1;YourNewVillagePants.colored=1;YourNewVillagePants.Overlay+=rgb(YourNewVillagePants.shirtred,YourNewVillagePants.shirtgreen,YourNewVillagePants.shirtblue);usr.overlays-=YourNewVillagePants.Overlay;usr.overlays+=YourNewVillagePants.Overlay

			var/obj/Inventory/Gear/Feet/Sandals/YourNewVillageShoes=new()
			usr.Clothing+=YourNewVillageShoes
			YourNewVillageShoes.Equipped=1;usr.overlays-=YourNewVillageShoes.Overlay;usr.overlays+=YourNewVillageShoes.Overlay


			usr.Check()
	Finished
		icon_state="Check"
		icon='HUDCreate.dmi'
		density=1
		Click()
			usr.loc=locate(29,91,1)
			usr<<"Now to choose your Potential! Your Potential determines your stats! You have 100 Points to spend and these Stats do not change, so choose wisely! (Click the Spiral in the middle to begin.)"

			for(var/obj/Screener/WhereTheBaseIs/A in usr.client.screen)
				del(A)
			return

mob/proc
	Set_Hairstyle(Section="Base",HairIcon)
		src.overlays-=src.HairBase
		src.overlays-=src.HairBangs
		src.overlays-=src.HairTop
		src.overlays-=src.HairBack
		if(Section=="Base")
			var/BaseHairstyle=HairIcon
			BaseHairstyle+=rgb(src.HairBaseR,src.HairBaseG,src.HairBaseB)
			src.HairBase=BaseHairstyle
			src.HairBaseTextString=HairIcon
		if(Section=="Bangs")
			var/BangsHairstyle=HairIcon
			if(HairIcon==null)
				src.HairBangs=null
				src.HairBangsTextString=null
			else
				BangsHairstyle+=rgb(src.HairBangsR,src.HairBangsG,src.HairBangsB)
				src.HairBangs=BangsHairstyle
				src.HairBangsTextString=HairIcon
		if(Section=="Top")
			var/TopHairstyle=HairIcon
			if(HairIcon==null)
				src.HairTop=null
				src.HairTopTextString=null
			else
				TopHairstyle+=rgb(src.HairTopR,src.HairTopG,src.HairTopB)
				src.HairTop=TopHairstyle
				src.HairTopTextString=HairIcon
		if(Section=="Back")
			var/BackHairstyle=HairIcon
			if(HairIcon==null)
				src.HairBack=null
				src.HairBackTextString=null
			else
				BackHairstyle+=rgb(src.HairBackR,src.HairBackG,src.HairBackB)
				src.HairBack=BackHairstyle
				src.HairBackTextString=HairIcon
		src.overlays+=src.HairBase
		src.overlays+=src.HairBangs
		src.overlays+=src.HairTop
		src.overlays+=src.HairBack

turf/CreationScreen
	HairStyle
		var/HairIcon
		var/Type=""
		MouseDown()
			if(src.HairIcon==null&&Type=="Base")
				usr.overlays-=usr.HairBase;usr.overlays-=usr.HairBangs;usr.overlays-=usr.HairTop;usr.overlays-=usr.HairBack
				usr.HairBase=null
				usr.HairBangs=null
				usr.HairTop=null
				usr.HairBack=null
				return
			usr.Set_Hairstyle(src.Type,src.HairIcon)
			usr.Refresh_example()
		Base
			Type="Base"
			Bald
				HairIcon=null
			Base
				HairIcon='Icons/Player/Custom Hair System/BaseHairstyle.dmi'
		Bangs
			Type="Bangs"
			ABase
				HairIcon=null
			ForeheadAndSideburns
				icon='Additional_Hair.dmi'
				icon_state="Sideburns"
				HairIcon='Icons/Player/Custom Hair System/Bangs/ForeheadAndSideburns.dmi'
			Eye_Covering_Left
				HairIcon='Icons/Player/Custom Hair System/Bangs/Eye_Covering_Left.dmi'
			Eye_Covering_Right
				HairIcon='Icons/Player/Custom Hair System/Bangs/Eye_Covering_Right.dmi'
			ForeheadBangs
				HairIcon='Icons/Player/Custom Hair System/Bangs/ForeheadBangs.dmi'
			Parted_Bangs
				HairIcon='Icons/Player/Custom Hair System/Bangs/Parted_Bangs.dmi'
			Side_Swept_Left
				HairIcon='Icons/Player/Custom Hair System/Bangs/Side_Swept_Left.dmi'
			Side_Swept_Right
				HairIcon='Icons/Player/Custom Hair System/Bangs/Side_Swept_Right.dmi'
			Widows_Peak
				HairIcon='Icons/Player/Custom Hair System/Bangs/Widows_Peak.dmi'
		Top
			Type="Top"
			Afro
				icon='Additional_Hair.dmi'
				icon_state="Afro"
				HairIcon='Icons/Player/Custom Hair System/Top/Afro.dmi'
			Pigtails
				HairIcon='Icons/Player/Custom Hair System/Top/Pigtails.dmi'
			Ponytail_Side_Left
				HairIcon='Icons/Player/Custom Hair System/Top/Ponytail_Side_Left.dmi'
			Ponytail_Side_Right
				HairIcon='Icons/Player/Custom Hair System/Top/Ponytail_Side_Right.dmi'
			Spikes
				HairIcon='Icons/Player/Custom Hair System/Top/Spikes.dmi'
			Scarecrow_Spikes
				HairIcon='Icons/Player/Custom Hair System/Top/Scarecrow_Spikes.dmi'
		Back
			Type="Back"
			Long
				HairIcon='Icons/Player/Custom Hair System/Back/Long.dmi'
			Ponytail
				HairIcon='Icons/Player/Custom Hair System/Back/Ponytail.dmi'
			Ponytail_Carrot
				HairIcon='Icons/Player/Custom Hair System/Back/Ponytail_Carrot.dmi'
			Ponytail_Spikey
				HairIcon='Icons/Player/Custom Hair System/Back/Ponytail_Spikey.dmi'



mob/proc
	NameChoose()
		NamingFirstName
		//First Name/Last Name
		var/characterfirstname=input(src,"What is your first name?","Name")
		if(length(characterfirstname)<2)
			alert(src,"Your first name must be longer than 2 letters!")
			goto NamingFirstName
		if(length(characterfirstname)>15)
			alert(src,"Your first name can not be longer than 15 letters!")
			goto NamingFirstName
		src.FirstName=characterfirstname
		NamingLastName
		//Last Name
		if(usr.Clan=="Basic")
			switch(input(src,"Do you have a Last name?",text) in list ("Yes","No"))
				if("Yes")
					var/characterlastname=input(src,"What is your last name?","Name")
					if(length(characterlastname)<2)
						alert(src,"Your last name must be longer than 2 letters!")
						goto NamingLastName
					if(length(characterlastname)>15)
						alert(src,"Your last name can not be longer than 15 letters!")
						goto NamingLastName
					src.SecondName=characterlastname
				if("No")
					src.SecondName=""
		else
			alert(src,"Your last name is automatically your clan name!")
			src.SecondName=src.Clan
		if(src.SecondName!="")
			src.name="[src.SecondName], [src.FirstName]"
		else
			src.name=src.FirstName
		//
		alert(src,"Now choose your OOC Title. This Title is what you will be known to on the OOC. This is changable and what you will be known as on OOC, outside of your own character.")
		var/X=input(src,"What is your OOC Name?","Name")
		src.HandleName=X