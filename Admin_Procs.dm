mob/Debug/verb
	Teleport()
		set category="Debug"
		var/TheX= input("X","X") as num
		var/TheY= input("Y","Y") as num
		var/TheZ= input("Z","Z") as num
		usr.loc=locate(TheX,TheY,TheZ)
var/Rebooting=0
mob/Debug/verb
	IPBan(mob/M in world)
		set category = "Staff"
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>You can't ban yourself.</font>";return
		if(usr.key!="Zack101"&&usr.key!="DemonicK"&&usr.key!="CobraT1337"&&usr.key!="Linkred123")
			world<<"<TT>[usr]/[usr.key] attempted to IP Ban someone.</TT>"
			return
		if(M.client)
			IPBans:Add(M.client.address)//Adds the players key to the ban list.
			//ServerSend(Type="Ban",Text="kind=IP&ip=[M.client.address]&who=[usr.key]")
			world<<"<font color = red><b>(Server Info)</b></color>([world.timeofday/600]) [M] has been IP Banned by [usr].</font>"
			text2file("[time2text(world.timeofday/600)]: [M] was IP banned by [usr].<BR>","GMlog.html")
			del(M)// after adding the mobs key to the ban list they are then deleted from the world.
			sleep(30)
			BanSave()
		else
			usr<<"<font color = red>You can only ban non-npc's."
	UnBanIP(IP in IPBans)
		set category = "Staff"
		if(usr.key!="Zack101"&&usr.key!="DemonicK"&&usr.key!="CobraT1337"&&usr.key!="Linkred123")
			world<<"<TT>[usr]/[usr.key] attempted to IP UnBan someone.</TT>"
			return
		if(!IP) return
		var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				IPBans:Remove(IP)
				BanSave()
				text2file("[time2text(world.timeofday/600)]: [IP] was IP unbanned by [usr].<BR>","GMlog.html")
				world<<"<font color = red><b>(Server Info)</b></color>([world.timeofday/600])The IP:\"[IP]\" has been Unbanned(IP) by [usr]</font>."
				//ServerSend(Type="Unban",Text="kind=IP&ip=[IP]")
			if("No")
				return
	Promote_To_Chuunin(mob/M in world)
		set name = "Make Chuunin"
		set category = "Debug"
		M.Chuunin_Promote()
	Set_World_Time()
		switch(input(usr,"What Season?","Season") in list("Spring","Summer","Fall","Winter","Cancel"))
			if("Spring")
				Season="Spring"
			if("Summer")
				Season="Summer"
			if("Fall")
				Season="Fall"
			if("Winter")
				Season="Winter"
			if("Cancel")
				return
		Month=input(usr,"What Month? (1-12)",) as num
		if(Month<0)
			Month=1
		if(Month>12)
			Month=12
		Day=input(usr,"What Day? (1-28)",) as num
		if(Day<1)
			Day=1
		if(Day>28)
			Day=28
		Year=input(usr,"What Year?",) as num
		if(Year<0)
			Year=0
		TimeOfDay="Morning"
		SaveDay()
	Turn_Right_Click_On()
		if(!usr.client.show_popup_menus)
			usr.client.show_popup_menus=1
			usr<<"Right click turned on, you can now Edit Verb using right clicks and ect."
		else
			usr.client.show_popup_menus=0
			usr<<"Right click now turned off."
	Reboot()
		set name = "Reboot"
		set category = "Debug"
		if(Rebooting)
			Rebooting=0
			return
		Rebooting=1
		world << "World Rebooting in 30 seconds. Save! (You can press Reboot again to cancel it, anyone that thinks there shouldn't be a reboot.)"
		sleep(250)
		if(!Rebooting)
			world<<"The reboot was cancelled!";return
		world << "Reboot in 5"
		sleep(10)
		if(!Rebooting)
			world<<"The reboot was cancelled!";return
		world << "4"
		sleep(10)
		if(!Rebooting)
			world<<"The reboot was cancelled!";return
		world << "3"
		sleep(10)
		if(!Rebooting)
			world<<"The reboot was cancelled!";return
		world << "2"
		sleep(10)
		if(!Rebooting)
			world<<"The reboot was cancelled!";return
		world << "1"
		sleep(10)
		if(Rebooting)
			world.Reboot()
		else
			world<<"The reboot was cancelled!"
	Specific_Teleport()
		set category="Debug"
		var/varPeople = list()
		for(var/mob/T in world)
			if(T.client)
				varPeople += T.name

		var/M = input(usr,"Who do you want to teleport to?","Teleport") in varPeople + list("Cancel")
		if(M == "Cancel")
			return
		else
			for(var/mob/P in world)
				if(P.name==M)
					usr.loc=locate(P.x,P.y+1,P.z)
	Give_Money()
		set category="Debug"
		usr<<"BLABLA, YOU'RE 10,000 Ryo RICHER!"
		usr.Ryo+=10000
	Give_Passive_P()
		set category="Debug"
		usr<<"Your Passive Points are at 40!"
		usr.PassivePoints=40



