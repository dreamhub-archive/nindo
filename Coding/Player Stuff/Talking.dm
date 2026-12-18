var/list/tags = list("<font") // the list to ban html tags!
//////////////////////
//Do not touch the////
//Following code!/////
//////////////////////

mob/var/tmp/spamcheck = 0
client/var/
	const
		DENYMSG = "You were denied permission to log in because another person with the same ip address is logged in!"
		BOOTMSG = "You were booted for multi play!"
var/Banned_Ip_list[0]
var/log = 0
mob/proc/filter_(T as text, var/list/L)
	for(var/O in L)
		if(findtext(T,O))
			return TRUE
mob/proc/spamcheck()
	if(src.spamcheck >= 5)
		return TRUE
	else
		src.spamcheck += 1
		spawn(10)
		src.spamcheck -= 1

proc/ipban(address)
	if(!Banned_Ip_list.Find(address) && address &&address!="localhost" &&address!="127.0.0.1")
		Banned_Ip_list.Add(address)



proc/scan(mob/M in world)
	var/mob/player
	for(player in world)
		if(player.client && player != M)
			return TRUE
			break
		else
			return
mob/proc/boot()
	del(src)
mob
	proc
		bannedwords()
			src << "A admin has banned one of the words you used for some reason!"

var/Error_Message = "<tt><font color = red>"

client
	proc
		E_Spam(T)
			if(length(T) > 200) T = copytext(T, 1, 200) + " - - -"
			var/search = list("\n")
			for(var/c in search)
				var/pos = findText(T,c)
				while(pos)
					T = "[copytext(T,1,pos)] [copytext(T,pos+1)]"
					pos = findText(T,c,pos)

//above gets rid of the nasty html <br> in text form, and limits text to 200 characters!
//// Prevents people from using HTML
			T = html_encode(T)
			return T



var
	list
		// Filters
		profanity = list("fuck","bitch","cunt","slut"," ass","pussy","cum","masturbate","masturbation","nigger","whore"," tits","tit","penis","dildo","cock","fag","faggot","bastard","dick","boob","nigga","asshole","shit","sex","chink","beaner")		// Add words that should be filtered here
		profanityfix = list("****","*****","****","****"," ***","*****","***","**********","************","******","*****","****","***","*****","*****","****","***","******","*******","****","****","*****","*******","****","***","*****","******")	// Add replacements to the filtered words
		// Note: Filtered words that may be found in safe words(ex. ass/class) should have a space before
		// and after the word ex. ass should be " ass " so it will only be filtered as a seperate word
		// otherwise it filters class into cl*** and assets into ***ets

		slang = list(" plx "," plz "," pls "," u "," o "," rly "," 1337 "," l33t ","leet"," sure ","ionno","coulda","woulda","nuu","nyuu"," nyu "," nu "," phail "," yoo ","y00","lemme","dunno"," im "," dont "," cya "," ya ")				// I like to seperate slang from swear words
		slangfix = list("please","please","please"," you "," oh "," really "," cool "," cool "," cool "," surely "," I don't know "," could of "," would of "," no "," no "," no "," no "," fail "," you "," you "," let me "," don't know "," i'm "," don't "," see you "," you ")

proc
	wordfilter(m as text)
		var/p
		m = " " + copytext(m,1) + " "
	// Profanity
		if(profanity.len)
			for(var/i=1,i<=profanity.len,i++)
				p = findtext(m,profanity[i])
				while(p)
					m = copytext(m,1,p) + profanityfix[i] + copytext(m,p+length(profanity[i]))
					p = findtext(m,profanity[i])
	// Slang fixes
		if(slang.len)
			for(var/i=1,i<=slang.len,i++)
				p = findtext(m,slang[i])
				while(p)
					m = copytext(m,1,p) + slangfix[i] + copytext(m,p+length(slang[i]))
					p = findtext(m,slang[i])
		return m




proc
	cuttext(msg as text)
		if(msg)
			if(length(msg)>400)
				msg = copytext(msg,1,400) + "...."
		return msg
mob/var/tried_to_repeat

var
	list/MuteList = list()
mob/var/tmp/spam
mob/var/tmp/last
mob/GainedAfterLogIn/verb/OOC(msg as text)
	set desc = "Say something to everyone in the game"
	set name = "OOC"
	if(!OOCEnabled)
