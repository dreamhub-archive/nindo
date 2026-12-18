mob/var/tmp
	ChargingForBaikaNoJutsu=0
	BaikaCharged=0
	GatheredUpMeatTankCalories=0
mob/proc/BaikaNoJutsu()
	if(src.BaikaCharged>=1|src.ChargingForBaikaNoJutsu)
		return
	else
		src<<output("Hold down Z to begin charging your Body Expansion! You will take away your calories for damage!","Attack")
		src.ChargingForBaikaNoJutsu=1
		while(src.ChargingForBaikaNoJutsu)
			src.ChakraDrain(5000)
			sleep(25)
///////////////////////////////////////////////////////
//Bubun Baika no Jutsu
//////////////////////////
mob/var/tmp
	BubunBaika=0
mob/proc/BubunBaika()
	var/A='Icons/Jutsu/Babum_Arm.dmi'
	A+=rgb(src.BaseR,src.BaseG,src.BaseB)
	if(src.BubunBaika)
		var/obj/Effects/SmokeCloud/S=new();S.loc=src.loc;src.BubunBaika=0;src<<output("You reduce the size of your arms!","Attacks");src.overlays-=A;return
	if(src.BaikaCharged>=1|src.ChargingForBaikaNoJutsu)
		return
	else
		src.icon_state="handseal";sleep(10);src.icon_state=""
		var/obj/Effects/SmokeCloud/SS=new();SS.loc=src.loc
		src<<output("You increase the size of your arms!","Attacks")
		src.overlays-=A;src.overlays+=A;src.BubunBaika=1
		while(src.BubunBaika)
			src.ChakraDrain(5000)
			src.calories-=1
			if(src.calories<=0)
				src.intank=0;src.overlays-='Icons/Jutsu/AkimichiTechniques.dmi';src.firing=0;src.GatheredUpMeatTankCalories=0
				for(var/obj/Slots/Skillcards/Partial_Body_Expansion/C in src.Techniques)
					C.DelayIt(100,src)
			sleep(25)
///////////////////////////////////////////////////////
//Nikudan Sensha
//////////////////////////
mob/var/tmp
	intank=0
	intankele=""
mob/proc/Nikudan(Element="")
	if(!src.BaikaCharged>=1)
		src<<output("You need to be in Body Expansion first!","Attack");return
	else
		var/StaminaLoss=100
		src.Stamina-=StaminaLoss
		src.overlays-='Icons/Jutsu/AkimichiTechniques.dmi';src.overlays+='Icons/Jutsu/AkimichiTechniques.dmi'
//		if(prob(50))
//			view()<<"<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: Nikudan Sensha!"
		src.intank=1;src.firing=1;src.Constant()
		spawn(300)
			for(var/obj/Slots/Skillcards/Human_Boulder/D in src.Techniques)
				D.Deactivate(src)
				src.intank=0
		src.intankele=Element
		while(src.intank)
			src.calories-=5
			if(!src.BaikaCharged||src.calories<=0||src.knockedout)
				for(var/obj/Slots/Skillcards/Human_Boulder/D in src.Techniques)
					D.Deactivate(src)
					src.intank=0
				src.intank=0
			sleep(10)
		src.intankele=""
		src.intank=0;src.Normal();src.overlays-='AkimichiTechniques.dmi';src.firing=0
mob/var/tmp/Pill=""
///////////////////////////////////////////////////////
//BIG BAIKA NO JUTSU
//////////////////////////
mob/var/tmp/MultiSized=0
mob/proc
	SuperMultiSize()
		if(src.MultiSized)
			src.Akimichi_Revert()
		else
			src.Akimichi_Grow(64)


mob/owner/verb
	Behead(mob/M in world)
		var/icon/I = new(M.icon)
		I.Crop(1,18,32,1)
		var/icon/I2 = new(M.icon)
		I2.Crop(1,19,32,32)
		M.icon=I
		var/b
		for(b=10, b>03, b--)
			spawn() M.Bloody();M.Bloody();M.Bloody()
		var/obj/O=new()
		O.loc=M.loc
		O.icon=I2
		O.TurnHead()

obj
	proc
		TurnHead()
			var/Angle=45
			//var/number=0
			//while(number<12)
			var/icon/I=new(src.icon)
			I.Turn(Angle)
			src.icon=I
			//src.pixel_y-=rand(2,5)
			//Angle+=pick(45,90)
			//if(Angle>360)
			//	Angle=Angle-360
			//number++
			sleep(1)
/////////////////////
//GOA Procs
mob
	proc
		Akimichi_Revert()
			usr.MultiSized=0

			usr.FixMyIcon(0)
			src.overlays+=usr.Overlays
			usr.layer=MOB_LAYER

		Akimichi_Grow(Sc)//64 or 96
		//	usr=src
			src.Frozen=1
			src.icon_state="handseal"

			usr.MultiSized=1


			var/icon/I=new(src.icon)
	//		I+=rgb(src.BaseR,src.BaseG,src.BaseB)

			if(Sc>96)
				Sc=96

			I.Scale(Sc,Sc)
			usr.layer=MOB_LAYER+5

			var/pixel_x = -((I.Width()-world.IconSizeX())/2)

			src.Overlays=src.overlays.Copy();src.Underlays=src.underlays.Copy()
			var/list/Olay=src.overlays
			var/list/scaled_olay = list()
			for(var/X in Olay)
				sleep(-1)

				var/icon/O=X

				if(istype(X, /icon))
					O = X
				else
					O = new /icon (X)

				O.Scale(Sc, Sc)
				scaled_olay += O

			usr.icon = null
			usr.overlays.Cut()

			var/obj/icon = new
			icon.icon = I
			icon.pixel_x = pixel_x
			icon.layer = -100
			usr.overlays += icon

			for(var/icon/J in scaled_olay)
				sleep(-1)
				var/obj/overlay = new
				overlay.icon = J
				overlay.pixel_x = pixel_x
				overlay.layer = -1
				usr.overlays += overlay
			src.Frozen=0
			src.icon_state=""