mob/Debug/verb
	Restore(mob/M in world)
		set name = "Restore"
		set category = "Staff"
		M.Vitality=M.Max_Vitality
		M.Chakra=M.Max_Chakra
		M.Stamina=M.Max_Stamina
		M.ChakraResevoir=M.MaxChakraResevoir
		M.deathcount=0
		M << "You've been completely restored by [usr]!"
	//	if(usr.key=="DemonicK"||usr.key=="CobraT1337"||usr.key=="XXSharingan123XX")
	//		M.deathcount=0
	Turn_On_OOC()
		set category="Debug"
		if(OOCEnabled)
			usr<<"You turn off OOC."
			OOCEnabled=0
		else
			usr<<"You turn on OOC."
			OOCEnabled=1
	Give_Jutsu(msg as text)
		set category="Debug"
		usr<<"You are giving yourself [msg]."
		usr.Give_Skillcard("[msg]")
	Commence_A_Chuunin_Exam()
		set category="Debug"
		Chuunin_Exam_Start()
	Edit(atom/movable/O in world)
		set category="Debug"
		set desc = "(object) Modify/examine the variables of any object"
	//	set popup_menu = 1
		var/html = "<html><body bgcolor=black text=#CCCCCC link=white vlink=white alink=white></html>"
		var/variables[0]

		html += "<h3 align=center>[O.name] ([O.type])</h3>"
		html += "<table width=100%>\n"
		html += "<tr>"
		html += "<td>VARIABLE NAME</td>"
		html += "<td>PROBABLE TYPE</td>"
		html += "<td>CURRENT VALUE</td>"
		html += "</tr>\n"
		for(var/X in O.vars) variables += X
		//Protect the key var for mobs, since that's a pretty important var!
		variables -= "key"
		variables -= "gm"
		variables -= "gmlevel"
		for(var/X in variables)
			html += "<tr>"
			html += "<td><a href=byond://?src=\ref[O];action=edit;var=[X]>"
			html += X
			html += "</a>"
			if(!issaved(O.vars[X]) || istype(X,/list))
				html += " <font color=red>(*)</font></td>"
			else html += "</td>"
			html += "<td>[DetermineVarType(O.vars[X])]</td>"
			html += "<td>[DetermineVarValue(O.vars[X])]</td>"
			html += "</tr>"
		html += "</table>"
		html += "<br><br><font color=red>(*)</font> A warning is given when a variable \
			may potentially cause an error if modified.  If you ignore that warning and \
			continue to modify the variable, you alone are responsible for whatever \
			mayhem results!</body></html>"
		usr << browse(html)
	Edit_Var()
		set name = "Edit a specific variable"
		set category="Debug"
		var/O
		var/list/Things = list()
		var/list/Mobbies = list()
		for(var/P as obj|mob|turf in view(src))
			if(ismob(P))
				Mobbies += P:ckey
			else
				Things += P
		switch(input(usr,"Edit a Mob or and Obj/Turf?") in list("Mob","Obj/Turf"))
			if("Mob")
				var/Q = input(usr,"Which Mob?") in Mobbies
				for(var/mob/M in world)
					if(M.ckey==Q)
						O=M
			if("Obj/Turf")
				var/Q = input(usr,"Which Object/Turf?") in Things
				O=Q
		var/variable = input(usr,"Which var?","Var")
		if(variable == "Cancel" || variable == null)
			return
		var/default
		var/typeof = O:vars[variable]
		if(isnull(typeof))
			default = "Text"
		else if(isnum(typeof))
			default = "Num"
		else if(istext(typeof))
			default = "Text"
		else if(isloc(typeof))
			default = "Reference"
		else if(isicon(typeof))
			typeof = "\icon[typeof]"
			default = "Icon"
		else if(istype(typeof,/atom) || istype(typeof,/datum))
			default = "Type"
		else if(istype(typeof,/list))
			default = "List"
		else if(istype(typeof,/client))
			default = "Cancel"
		else
			default = "File"
		var/class = input(usr,"What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
		switch(class)
			if("Cancel")
				return
			if("Restore to default")
				O:vars[variable] = initial(O:vars[variable])
			if("Text")
				O:vars[variable] = input(usr,"Enter new text:","Text",O:vars[variable]) as text
			if("Num")
				O:vars[variable] = input(usr,"Enter new number:","Num",O:vars[variable]) as num
			if("Type")
				O:vars[variable] = input(usr,"Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
			if("Reference")
				O:vars[variable] = input(usr,"Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
			if("File")
				O:vars[variable] = input(usr,"Pick file:","File",O:vars[variable]) as file
			if("Icon")
				O:vars[variable] = input(usr,"Pick icon:","Icon",O:vars[variable]) as icon
			if("List")
				input(,"This is what's in [variable]") in O:vars[variable] + list("Close")
			if("Null")
				if(alert(usr,"Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
					O:vars[variable] = null



//------------------------------------------------//
atom/movable
	Topic(href,href_list[])
		switch(href_list["action"])

			if("edit")
				if(usr.key!="Riku 123q"&&usr.key!="DemonicK"&&usr.key!="CobraT1337"&&usr.key!="Linkred123")
					world<<"<TT>[usr]/[usr.key] attempted to edit themselves.</TT>"
					return
				var/variable = href_list["var"]
				var/class = input(usr,"Change [variable] to what?","Variable Type") as null|anything \
					in list("text","num","type","reference","icon","file","restore to default")
				if(!class) return
				switch(class)
					if("restore to default")
						src.vars[variable] = initial(src.vars[variable])
					if("text")
						src.vars[variable] = input(usr,"Enter new text:","Text",src.vars[variable]) as text
					if("num")
						src.vars[variable] = input(usr,"Enter new number:","Num",src.vars[variable]) as num
					if("type")
						src.vars[variable] = input(usr,"Enter type:","Type",src.vars[variable]) \
							in typesof(/atom)
					if("reference")
						src.vars[variable] = input(usr,"Select reference:","Reference", \
							src.vars[variable]) as mob|obj|turf|area in world
					if("file")
						src.vars[variable] = input(usr,"Pick file:","File",src.vars[variable]) \
							as file
					if("icon")
						src.vars[variable] = input(usr,"Pick icon:","Icon",src.vars[variable]) \
							as icon

		. = ..()

proc
	DetermineVarType(variable)
		if(istext(variable)) return "Text"
		if(isloc(variable)) return "Atom"
		if(isnum(variable)) return "Num"
		if(isicon(variable)) return "Icon"
		if(istype(variable,/datum)) return "Type (or datum)"
		if(isnull(variable)) return "(Null)"
		return "(Unknown)"

proc
	DetermineVarValue(variable)
		if(istext(variable)) return "\"[variable]\""
		if(isloc(variable)) return "<i>[variable:name]</i> ([variable:type])"
		if(isnum(variable))
			return variable
		if(isnull(variable)) return "null"
		return "- [variable] -"




var/list/Bans = list()
var/list/IPBans = list()
var/list/IDBans = list()
var/tmp/list/boots = list()
proc
	BanSave()
		if(length(Bans)||length(IPBans)||length(IDBans))
			var/savefile/F = new("Bans.sav")
			F["Bans"] << Bans
			F["IPBans"] << IPBans
			F["IDBans"] << IDBans
		//	F["TimeBans"] << TimeBans
	BanLoad()
		if(fexists("Bans.sav"))
			var/savefile/F = new("Bans.sav")
			F["Bans"] >> Bans
			F["IPBans"] >> IPBans
			F["IDBans"] >> IDBans
		//	F["TimeBans"] >> TimeBans