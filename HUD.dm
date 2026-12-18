
obj/HUD
	layer=FLOAT_LAYER+10000000000
	mouse_opacity=0
	Blood
		icon='Blood.png'
		screen_loc="1,1"
		layer=MOB_LAYER+49
	Interface
		icon='Interface.png'
		screen_loc="1,1"
		mouse_opacity=0


	ChakraCircle
		icon='HUDChakra.dmi'
		Top1
			icon_state="1"
			layer=MOB_LAYER+50
			screen_loc="1,19"
		Top2
			icon_state="2"
			layer=MOB_LAYER+50
			screen_loc="2,19"
		Top3
			icon_state="3"
			layer=MOB_LAYER+50
			screen_loc="3,19"
		Top4
			icon_state="4"
			layer=MOB_LAYER+50
			screen_loc="1,18"
		Top5
			icon_state="5"
			layer=MOB_LAYER+50
			screen_loc="2,18"
		Top6
			icon_state="6"
			layer=MOB_LAYER+50
			screen_loc="3,18"
		Top7
			icon_state="7"
			layer=MOB_LAYER+50
			screen_loc="1,17"
		Top8
			icon_state="8"
			layer=MOB_LAYER+50
			screen_loc="2,17"
		Top9
			icon_state="9"
			layer=MOB_LAYER+50
			screen_loc="3,17"
	HealthSegment
		var
			Num=0
			Width=160
			Rangemax=128
			Rangemin=0
		Part1
			icon='HUDHealthBar1.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="4,18"
			Rangemax=32
			Rangemin=0
		Part2
			icon='HUDHealthBar1.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="5,18"
			Rangemax=64
			Rangemin=33
		Part3
			icon='HUDHealthBar1.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="6,18"
			Rangemax=96
			Rangemin=65
		Part4
			icon='HUDHealthBar1.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="7,18"
			Rangemax=128
			Rangemin=97
		Part5
			icon='HUDHealthBar2.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="8,18"
			Rangemax=160
			Rangemin=129
	StaminaSegment
		var
			Num=0
			Width=160
			Rangemax=128
			Rangemin=0
		Part1
			icon='HUDHealthBar4.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="4,18"
			Rangemax=32
			Rangemin=0
		Part2
			icon='HUDHealthBar4.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="5,18"
			Rangemax=64
			Rangemin=33
		Part3
			icon='HUDHealthBar4.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="6,18"
			Rangemax=96
			Rangemin=65
		Part4
			icon='HUDHealthBar4.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="7,18"
			Rangemax=128
			Rangemin=97
		Part5
			icon='HUDHealthBar3.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="8,18"
			Rangemax=160
			Rangemin=129
	StruggleBar
		var
			Num=0
			Width=64
			Rangemax=64
			Rangemin=0
		Bottom
			icon='HUDStruggleBar.dmi'
			icon_state="0"
			layer=MOB_LAYER+50
			screen_loc="1,5"
			Rangemax=32
			Rangemin=0
		Top
			icon='HUDStruggleBar2.dmi'
			icon_state="0"
			layer=MOB_LAYER+50
			screen_loc="1,6"
			Rangemax=64
			Rangemin=33
	Air
		icon='circlemeter.dmi'
		screen_loc="18,18"
		var
			Num=0
			Width=88
	ChakraResevoirCircle
		var
			Num=0
			Width=96
			Rangemax=32
			Rangemin=0
		Top1
			icon='HUDResevoirChamber1.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="2,19"
			Rangemax=96
			Rangemin=65
		Top2
			icon='HUDResevoirChamber2.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="1,19"
			Rangemax=96
			Rangemin=65
		Top3
			icon='HUDResevoirChamber3.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="3,19"
			Rangemax=96
			Rangemin=65

		Top4
			icon='HUDResevoirChamber4.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="2,18"
			Rangemax=64
			Rangemin=33
		Top5
			icon='HUDResevoirChamber5.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="1,18"
			Rangemax=64
			Rangemin=33
		Top6
			icon='HUDResevoirChamber6.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="3,18"
			Rangemax=64
			Rangemin=33

		Top7
			icon='HUDResevoirChamber7.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="2,17"
			Rangemax=32
			Rangemin=0
		Top8
			icon='HUDResevoirChamber8.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="1,17"
			Rangemax=32
			Rangemin=0
		Top9
			icon='HUDResevoirChamber9.dmi'
			icon_state="32"
			layer=MOB_LAYER+50
			screen_loc="3,17"
			Rangemax=32
			Rangemin=0