//		if(!(src.key in OwnerGodsDude)&&!(src.key in Admin))
		usr<<"OOC is currently disabled."
		sleep(1)
		return
	if(usr.HandleName==null||usr.HandleName==""||length(usr.HandleName)>20)
		usr<<"Please change your OOC name.";return
	msg = client.E_Spam(msg)//spam protect
	if(msg == src.last)//if the thing they said last was the same thing
		usr << "I tried to repeat the same thing!"//turns it into this
		src.tried_to_repeat += 1//tried to repeat here
		if(src.tried_to_repeat >= 1)//if they did it more than once
			src << "[Error_Message]Sorry, No Spamming."//they get a no spamming message
			src.spam += 1//spam goes up
			if(src.spam == 3)//if their spam is 3
				world << "[Error_Message][src] has been auto-booted for spamming."//they get auto booted!
				src.spam=0
				del(src)
		return
	else
		src.spam=0
	var/list/L
	L = list("font size","font color")
	for(var/H in L)
		if(findtext(msg,H))
			alert(usr,"Not Allowed!")
			return

	if(usr.ckey in MuteList)
		alert(usr,"You are muted!")
		return
	if(findtext(msg,"byond://")||findtext(msg,"www.byond.com/games/"))
		usr<<"If you want to advertise, advertise on the forums. http://z8.invisionfree.com/NarutoFinalFight/index.php?act=idx"
		return
	else //if it checks out
		if(spamcheck == TRUE)//if the player is spamming
			usr << "Spam rate exceeded please wait a moment and try again!"//tell him to wait for a second
			return //stop it from sending
		else//if the message is ok to send
			usr.spamcheck()//check for spam
			msg=cuttext(msg)
			if(log)//if logging is turned on
				text2file("(((((OOC)))))[time2text(world.realtime)]:[usr] says, [msg]","log.txt") // add it to the log
	for(var/mob/M in world)
		if(src.key=="muffinflakesaresweetdude")
			M<<"<font color = green><font size= 2>(DaRkO)<font size= 1> - [usr.HandleName]:<font color=silver> [msg]"
		else
			M << "<font color = green><font size= 2>([usr.key])<font size= 1> - [usr.HandleName]:<font color=silver> [msg]"

	src.last = msg//makes last = t
mob/var/tmp/HelpSayToggle=0
mob/GainedAfterLogIn/verb/Toggle_Help_Say()
	if(usr.HelpSayToggle)
//		if(usr.MemberRank=="Helper Lv.1"||usr.MemberRank=="Helper Lv.2"||usr.MemberRank=="Helper Lv.3")
//			usr<<"You can't turn off your Helper Say.";return
		usr.HelpSayToggle=0
		usr<<"You turn off Help Say.";return
	else
		usr.HelpSayToggle=1;usr<<"You turn on Help Say.";return

mob/GainedAfterLogIn/verb/Help_Say(msg as text)
	set desc = "Say something to everyone in the game"
	set name = "Help Say"
	if(usr.HandleName==null||usr.HandleName==""||length(usr.HandleName)>20)
		usr<<"Please change your OOC name.";return
	msg = client.E_Spam(msg)//spam protect
	if(msg == src.last)//if the thing they said last was the same thing
		usr << "I tried to repeat the same thing!"//turns it into this
		src.tried_to_repeat += 1//tried to repeat here
		if(src.tried_to_repeat >= 1)//if they did it more than once
			src << "[Error_Message]Sorry, No Spamming."//they get a no spamming message
			src.spam += 1//spam goes up
			if(src.spam == 3)//if their spam is 3
				world << "[Error_Message][src] has been auto-booted for spamming."//they get auto booted!
				src.spam=0
				del(src)
		return
	else
		src.spam=0
	var/list/L
	L = list("font size","font color")
	for(var/H in L)
		if(findtext(msg,H))
			alert(usr,"Not Allowed!")
			return
	if(usr.ckey in MuteList)
		alert(usr,"You are muted!")
		return
	if(findtext(msg,"byond://")||findtext(msg,"www.byond.com/games/"))
		usr<<"If you want to advertise, advertise on the forums. http://z8.invisionfree.com/NarutoFinalFight/index.php?act=idx"
		return
	if(!worldC)
		alert(usr,"An admin has turned off world chat.")
		return
	else //if it checks out
		if(spamcheck == TRUE)//if the player is spamming
			usr << "Spam rate exceeded please wait a moment and try again!"//tell him to wait for a second
			return //stop it from sending
		else//if the message is ok to send
			usr.spamcheck()//check for spam
			msg=cuttext(msg)
			if(log)//if logging is turned on
				text2file("(((((Help_Say)))))[time2text(world.realtime)]:[usr] says, [msg]","helpsaylog.txt") // add it to the log
	for(var/mob/M in world)
		if(M.HelpSayToggle)
			M << "<font color = yellow><font size= 2><font size= 1> - [usr.key]: [msg]"

	src.last = msg

