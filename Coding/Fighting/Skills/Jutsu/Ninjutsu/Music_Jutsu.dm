mob/var/tmp
	PlayMusicMode=""

	StrumDelay=0
mob/proc/GuitarPlaying()
	if(src.PlayMusicMode=="Guitar")
		src.PlayMusicMode="";src.icon_state="";src.Frozen=0;src.firing=0
		src.overlays-='Icons/Player/Weapons/Guitar/Guitar_Back.dmi';return
	var/HaveGuitar=0
	for(var/obj/Inventory/Items/Instruments/Acoustic_Guitar/D in src.Items)
		HaveGuitar=1
	if(!HaveGuitar)
		usr<<"You don't have a Guitar you can play...";return
	else
		src.PlayMusicMode="Guitar";src.Frozen=1;src.firing=1
		src.overlays-='Icons/Player/Weapons/Guitar/Guitar_Back.dmi'
		src.overlays+='Icons/Player/Weapons/Guitar/Guitar_Back.dmi'
mob/proc/OcarinaPlaying()
	if(src.PlayMusicMode=="Ocarina")
		src.PlayMusicMode="";src.icon_state="";src.Frozen=0;src.firing=0
		src.overlays-='Icons/Player/Weapons/Guitar/Ocarina.dmi';return
	var/HaveGuitar=0
	for(var/obj/Inventory/Items/Instruments/Ocarina/D in src.Items)
		HaveGuitar=1
	if(!HaveGuitar)
		usr<<"You don't have a Ocarina you can play...";return
	else
		src.PlayMusicMode="Ocarina";src.Frozen=1;src.firing=1
		src.overlays-='Icons/Player/Weapons/Guitar/Ocarina.dmi'
		src.overlays+='Icons/Player/Weapons/Guitar/Ocarina.dmi'
		src.icon_state="Flute-Play"
mob/proc/FlutePlaying()
	if(src.PlayMusicMode=="Flute")
		src.PlayMusicMode="";src.icon_state="";src.Frozen=0;src.firing=0
		src.overlays-='Icons/Player/Weapons/Guitar/Flute.dmi';return
	var/HaveGuitar=0
	for(var/obj/Inventory/Items/Instruments/Flute/D in src.Items)
		HaveGuitar=1
	if(!HaveGuitar)
		usr<<"You don't have a Flute you can play...";return
	else
		src.PlayMusicMode="Flute";src.Frozen=1;src.firing=1
		src.overlays-='Icons/Player/Weapons/Guitar/Flute.dmi'
		src.overlays+='Icons/Player/Weapons/Guitar/Flute.dmi'
		src.icon_state="Flute-Play"
mob/proc/HarpPlaying()
	if(src.PlayMusicMode=="Harp")
		src.PlayMusicMode="";src.icon_state="";src.Frozen=0;src.firing=0
		src.overlays-='Icons/Player/Weapons/Guitar/Harp.dmi';return
	var/HaveGuitar=0
	for(var/obj/Inventory/Items/Instruments/Harp/D in src.Items)
		HaveGuitar=1
	if(!HaveGuitar)
		usr<<"You don't have a Harp you can play...";return
	else
		src.PlayMusicMode="Harp";src.Frozen=1;src.firing=1
		src.overlays-='Icons/Player/Weapons/Guitar/Harp.dmi'
		src.overlays+='Icons/Player/Weapons/Guitar/Harp.dmi'
		src.icon_state="Controlling"