mob
	proc/Update()
		set background = 1
		// Compares the percentage of the
		if(!src.client)
			return
		for(var/obj/HUD/Air/O in src.client.screen)
			O.Num=round((src.Breathe/(100*(1+src.Large_Lungs/2)))*O.Width)
			O.icon_state="[O.Num]"
			if(O.Num<30)
				src<<sound('SFX/LowAir.wav',0,0,0,500)
		for(var/obj/HUD/HealthSegment/O in src.client.screen)
			O.Num = round((src.Vitality/src.Max_Vitality)*O.Width)// each objects, then sets icon
			if(O.Num >= O.Rangemax)                // state accordingly
				O.icon_state = "32"
			if(O.Num <= O.Rangemin)
				O.icon_state = "0"
			if(O.Num < O.Rangemax && O.Num > O.Rangemin)
				var/newnum = O.Num - O.Rangemin
				O.icon_state = "[newnum]"
		for(var/obj/HUD/StaminaSegment/O in src.client.screen)
			O.Num = round((src.Stamina/src.Max_Stamina)*O.Width)// each objects, then sets icon
			if(O.Num >= O.Rangemax)                // state accordingly
				O.icon_state = "32"
			if(O.Num <= O.Rangemin)
				O.icon_state = "0"
			if(O.Num < O.Rangemax && O.Num > O.Rangemin)
				var/newnum = O.Num - O.Rangemin
				O.icon_state = "[newnum]"
		for(var/obj/HUD/ChakraResevoirCircle/O in src.client.screen)
			O.Num = round((src.ChakraResevoir/src.MaxChakraResevoir)*O.Width)// each objects, then sets icon
			if(O.Num >= O.Rangemax)                // state accordingly
				O.icon_state = "32"
			if(O.Num <= O.Rangemin)
				O.icon_state = "0"
			if(O.Num < O.Rangemax && O.Num > O.Rangemin)
				var/newnum = O.Num - O.Rangemin
				O.icon_state = "[newnum]"
		for(var/obj/HUD/StruggleBar/O in src.client.screen)
			if(src.StruggleAgainstDeath>0)
				O.Num = round((src.Struggle/src.StruggleAgainstDeath)*O.Width)// each objects, then sets icon
				if(O.Num >= O.Rangemax)                // state accordingly
					O.icon_state = "32"
				if(O.Num <= O.Rangemin)
					O.icon_state = "0"
				if(O.Num < O.Rangemax && O.Num > O.Rangemin)
					var/newnum = O.Num - O.Rangemin
					O.icon_state = "[newnum]"
			else
				O.icon_state="0"