mob/GainedAfterLogIn
	verb
		Whisper(msg as text)
			if(usr.ckey in MuteList)
				return
			if(src.bcontrolled)
				src<<"You can't speak...You're being controlled!";return
			if(src.KBunshinOn||src.TakenOverBody)
				usr=src.controlled
			else
				usr=src
			if(spamcheck == TRUE)//if the player is spamming
				usr << "Spam rate exceeded please wait a moment and try again!"//tell him to wait for a second
				return //stop it from sending
			else//if the message is ok to send
				usr.spamcheck()//check for spam
				msg=cuttext(msg)
				for(var/mob/M in viewers(2,usr))
					if(istype(M,/mob/Clones/))
						var/mob/Clones/MX=M
						if(MX.CloneType=="KBunshin"||MX.CloneType=="TKageBunshin")
							var/mob/U=M.Owner
							if(findtext(usr.name,msg)) //If your name is in your text... (This is very sensitive, it must be their exact name.)
								if(U != usr)
									if(!(usr.name in U.namesknown)) //If they don't know your realname...
										U.namesknown += usr.name
							if(usr.TitleName!="")
								if(usr.name in U.namesknown)
									U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr]<font color=white> Whispers: [html_encode(msg)]</font></b>"
								else
									U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr.Village] Ninja<font color=white> Whispers: [html_encode(msg)]</font></b>"
							else
								if(usr.name in U.namesknown)
									U<<"<font face=trebuchet MS><b><font color=red>[usr]<font color=white> Whispers: [html_encode(msg)]</font></b>"
								else
									U<<"<font face=trebuchet MS><b><font color=red>[usr.Village] Ninja<font color=white> Whispers: [html_encode(msg)]</font></b>"
					else
						if(usr.bcontrolled)
							var/mob/U=M.bcontrolled
							if(findtext(usr.name,msg)) //If your name is in your text... (This is very sensitive, it must be their exact name.)
								if(U != usr)
									if(!(usr.name in U.namesknown)) //If they don't know your realname...
										U.namesknown += usr.name
							if(usr.TitleName!="")
								if(usr.name in U.namesknown)
									U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr]<font color=white> Whispers: [html_encode(msg)]</font></b>"
								else
									U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr.Village] Ninja<font color=white> Whispers: [html_encode(msg)]</font></b>"
							else
								if(usr.name in U.namesknown)
									U<<"<font face=trebuchet MS><b><font color=red>[usr]<font color=white> Whispers: [html_encode(msg)]</font></b>"
								else
									U<<"<font face=trebuchet MS><b><font color=red>[usr.Village] Ninja<font color=white> Whispers: [html_encode(msg)]</font></b>"
						else
							if(findtext(usr.name,msg)) //If your name is in your text... (This is very sensitive, it must be their exact name.)
								if(M != usr)
									if(!(usr.name in M.namesknown)) //If they don't know your realname...
										M.namesknown += usr.name
							if(usr.TitleName!="")
								if(usr.name in M.namesknown)
									M<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr]<font color=white> Whispers: [html_encode(msg)]</font></b>"
								else
									M<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr.Village] Ninja<font color=white> Whispers: [html_encode(msg)]</font></b>"
							else
								if(usr.name in M.namesknown)
									M<<"<font face=trebuchet MS><b><font color=red>[usr]<font color=white> Whispers: [html_encode(msg)]</font></b>"
								else
									M<<"<font face=trebuchet MS><b><font color=red>[usr.Village] Ninja<font color=white> Whispers: [html_encode(msg)]</font></b>"
