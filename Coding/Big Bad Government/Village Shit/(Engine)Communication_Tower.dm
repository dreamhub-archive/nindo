mob/var/tmp
	list/Silenced=list("")

	Communication=0
var/towers[] = list()
obj/Communication_Tower
	icon='Icons/Map/Turfs/Cityscape.dmi'//Placeholder
	icon_state="Cemetary7"//Placeholder
	density=1
	New()
		spawn(1)
			towers += src
	var
		Village=""
		BeingCaptured=0
		CapturedBy=""
		Delayed=0
	verb/Command()
		set src in oview(1)
		set name="Command"
		set hidden=1
		if(usr.Communication)
			return
		if(src.Village==usr.Village)
			usr<<"This tower was captured by [CapturedBy]. His chakra is integrated into its network.";return
		if(src.Delayed)
			usr<<"The chakra is integrated into this system pretty well. You can't seem to break it! You'll have to wait for it to stabilize.";return
		if(!usr.knockedout||usr.firing)
			usr.Communication=1
			usr.Handseals(40)
			if(usr.HandsSlipped)
				usr.Communication=0;return
			usr<<"You place your hand on the Village Tower."
			if(!usr.VillageGPS)
				usr<<"Your Village GPS has to be on to use this or something for the Tower to sync.";usr.Communication=0;return
			usr<<"Hold your hands on here for 30 seconds, and you'll take over the Tower. You can press Z or X to cancel."
			usr.Communication=2;usr.Frozen=1;usr.firing=1;usr.icon_state="blast"
			var/Timer=30
			src.BeingCaptured++
			var/d=src.BeingCaptured
			while(usr.Communication==2&&usr.icon_state=="blast"&&src.BeingCaptured==d)
				if(src.BeingCaptured!=d)
					usr<<"The system is being short circuited by multiple Chakras affecting it. You've been shocked by the chakra circuits!"
					usr.Chakra-=1000;usr.Vitality-=400;usr.Stamina-=400;usr.Communication=0
				usr.Chakra-=10
				if(!usr.VillageGPS)
					usr<<"You've lost the way to sync with the Tower!";usr.Communication=0
				if(usr.knockedout)
					usr.Communication=0
				Timer--
				if(Timer==0)
					usr.Communication=0
				sleep(10)
			usr.Frozen=0;usr.firing=0;usr.icon_state="";usr.Communication=0
			if(Timer<=0)
				usr<<"You sucessfully have taken over the Tower!";src.Village=usr.Village;src.CapturedBy="[usr.name]"
				usr<<"You've gained 20 Passive Points!";usr.PassivePoints+=20;usr.bmission++
				usr.VMorale+=4
				for(var/mob/M in world)
					for(var/obj/Communication_Tower/B in towers)
						if(B.Village==usr.Village&&B.z==M.z)
							if(M.VillageGPS)
								var/duhname=""
								for(var/obj/map_name/O in map_names)
									if(O.z == usr.z)
										duhname=O.name
								if(duhname=="")
									duhname=usr.z
								M<<"<font color = #BB0EDA>Village Information:</font> The tower at map at land [duhname] has been caught!"
				src.Delayed=1;src.BeingCaptured=0
				spawn(18000)//30 Minutes
					src.Delayed=0
mob/Village/verb
	Village_Say(msg as text)
		set category="Village"
		set name="Village Say"
		if(!usr.VillageGPS)
			usr<<"You need to turn on your Village GPS system with Village Options first!";return
		if(usr.name in Silenced)
			return
		if(spamcheck == TRUE)//if the player is spamming
			usr << "Spam rate exceeded please wait a moment and try again!"//tell him to wait for a second
			return //stop it from sending
		else//if the message is ok to send
			usr.spamcheck()//check for spam
			msg=cuttext(msg)
			var/NoCommunicationTower=0
			for(var/obj/Communication_Tower/A in towers)
				if(A.Village==usr.Village&&A.z==usr.z)
					NoCommunicationTower=1
					for(var/mob/M in world)
						for(var/obj/Communication_Tower/B in towers)
							if(B.Village==usr.Village&&B.z==M.z&&M.Village==usr.Village)
								if(M.VillageGPS)
									var/Ar=usr.rank
									if(Ar=="Special Jounin")
										Ar="S.Jounin"
									if(usr.Village=="Leaf")
										M<<"<font color = green><font size= 2>(Vsay)([Ar])<font size= 1> - <font color=#00FF00><b>[usr]: [wordfilter(msg)]"
									if(usr.Village=="Rock")
										M<<"<font color = green><font size= 2>(Vsay)([Ar])<font size= 1> - <font color=#CD5555><b>[usr]: [wordfilter(msg)]"
									if(usr.Village=="Rain")
										M<<"<font color = green><font size= 2>(Vsay)([Ar])<font size= 1> - <font color=#00FFFF><b>[usr]: [wordfilter(msg)]"
									if(usr.Village=="Sound")
										M<<"<font color = green><font size= 2>(Vsay)([Ar])<font size= 1> - <font color=#C0C0C0><b>[usr]: [wordfilter(msg)]"
									if(usr.Village=="Cloud")
										M<<"<font color = green><font size= 2>(Vsay)([Ar])<font size= 1> - <font color=#FDD017><b>[usr]: [wordfilter(msg)]"
			if(!NoCommunicationTower)
				usr<<"There's no signal. Possibly look for a Communication Tower nearby, or else you won't be able to recieve or send messages to your allies.";return
			if(log)//if logging is turned on
				text2file("[time2text(world.realtime)]:[usr] says, [msg]","Saylog.txt") // add it to the log