//Chakra
		for(var/obj/HUD/ChakraCircle/A in src.client.screen)
			if(src.Chakra>src.Max_Chakra*0.95)
				if(istype(A,/obj/HUD/ChakraCircle/Top1/))
					A.icon_state="glow1"
				if(istype(A,/obj/HUD/ChakraCircle/Top2/))
					A.icon_state="glow2"
				if(istype(A,/obj/HUD/ChakraCircle/Top3/))
					A.icon_state="glow3"
				if(istype(A,/obj/HUD/ChakraCircle/Top4/))
					A.icon_state="glow4"
				if(istype(A,/obj/HUD/ChakraCircle/Top5/))
					A.icon_state="glow5"
				if(istype(A,/obj/HUD/ChakraCircle/Top6/))
					A.icon_state="glow6"
				if(istype(A,/obj/HUD/ChakraCircle/Top7/))
					A.icon_state="glow7"
				if(istype(A,/obj/HUD/ChakraCircle/Top8/))
					A.icon_state="glow8"
				if(istype(A,/obj/HUD/ChakraCircle/Top9/))
					A.icon_state="glow9"
			if(src.Chakra>src.Max_Chakra*0.75&&src.Chakra<=src.Max_Chakra*0.95)
				if(istype(A,/obj/HUD/ChakraCircle/Top1/))
					sleep(2);flick("glow1",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top2/))
					sleep(2);flick("glow2",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top3/))
					sleep(2);flick("glow3",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top4/))
					sleep(2);flick("glow4",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top5/))
					sleep(2);flick("glow5",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top6/))
					sleep(2);flick("glow6",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top7/))
					sleep(2);flick("glow7",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top8/))
					sleep(2);flick("glow8",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top9/))
					sleep(2);flick("glow9",A)
			if(src.Chakra>src.Max_Chakra*0.25&&src.Chakra<=src.Max_Chakra*0.75)
				if(istype(A,/obj/HUD/ChakraCircle/Top1/))
					A.icon_state="1"
				if(istype(A,/obj/HUD/ChakraCircle/Top2/))
					A.icon_state="2"
				if(istype(A,/obj/HUD/ChakraCircle/Top3/))
					A.icon_state="3"
				if(istype(A,/obj/HUD/ChakraCircle/Top4/))
					A.icon_state="4"
				if(istype(A,/obj/HUD/ChakraCircle/Top5/))
					A.icon_state="5"
				if(istype(A,/obj/HUD/ChakraCircle/Top6/))
					A.icon_state="6"
				if(istype(A,/obj/HUD/ChakraCircle/Top7/))
					A.icon_state="7"
				if(istype(A,/obj/HUD/ChakraCircle/Top8/))
					A.icon_state="8"
				if(istype(A,/obj/HUD/ChakraCircle/Top9/))
					A.icon_state="9"
			if(src.Chakra<=src.Max_Chakra*0.25&&src.Chakra>0)
				if(istype(A,/obj/HUD/ChakraCircle/Top1/))
					flick("flick1",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top2/))
					flick("flick2",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top3/))
					flick("flick3",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top4/))
					flick("flick4",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top5/))
					flick("flick5",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top6/))
					flick("flick6",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top7/))
					flick("flick7",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top8/))
					flick("flick8",A)
				if(istype(A,/obj/HUD/ChakraCircle/Top9/))
					flick("flick9",A)
			if(src.Chakra<=0)
				if(istype(A,/obj/HUD/ChakraCircle/Top1/))
					A.icon_state="dead1"
				if(istype(A,/obj/HUD/ChakraCircle/Top2/))
					A.icon_state="dead2"
				if(istype(A,/obj/HUD/ChakraCircle/Top3/))
					A.icon_state="dead3"
				if(istype(A,/obj/HUD/ChakraCircle/Top4/))
					A.icon_state="dead4"
				if(istype(A,/obj/HUD/ChakraCircle/Top5/))
					A.icon_state="dead5"
				if(istype(A,/obj/HUD/ChakraCircle/Top6/))
					A.icon_state="dead6"
				if(istype(A,/obj/HUD/ChakraCircle/Top7/))
					A.icon_state="dead7"
				if(istype(A,/obj/HUD/ChakraCircle/Top8/))
					A.icon_state="dead8"
				if(istype(A,/obj/HUD/ChakraCircle/Top9/))
					A.icon_state="dead9"
