atom/movable/var
	xco=0
	yco=0
	zco=0
	view=9
mob/var/tmp
	PlayerAlreadyLoggedIn=0
	cansave=0

mob
	proc
		AutoSave()
			if(src.cansave)
				src<<"Your character is auto saving..."
				src.SaveK()
				src<<"Your character has finished saving..."
				spawn(3000)
					src.AutoSave()
mob/proc/SaveK()
	if(src.cansave)
		var/firstletter=copytext(src.ckey, 1, 2)
		var/savefile/F = new("Saves/[firstletter]/[src.ckey].sav")
		src.xco = src.x
		src.yco = src.y
		src.zco = src.z
		Write(F)
mob
	proc
		LoadPlayer()
			for(var/obj/CreationScreen/NewGame/A in usr.client.screen)
				del(A)
			for(var/obj/CreationScreen/DelGame/C in usr.client.screen)
				del(C)
			for(var/obj/CreationScreen/LoadGame/B in usr.client.screen)
				del(B)
			var/firstletter=copytext(src.ckey, 1, 2)
			if(fexists("Saves/[firstletter]/[src.ckey].sav"))
				var/savefile/F = new("Saves/[firstletter]/[src.ckey].sav")
				Read(F)
				src.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE
				src.client.eye=src
		/*		if(src.GM)
					switch(input(src,"Do you want to announce your arrival?") in list("Yes","No"))
						if("Yes")
							world<<"<font size=1><font color=red><B>Info: <font color=white>[src.HandleName]([src.key]) has logged in."
						if("No")
							src<<"No one knows you logged in...woohoo!"
				else*/
				world<<"<font size=1><font color=red><B>Info: <font color=white>[src.HandleName]([src.key]) has logged in."
				src.loc = locate(xco,yco,zco)
				//if(src.FrozenBind!="")
				//	if(src.FrozenBind=="Dead"&&!src.Dead)
				//		src<<"<b>You have death avoided by logging out before the 2 minutes was up. You will recieve an automatic 2 minute jail.</b>"
				//		spawn(1) PlayerJail(src,"Death Avoid: Logged out to avoid hospital wait",1200);src.FrozenBind="";src.Dead=0;src.sight&=~(SEE_SELF|BLIND)
				//	else if(src.Dead||src.knockedout)
				//		src<<"<b>You logged out while dead or knocked out, and that is a death avoid. You will recieve an automatic 5 minute jail.</b>"
				//		spawn(1) PlayerJail(src,"Death Avoid: Logged out while Dead or Knocked out",3000);src.FrozenBind="";src.Dead=0;src.knockedout=0;src.sight&=~(SEE_SELF|BLIND)
				//else if(src.Dead||src.knockedout)
				//	src<<"<b>You logged out while dead or knocked out, and that is a death avoid. You will recieve an automatic 5 minute jail.</b>"
				//	spawn(1) PlayerJail(src,"Death Avoid: Logged out while Dead or Knocked out",3000);src.FrozenBind="";src.Dead=0;src.knockedout=0;src.sight&=~(SEE_SELF|BLIND)
				src.view=9
				client.view=src.view
				if(src.invisibility>0)
					src.invisibility=0
				src.cansave=1
				src.PlayerAlreadyLoggedIn=1
				src.sight &= ~BLIND
				src.Check()
			//	src.CHECK()
				src.HungerAd(src)
				src.ThirstAd(src)
			//	for(var/obj/CreationScreen/NewGame/A in usr.client.screen)
			//		del(A)
			//	for(var/obj/CreationScreen/DelGame/C in usr.client.screen)
			//		del(C)
			//	for(var/obj/CreationScreen/LoadGame/B in usr.client.screen)
			//		del(B)
			else
				src<<"You don't have a saved file."
				return

turf/Load
	density = 1
	layer = 999
	Click()
		usr<<sound('SFX/click1.wav',0)
		usr.LoadPlayer()
turf/Quit
	density = 1
	layer = 999
	Click()
		usr<<sound('SFX/click2.wav',0)
		del(usr)
turf/Delete
	density = 1
	layer=999
	Click()
		usr<<sound('SFX/click1.wav',0)
		usr.DeleteChar()

client/var/Creating=0


mob
	proc
		DeleteChar()
			if(!src.client)
				return
			var/firstletter=copytext(src.ckey, 1, 2)
			if(fexists("Saves/[firstletter]/[src.ckey].sav"))
				var/sure=alert(src,"Are you sure you want to delete your character?","Confirmation","Yes","No")
				if(sure=="Yes")
					sleep(0)
					src<<sound('SFX/click1.wav',0)
					fdel("Saves/[firstletter]/[src.ckey].sav")
					src << "Character Deleted"
				else
					src << "Canceled deleting '[src.key].sav'"
					src<<sound('SFX/click2.wav',0)
			else
				src<< "You do not have a character saved on this server."
				src<<sound('SFX/click2.wav',0)
client
	Del()
		..()
		del(mob)
		return ..()