/*					for(var/obj/Paper/Butterflies/B in viewers(8,usr))
						var/mob/U=B.Owner
						if(usr.TitleName!="")
							U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr]<font color=white> Says: [html_encode(msg)]</font></b>"
						else
							U<<"<font face=trebuchet MS><b><font color=red>[usr]<font color=white> Says: [html_encode(msg)]</font></b>"*/
				if(log)//if logging is turned on
					text2file("[time2text(world.realtime)]:[usr] says, [msg]","Saylog.txt") // add it to the log

		Say(msg as text)
			if(usr.ckey in MuteList)
				return
			if(src.bcontrolled)
				src<<"You can't speak...You're being controlled!";return
			if(src.KBunshinOn||src.TakenOverBody)
				usr=src.controlled
			else
				usr=src
			if(spamcheck == TRUE)//if the player is spamming
				usr << "Spam rate exceeded please wait a moment and try again!"//tell him to wait for a second
				return //stop it from sending
			else//if the message is ok to send
				usr.spamcheck()//check for spam
				msg=cuttext(msg)
				var/number="3";var/px=16;var/py=18
				if(usr.dir==NORTH){number="4";px=-16}
				if(usr.dir==EAST){number="1";px=-8}
				if(usr.dir==WEST){number="2";px=8}
				var/image/I=image('Chat.dmi',icon_state=number,layer=5)
				I.pixel_x=px;I.pixel_y=py
				usr.overlays+=I
				spawn(10+round(length(msg)/5))
					usr.overlays-=I
				for(var/mob/M in viewers(8,usr))
					if(istype(M,/mob/Clones/))
						var/mob/Clones/MX=M
						if(MX.CloneType=="KBunshin"||MX.CloneType=="TKageBunshin")
							var/mob/U=M.Owner
							if(findtext(usr.name,msg)) //If your name is in your text... (This is very sensitive, it must be their exact name.)
								if(U != usr)
									if(!(usr.name in U.namesknown)) //If they don't know your realname...
										U.namesknown += usr.name
							if(usr.TitleName!="")
								if(usr.name in U.namesknown)
									U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr]<font color=white> Says: [html_encode(msg)]</font></b>"
								else
									U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr.Village] Ninja<font color=white> Says: [html_encode(msg)]</font></b>"
							else
								if(usr.name in U.namesknown)
									U<<"<font face=trebuchet MS><b><font color=red>[usr]<font color=white> Says: [html_encode(msg)]</font></b>"
								else
									U<<"<font face=trebuchet MS><b><font color=red>[usr.Village] Ninja<font color=white> Says: [html_encode(msg)]</font></b>"

					else
						if(M.bcontrolled)
							var/mob/U=M.bcontrolled
							if(findtext(usr.name,msg)) //If your name is in your text... (This is very sensitive, it must be their exact name.)
								if(U != usr)
									if(!(usr.name in U.namesknown)) //If they don't know your realname...
										U.namesknown += usr.name
							if(usr.TitleName!="")
								if(usr.name in U.namesknown)
									U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr]<font color=white> Says: [html_encode(msg)]</font></b>"
								else
									U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr.Village] Ninja<font color=white> Says: [html_encode(msg)]</font></b>"
							else
								if(usr.name in U.namesknown)
									U<<"<font face=trebuchet MS><b><font color=red>[usr]<font color=white> Says: [html_encode(msg)]</font></b>"
								else
									U<<"<font face=trebuchet MS><b><font color=red>[usr.Village] Ninja<font color=white> Says: [html_encode(msg)]</font></b>"

						else
							if(findtext(usr.name,msg)) //If your name is in your text... (This is very sensitive, it must be their exact name.)
								if(M != usr)
									if(!(usr.name in M.namesknown)) //If they don't know your realname...
										M.namesknown += usr.name
							if(usr.TitleName!="")
								if(usr.name in M.namesknown)
									M<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr]<font color=white> Says: [html_encode(msg)]</font></b>"
								else
									M<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr.Village] Ninja<font color=white> Says: [html_encode(msg)]</font></b>"
							else
								if(usr.name in M.namesknown)
									M<<"<font face=trebuchet MS><b><font color=red>[usr]<font color=white> Says: [html_encode(msg)]</font></b>"
								else
									M<<"<font face=trebuchet MS><b><font color=red>[usr.Village]<font color=white> Says: [html_encode(msg)]</font></b>"
/*					for(var/obj/Paper/Butterflies/B in viewers(8,usr))
						var/mob/U=B.Owner
						if(usr.TitleName!="")
							U<<"<font face=trebuchet MS><b><font color=red>{[usr.TitleName]}[usr]<font color=white> Says: [html_encode(msg)]</font></b>"
						else
							U<<"<font face=trebuchet MS><b><font color=red>[usr]<font color=white> Says: [html_encode(msg)]</font></b>"*/
				if(log)//if logging is turned on
					text2file("[time2text(world.realtime)]:[usr] says, [msg]","Saylog.txt") // add it to the log



mob
	proc
		SayP(var/msg="",NPCVAR=0)
			for(var/mob/M in viewers(8,src))
				if(src.TitleName!="")
					if(src.name in M.namesknown||NPCVAR==1)
						M<<"<font face=trebuchet MS><b><font color=red>{[src.TitleName]}[src]<font color=white> Says: [html_encode(msg)]</font></b>"
					else
						M<<"<font face=trebuchet MS><b><font color=red>{[src.TitleName]}[src.Village] Ninja<font color=white> Says: [html_encode(msg)]</font></b>"
				else
					if(src.name in M.namesknown||NPCVAR==1)
						M<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [html_encode(msg)]</font></b>"
					else
						M<<"<font face=trebuchet MS><b><font color=red>[src.Village] Ninja<font color=white> Says: [html_encode(msg)]</font></b>"