obj/HUD
	HotKeyZ
		layer=MOB_LAYER+51
		icon='Icons/HUD/LevelHud.dmi'
		mouse_opacity=0
		Slot1Number
			screen_loc="1,16"
			icon_state="1"
		Slot2Number
			screen_loc="1,15"
			icon_state="2"
		Slot3Number
			screen_loc="1,14"
			icon_state="3"
		Slot4Number
			screen_loc="1,13"
			icon_state="4"
		Slot5Number
			screen_loc="1,12"
			icon_state="5"
		Slot6Number
			screen_loc="1,11"
			icon_state="6"
		Slot7Number
			screen_loc="1,10"
			icon_state="7"
		Slot8Number
			screen_loc="1,9"
			icon_state="8"
		Slot9Number
			screen_loc="1,8"
			icon_state="9"
		Slot10Number
			screen_loc="1,7"
			icon_state="0"
	HotKeys
		var/Skillcard
		var/Slot
		icon='Icons/HUD/Skillcards2.dmi'
		icon_state="Empty"
		screen_loc="1,16"
		layer=MOB_LAYER+50
		mouse_opacity=2
		mouse_drop_zone=1
		MouseDown(location,control,params)
			var/list/list_params = params2list(params)
			if(("shift" in list_params))
				var/obj/Slots/Skillcards/A = input("Which Skillcard do you select?") in usr.Techniques + list("Cancel")
				if(A=="Cancel")
					return
				else
					if(A.Delay)
						usr<<"You can't change the slot while you're on delay.";return
					for(var/obj/Slots/Skillcards/C in usr.Techniques)
						if(C.Slot==src.Slot)
							C.Slot=null
					A.Slot=src.Slot
					usr<<"You set [A] to slot [src.Slot]."
					src.icon=A.icon;src.icon_state=A.icon_state
					if(src.Slot>10)
						var/icon/I=new('Skillcards.dmi',"HotKey[src.Slot-10]")
						src.overlays+=I
					else
						var/icon/I=new('Skillcards.dmi',"HotKey[src.Slot]")
						src.overlays+=I

			else
				if(src.Slot&&src.Slot<10)
					usr.Slot(src.Slot)
				else if(src.Slot)
					usr.Slot(src.Slot-10)

		Slot1
			screen_loc="1,16"
			Slot=1

		Slot2
			screen_loc="1,15"
			Slot=2

		Slot3
			screen_loc="1,14"
			Slot=3

		Slot4
			screen_loc="1,13"
			Slot=4

		Slot5
			screen_loc="1,12"
			Slot=5

		Slot6
			screen_loc="1,11"
			Slot=6

		Slot7
			screen_loc="1,10"
			Slot=7

		Slot8
			screen_loc="1,9"
			Slot=8

		Slot9
			screen_loc="1,8"
			Slot=9

		Slot10
			screen_loc="1,7"
			Slot=10

		Slot11
			screen_loc="1,16"
			Slot=11

		Slot12
			screen_loc="1,15"
			Slot=12

		Slot13
			screen_loc="1,14"
			Slot=13

		Slot14
			screen_loc="1,13"
			Slot=14

		Slot15
			screen_loc="1,12"
			Slot=15

		Slot16
			screen_loc="1,11"
			Slot=16

		Slot17
			screen_loc="1,10"
			Slot=17

		Slot18
			screen_loc="1,9"
			Slot=18

		Slot19
			screen_loc="1,8"
			Slot=19

		Slot20
			screen_loc="1,7"
			Slot=20


mob/proc
	AddBasicHud()
//		src.client.screen+=new/obj/Hud/Panel
	//	src.client.screen+=new/obj/Hud/Panel2
		//src.client.screen+=new/obj/HUD/HotKeys
		src.UpdateQuickSlots()
		src.client.screen+=new/obj/HUD/Interface

		src.client.screen+=new/obj/HUD/HealthSegment/Part1
		src.client.screen+=new/obj/HUD/HealthSegment/Part2
		src.client.screen+=new/obj/HUD/HealthSegment/Part3
		src.client.screen+=new/obj/HUD/HealthSegment/Part4
		src.client.screen+=new/obj/HUD/HealthSegment/Part5
		src.client.screen+=new/obj/HUD/StaminaSegment/Part1
		src.client.screen+=new/obj/HUD/StaminaSegment/Part2
		src.client.screen+=new/obj/HUD/StaminaSegment/Part3
		src.client.screen+=new/obj/HUD/StaminaSegment/Part4
		src.client.screen+=new/obj/HUD/StaminaSegment/Part5
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top1
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top2
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top3
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top4
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top5
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top6
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top7
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top8
		src.client.screen+=new/obj/HUD/ChakraResevoirCircle/Top9
		src.client.screen+=new/obj/HUD/ChakraCircle/Top1
		src.client.screen+=new/obj/HUD/ChakraCircle/Top2
		src.client.screen+=new/obj/HUD/ChakraCircle/Top3
		src.client.screen+=new/obj/HUD/ChakraCircle/Top4
		src.client.screen+=new/obj/HUD/ChakraCircle/Top5
		src.client.screen+=new/obj/HUD/ChakraCircle/Top6
		src.client.screen+=new/obj/HUD/ChakraCircle/Top7
		src.client.screen+=new/obj/HUD/ChakraCircle/Top8
		src.client.screen+=new/obj/HUD/ChakraCircle/Top9
		src.client.screen+=new/obj/HUD/StruggleBar/Bottom
		src.client.screen+=new/obj/HUD/StruggleBar/Top

