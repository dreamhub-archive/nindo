mob/var/
	aflagged=0


mob/GainedAfterLogIn/verb/Savenow()
	set hidden=1
	if(usr.cansave)
		var/firstletter=copytext(src.ckey, 1, 2)
		fdel("Saves/[firstletter]/[src.ckey].sav")
		var/savefile/F=new("Saves/[firstletter]/[src.ckey].sav")
		view(usr)<<"[src] has manually saved"
		usr.xco = usr.x
		usr.yco = usr.y
		usr.zco = usr.z
		Write(F)
		spawn(10)usr<<"<font color=red><b>Your game has been saved!"
mob/var/tmp/InventoryOpen=0
mob/var/tmp/ImStuck=0
mob/GainedAfterLogIn
	verb
		FixMeImStuck()
			set hidden=1
			if(usr.ImStuck)
				usr<<"You can only use this once every 10 minutes."
				return
			else
				usr.ImStuck=1
				spawn(6000)
					usr.ImStuck=0
				var/ZX=usr.x;var/ZY=usr.y;var/ZZ=usr.z
				view()<<"[src] begins to use I'm Stuck."
				usr<<"Stand still for 30 seconds and you will be transported to your village hospital.";sleep(300)
				if(ZX==usr.x&&ZY==usr.y&&ZZ==usr.z)
					view()<<"[src] has teleported away via I'm Stuck"
					usr.GotoVillageHospital()
		Fix_Me_Icon()
			set name="Fix Me Icon"
			set hidden=1
			usr.FixMyIcon(0)
		What_Day_Is_It()
			set category="Commands"
			usr<<"It is [Month] Month, [Day] Day, [Year] Year."
		Inventory()
			if(usr.InventoryOpen)
				usr.InventoryOpen=0
				usr<<sound('SFX/click2.wav',0,0,1)
				winset(usr,"Gear","is-visible=false")
				usr.UpdateInv()
			else
				usr<<sound('SFX/click1.wav',0,0,1)
				winset(usr,"Gear","is-visible=true")
				usr.InventoryOpen=1
				usr.UpdateInv()
		Guide()
			set hidden=1
			var/tmp/html
			html = {"
			<html>
				<head>
					<style type="text/css">
						body {
							color: white;
							background-color: black;
							font-family: Arial, Times, Tahoma, sans-serif
						}
						th {
							font-weight: bold;
							font-size: 10pt
						}
						tr {
							font-size: 12pt;
							padding: 2px. 10px, 2,px, 10px
						}
					</style>
				</head>
			"}
			var/Stuffz = {"
				<html>
				<STYLE>BODY{font-family: Verdana}</STYLE>
				<head>
				<title>Student 101 Guide</title>
				</head>
				<body bgcolor=#f5f5f5 text=#000000>
				<center><h2>Guide To NFF</h2></center><hr>
				<br><center><font size=2>Being reworked. Will write soon! ^~^</b></center></font>
				<br></body>
					</html>
					"}
			usr << browse("[Stuffz][html]","size=576x576,window=Student Info Guide 101")

mob/var/tmp/WhoDelay=0
mob/GainedAfterLogIn/verb
	ChangeTitle()
		set hidden=1
		switch(input(src,"Do you want a Title?", text) in list ("Yes","No"))
			if("Yes")
				NamingFirstName
				//First Name/Last Name
				var/characterfirstname=input(src,"What is your title?","Name")
				if(length(characterfirstname)>12)
					alert(src,"Your Title can not be longer than 12 letters!")
					goto NamingFirstName
				else
					usr.TitleName=characterfirstname
					usr<<"Your title is now [usr.TitleName]."
			if("No")
				usr.TitleName=""
				usr<<"Your title is now gone. You can always change it back."
	ChangeOOC()
		set hidden=1
		switch(input(src,"Do you want to Change your OOC Name?", text) in list ("Yes","No"))
			if("Yes")
				NamingFirstName
				//First Name/Last Name
				var/characterfirstname=input(src,"What is your title?","Name")
				if(length(characterfirstname)>12)
					alert(src,"Your OOC Name can not be longer than 12 letters!")
					goto NamingFirstName
				else
					usr.HandleName=characterfirstname
					usr<<"Your OOC Name is now [usr.HandleName]."
mob/GainedAfterLogIn/verb/Who()
	set hidden=1
	if(src.WhoDelay)
		return
	src.WhoDelay=1
	var/tmp
		html
		count
	var/const
		heading = {"
			<html>
				<head>
					<title>Playerlist</title>
					<style type="text/css">
						body {
							color: white;
							background-color: black;
							font-family: Arial, Times, Tahoma, sans-serif
						}
						th {
							font-weight: bold;
							font-size: 13pt
						}
						tr {
							font-size: 12pt;
							padding: 2px. 10px, 2,px, 10px
						}
					</style>
				</head>
				<body>
					<table border="0" width="500">
					<tr align="left">
							<th>Key
							<th>Name
							<th>Rank
		"}

	for(var/mob/M in world)
		if (M.client&&M.PlayerAlreadyLoggedIn) //Ivel requested silent login
			count += 1
			html += "<tr"
			if(M==usr)
				html+=" style=\"color: red; font-weight: bold;\""
			else if(M.key in DebugKeys)
				html+=" style=\"color: yellow; font-weight: bold;\""
			html += "><td>"
			if(M.client.IsByondMember())
				html +="<img src='http://files.byondhome.com/Droc2k6/untitled.bmp'>"
			html += {"
						[M.key]
						<td>[M.HandleName]
			"}

	html += {"
					<tr>
						<td colspan="5" style="padding-top: 10">
							<hr><b>Players Online: [count]</b>
					</table>
				</body>
			</html>
	"}
	var/count2=0
	for(var/mob/M in world)
		if (M.client&&!M.PlayerAlreadyLoggedIn)
			count2 += 1
			html += "<tr"
			if(M==usr)
				html+=" style=\"color: red; font-weight: bold;\""
			else if(M.key in DebugKeys)
				html+=" style=\"color: yellow; font-weight: bold;\""
			html += "><td>"
			if(M.client.IsByondMember())
				html +="<img src='http://files.byondhome.com/Droc2k6/untitled.bmp'>"
			html += {"
						[M.key]
						<td>
						<td><b></b>
			"}

	html += {"
					<tr>
						<td colspan="5" style="padding-top: 10">
							<hr><b>Players Currently Not Logged in: [count2]</b>
					</table>
				</body>
			</html>
	"}
	usr << browse("[heading][html]","size=700x500,window=Players Online")
	spawn(50)
		src.WhoDelay=0
	html = null
	count = null
