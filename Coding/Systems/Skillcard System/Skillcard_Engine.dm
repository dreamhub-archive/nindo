obj/Slots
	Skillcards
		var
			tmp/Delay=0
			Uses=0
			Mastered=0
			BunshinAble=1
			NonKeepable=0
			TurnedOn=0

			Slot=null
			Target_Required=0
		icon='Icons/HUD/Skillcards.dmi'
		MouseDrag()
			mouse_drag_pointer=icon(src.icon,src.icon_state)
		MouseDrop(over_object,src_location,over_location,src_control,over_control)
			if(src!=over_object)
				if(src_control=="Main Window.Jutsus"&&over_control=="Main Window.Jutsus"&&over_object)
					usr.Techniques.Swap(usr.Techniques.Find(src),usr.Techniques.Find(over_object))
					usr<<output(src,"[over_control]:[over_location]")
					usr<<output(over_object,"[src_control]:[src_location]")
				else if(src_control=="Main Window.Jutsus"&&over_control=="Main Window.mapwindow"&&istype(over_object,/obj/HUD/HotKeys/))
					var/obj/Slots/Skillcards/A = src
					if(!A)
						return
					else
						if(A.Delay)
							usr<<"You can't change the slot while you're on delay.";return
						for(var/obj/Slots/Skillcards/C in usr.Techniques)
							if(C.Slot==over_object:Slot)
								C.Slot=null
						A.Slot=over_object:Slot
						usr<<"You set [A] to slot [over_object:Slot]."
						//for(var/obj/HUD/HotKeys/Slot1/X in usr.client.screen)
						over_object:icon=A.icon
						over_object:icon_state=A.icon_state
						var/icon/I=new('Skillcards.dmi',"HotKey[over_object:Slot]")
						over_object:overlays+=I
			mouse_drag_pointer = MOUSE_INACTIVE_POINTER
		proc
			Activate(mob/M)
				..()
			Deactivate(mob/M)
				..()
			DelayIt(Time,mob/M,Type="Nin")
				var/Delay=Time
		/*		var/TaijutsuMastery=0
				if(Type=="Tai")
					Delay=Time-TaijutsuMastery
					if(prob(15))
						for(var/obj/Passives/Type_Taijutsu/Taijutsu_Mastery/ASSSD in M.Passives)
							if(ASSSD.Current_Number<ASSSD.Limit)
								ASSSD.Current_Number+=pick(0.01,0.1)
								if(ASSSD.Current_Number>ASSSD.Limit)
									ASSSD.Current_Number=ASSSD.Limit
					if(prob(15))
						for(var/obj/Passives/Type_Taijutsu/AAATaijutsu_Knowledge/ASSSD in M.Passives)
							ASSSD.Current_Number+=1
				if(Type=="Nin")
					Delay=Time-NinjutsuMastery
					if(prob(15))
						for(var/obj/Passives/Type_Ninjutsu/Ninjutsu_Mastery/ASSSD in M.Passives)
							if(ASSSD.Current_Number<ASSSD.Limit)
								ASSSD.Current_Number+=pick(0.01,0.1)
								if(ASSSD.Current_Number>ASSSD.Limit)
									ASSSD.Current_Number=ASSSD.Limit
					if(prob(15))
						for(var/obj/Passives/Type_Ninjutsu/AAANinjutsu_Knowledge/ASSSD in M.Passives)
							ASSSD.Current_Number+=1
				if(Type=="Gen")
					Delay=Time-GenjutsuMastery
					if(prob(15))
						for(var/obj/Passives/Type_Genjutsu/Genjutsu_Mastery/ASSSD in M.Passives)
							if(ASSSD.Current_Number<ASSSD.Limit)
								ASSSD.Current_Number+=pick(0.01,0.1)
								if(ASSSD.Current_Number>ASSSD.Limit)
									ASSSD.Current_Number=ASSSD.Limit
					if(prob(15))
						for(var/obj/Passives/Type_Genjutsu/AAAGenjutsu_Knowledge/ASSSD in M.Passives)
							ASSSD.Current_Number+=1
				if(M.Clan=="Fuuma")
					Delay=Delay*0.5*/
				src.Delay=1
				src.overlays-='Icons/HUD/Skillcards2.dmi';src.overlays-='Icons/HUD/Skillcards2.dmi';src.overlays-='Icons/HUD/Skillcards2.dmi'
				src.overlays+='Icons/HUD/Skillcards2.dmi'
				if(M.client)
					if(Slot==1)
						for(var/obj/HUD/HotKeys/Slot1/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==2)
						for(var/obj/HUD/HotKeys/Slot2/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==3)
						for(var/obj/HUD/HotKeys/Slot3/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==4)
						for(var/obj/HUD/HotKeys/Slot4/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==5)
						for(var/obj/HUD/HotKeys/Slot5/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==6)
						for(var/obj/HUD/HotKeys/Slot6/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==7)
						for(var/obj/HUD/HotKeys/Slot7/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==8)
						for(var/obj/HUD/HotKeys/Slot8/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==9)
						for(var/obj/HUD/HotKeys/Slot9/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==10)
						for(var/obj/HUD/HotKeys/Slot10/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==11)
						for(var/obj/HUD/HotKeys/Slot11/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==12)
						for(var/obj/HUD/HotKeys/Slot12/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==13)
						for(var/obj/HUD/HotKeys/Slot13/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==14)
						for(var/obj/HUD/HotKeys/Slot14/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==15)
						for(var/obj/HUD/HotKeys/Slot15/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==16)
						for(var/obj/HUD/HotKeys/Slot16/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==17)
						for(var/obj/HUD/HotKeys/Slot17/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==18)
						for(var/obj/HUD/HotKeys/Slot18/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==19)
						for(var/obj/HUD/HotKeys/Slot19/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
					if(Slot==20)
						for(var/obj/HUD/HotKeys/Slot20/A in M.client.screen)
							A.overlays-='Icons/HUD/Skillcards2.dmi'
							A.overlays+='Icons/HUD/Skillcards2.dmi'
				spawn(Delay)
					src.Delay=0
					src.overlays-='Icons/HUD/Skillcards2.dmi'
					if(M.client)
						if(Slot==1)
							for(var/obj/HUD/HotKeys/Slot1/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==2)
							for(var/obj/HUD/HotKeys/Slot2/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==3)
							for(var/obj/HUD/HotKeys/Slot3/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==4)
							for(var/obj/HUD/HotKeys/Slot4/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==5)
							for(var/obj/HUD/HotKeys/Slot5/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==6)
							for(var/obj/HUD/HotKeys/Slot6/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==7)
							for(var/obj/HUD/HotKeys/Slot7/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==8)
							for(var/obj/HUD/HotKeys/Slot8/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==9)
							for(var/obj/HUD/HotKeys/Slot9/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==10)
							for(var/obj/HUD/HotKeys/Slot10/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==11)
							for(var/obj/HUD/HotKeys/Slot11/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==12)
							for(var/obj/HUD/HotKeys/Slot12/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==13)
							for(var/obj/HUD/HotKeys/Slot13/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==14)
							for(var/obj/HUD/HotKeys/Slot14/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==15)
							for(var/obj/HUD/HotKeys/Slot15/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==16)
							for(var/obj/HUD/HotKeys/Slot16/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==17)
							for(var/obj/HUD/HotKeys/Slot17/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==18)
							for(var/obj/HUD/HotKeys/Slot18/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==19)
							for(var/obj/HUD/HotKeys/Slot19/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
						if(Slot==20)
							for(var/obj/HUD/HotKeys/Slot20/A in M.client.screen)
								A.overlays-='Icons/HUD/Skillcards2.dmi'
		Click()
			if(src.Target_Required)
				usr.Target()
				if(usr.ntarget)
					src.DelayIt(15,usr);return
			if(src.TurnedOn)
				src.TurnedOn=0
				src.Deactivate(usr)
				return
			if(src.Delay>0)
				usr<<sound('SFX/click2.wav',0,0,1);return
			if(src.BunshinAble)
				if(usr.KBunshinOn)
					var/A=usr.controlled
					usr=A
				else
					usr=usr
	/*		if(usr.InKageMane)
				for(var/mob/M in world)
					if(M&&M.caughtby=="[O]"&&M!=O)
						if(M.FrozenBind=="Mane")
							for(var/obj/Slots/Skillcards/A in M.Techniques)
								if(A.type==src.type*/
			src.Activate(usr)
			..()
mob/proc/Slot(N as num)
	var/SLOT=N+(10*(text2num(usr.SlotYourOn)-1))
	for(var/obj/Slots/Skillcards/A in usr.Techniques)
		if(A.Slot==SLOT)
			if(A.Target_Required)
				if(!usr.target)
					A.DelayIt(15,usr,"None");return
			if(A.TurnedOn)
				A.TurnedOn=0
				A.Deactivate(usr)
				return
			if(A.BunshinAble)
				if(usr.KBunshinOn)
					var/C=usr.controlled
					usr=C
				else
					usr=usr
			if(usr.knockedout)
	//			if((istype(A,/obj/SkillCards/CursedSealActivation)))
	//				usr<<"You use the cursed seal to revive yourself."
	//			else if((istype(A,/obj/SkillCards/BodyShedding)))
	//				usr<<"You shed your skin reviving yourself."
	//			else if((!(istype(A,/obj/SkillCards/BodyShedding)))||(!(istype(A,/obj/SkillCards/CursedSealActivation))))
				usr<<"Not now."
				return
			if(usr.firing||usr.Dead||usr.FrozenBind=="Dead"||usr.DoingPalms&&src.name!="128 Palms")
				if(src.name!="Spiked Sand Manipulation"&&src.name!="Sand Manipulation")
					usr<<"Not now."
					return
			if(usr.Status=="Asleep")
				usr<<"You're consumed with drowzy, beautiful sleep. Mmm, amazing."
			if(A.Delay)
				usr<<output("You must wait to use this technique.","Attack")
				return
			A.Activate(usr)

mob/var/tmp/SlotYourOn="1"
mob/proc/UpdateQuickSlots()
	for(var/obj/HUD/HotKeys/ABAB in src.client.screen)
		del(ABAB)
	if(src.SlotYourOn=="1")
		var/number=1
		while(number<=10)
			var/Type=text2path("/obj/HUD/HotKeys/Slot[number]")
			if(Type)
				var/A=new Type
				for(var/obj/Slots/Skillcards/C in src.Techniques)
					if(C.Slot==number)
						A:icon=C.icon;A:icon_state=C.icon_state;A:overlays=C.overlays
						var/icon/I=new('Icons/HUD/Skillcards.dmi',"HotKey[A:Slot]")
						A:overlays+=I
				src.client.screen+=A
			number++

	if(src.SlotYourOn=="2")
		var/number=11
		while(number<=20)
			var/Type=text2path("/obj/HUD/HotKeys/Slot[number]")
			if(Type)
				var/A=new Type
				for(var/obj/Slots/Skillcards/C in src.Techniques)
					if(C.Slot==number)
						A:icon=C.icon;A:icon_state=C.icon_state;A:overlays=C.overlays
						var/icon/I=new('Skillcards.dmi',"HotKey[A:Slot-10]")
						A:overlays+=I
				src.client.screen+=A
			number++
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot1Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot2Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot3Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot4Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot5Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot6Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot7Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot8Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot9Number
	src.client.screen+=new/obj/HUD/HotKeyZ/Slot10Number



obj/MusicStuff
	Note
		icon='Note.png'
//		icon='Tune.dmi'
//		icon_state="Note"
		layer=MOB_LAYER+1
		New()
			..()
			src.pixel_x+=rand(2,32)
			src.pixel_y+=rand(16,32)
			spawn()
				while(src)
					src.pixel_y+=rand(1,2)
					src.pixel_x+=rand(-1,1)
					sleep(1)
			spawn(15)
				del(src)

mob/verb
	ChangeSlot()
		set hidden=1
		if(usr.SlotYourOn=="1")
			usr.SlotYourOn="2"
			usr.UpdateQuickSlots()
			return
		if(usr.SlotYourOn=="2")
			usr.SlotYourOn="1"
			usr.UpdateQuickSlots()
			return
	Slot1()
		set hidden=1
		if(usr.PlayMusicMode=="Guitar")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('GuitarDNote.wav',50,10)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			flick("One-HandedSlash1",usr)
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Harp")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('HarpDNote.wav',50,16)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Ocarina"||usr.PlayMusicMode=="Flute")
			if(usr.StrumDelay)
				return
			if(usr.PlayMusicMode=="Ocarina")
				usr.SoundEngine('OcarinaDNote.wav',50,21)
			if(usr.PlayMusicMode=="Flute")
				usr.SoundEngine('FluteDNote.wav',50,26)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==1)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==11)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot2()
		set hidden=1
		if(usr.PlayMusicMode=="Guitar")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('GuitarFNote.wav',50,11)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			flick("One-HandedSlash1",usr)
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Harp")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('HarpFNote.wav',50,16)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Ocarina"||usr.PlayMusicMode=="Flute")
			if(usr.StrumDelay)
				return
			if(usr.PlayMusicMode=="Ocarina")
				usr.SoundEngine('OcarinaFNote.wav',50,22)
			if(usr.PlayMusicMode=="Flute")
				usr.SoundEngine('FluteFNote.wav',50,27)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==2)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==12)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot3()
		set hidden=1
		if(usr.PlayMusicMode=="Guitar")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('GuitarANote.wav',50,12)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			flick("One-HandedSlash1",usr)
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Harp")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('HarpANote.wav',50,17)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Ocarina"||usr.PlayMusicMode=="Flute")
			if(usr.StrumDelay)
				return
			if(usr.PlayMusicMode=="Ocarina")
				usr.SoundEngine('OcarinaANote.wav',50,23)
			if(usr.PlayMusicMode=="Flute")
				usr.SoundEngine('FluteANote.wav',50,28)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==3)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==13)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot4()
		set hidden=1
		if(usr.PlayMusicMode=="Guitar")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('GuitarBNote.wav',50,14)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			flick("One-HandedSlash1",usr)
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Harp")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('HarpBNote.wav',50,18)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Ocarina"||usr.PlayMusicMode=="Flute")
			if(usr.StrumDelay)
				return
			if(usr.PlayMusicMode=="Ocarina")
				usr.SoundEngine('OcarinaBNote.wav',50,24)
			if(usr.PlayMusicMode=="Flute")
				usr.SoundEngine('FluteBNote.wav',50,29)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==4)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==14)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot5()
		set hidden=1
		if(usr.PlayMusicMode=="Guitar")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('GuitarD2Note.wav',50,15)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			flick("One-HandedSlash1",usr)
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Harp")
			if(usr.StrumDelay)
				return
			usr.SoundEngine('HarpD2Note.wav',50,20)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		if(usr.PlayMusicMode=="Ocarina"||usr.PlayMusicMode=="Flute")
			if(usr.StrumDelay)
				return
			if(usr.PlayMusicMode=="Ocarina")
				usr.SoundEngine('OcarinaD2Note.wav',50,25)
			if(usr.PlayMusicMode=="Flute")
				usr.SoundEngine('FluteD2Note.wav',50,30)
			var/obj/MusicStuff/Note/A=new();A.loc=src.loc
			usr.StrumDelay=1;spawn(3) usr.StrumDelay=0
			return
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==5)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==15)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot6()
		set hidden=1
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==6)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==16)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot7()
		set hidden=1
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==7)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==17)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot8()
		set hidden=1
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==8)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==18)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot9()
		set hidden=1
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==9)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==19)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
	Slot10()
		set hidden=1
		for(var/obj/Slots/Skillcards/A in usr.Techniques)
			if(usr.SlotYourOn=="1")
				if(A.Slot==10)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)
			if(usr.SlotYourOn=="2")
				if(A.Slot==20)
					if(A.TurnedOn)
						A.TurnedOn=0
						A.Deactivate(usr)
						return
					if(A.Delay>0)
						usr<<sound('SFX/click2.wav',0,0,1);return
				/*	if(A.BunshinAble)
						if(usr.KBunshinOn)
							var/C=usr.controlled
							usr=C
						else
							usr=usr*/
					A.Activate(usr)

mob/proc/ReupdateTechniques()
//	set background = 1
//	src.GiveStartingPassives()
	if(!src.client)
		return
	var/X=0
	for(var/obj/Slots/Skillcards/O in src.Techniques)//Loop through all the items in the players contents
		winset(src, "Main Window.Jutsus", "current-cell=1,[++X]")	//Add multiple cells horizontally for each obj
		src << output(O, "Main Window.Jutsus")//S
mob/proc/Give_Skillcard(Skillcard)//Adds to Potential Passives. Quick and easy.
	var/list/A=src.Techniques
	var/C = Skillcard
	var/T = text2path("/obj/Slots/Skillcards/[C]")
	var/obj/Slots/Skillcards/O = new T
	var/found=0
	for(var/obj/Slots/Skillcards/P in A)
		if(P.type==O.type)
			found=1
	if(found)
		return
	else
		src.Techniques+=O