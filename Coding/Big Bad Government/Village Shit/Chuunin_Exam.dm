var
	Chuunin_Commenced=0


mob/var
	Now_In_Chuunin=0
proc
	Chuunin_Exam_Start()
		if(Chuunin_Commenced==0)
			Chuunin_Commenced=1
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/B in towers)
					if(B.Village==M.Village&&B.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>The annual monthly Chuunin Exam is being hosted at the Iron Country's Outer Haven! If you'd like to join, hurry to the Iron Country. You have approximately 30 minutes to get to the conference room as part of the 1st Test! The Iron Country is located on the northern part of the map which can be found through following the northern mountains. Eventually you'll find it as long as you stay the top path."
			sleep(3000)//Default 3000
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/B in towers)
					if(B.Village==M.Village&&B.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>25 more minutes until the Chuunin Exam starts!"
			sleep(3000)//Default 3000
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/B in towers)
					if(B.Village==M.Village&&B.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>20 more minutes until the Chuunin Exam starts!"
			sleep(3000)//Default 3000
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/B in towers)
					if(B.Village==M.Village&&B.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>15 more minutes until the Chuunin Exam starts!"
			sleep(3000)//Default 3000
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/B in towers)
					if(B.Village==M.Village&&B.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>10 more minutes until the Chuunin Exam starts!"

			sleep(3000)//Default 3000
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/B in towers)
					if(B.Village==M.Village&&B.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>5 more minutes until the Chuunin Exam starts!"

			sleep(3000)//Default 3000
			Chuunin_Commenced=2
			var/Count=0
			for(var/mob/M in world)
				if(M.client&&M.Now_In_Chuunin)
					Count++
					M<<"Welcome to the First Part of the Chuunin Exam competition. If you look into your Inventory, you'll notice you've been given either a Heaven Scroll or an Earth Scroll! Your job is to find the other scroll within 10 minutes and enter the building in the middle! You may attack other enemies to grab their scrolls which everyone drops once they knock out."
					for(var/obj/Inventory/Items/Chuunin_Exam/D in M.Items)
						del(D)
					if(prob(50))
						var/obj/Inventory/Items/Chuunin_Exam/Heaven_Scroll/A=new();M.Items+=A
					else
						var/obj/Inventory/Items/Chuunin_Exam/Earth_Scroll/A=new();M.Items+=A

					var/ranr=rand(1,4)
					if(ranr==1)
						M.loc=locate(rand(87,89),rand(36,41),55)
					if(ranr==2)
						M.loc=locate(rand(33,75),rand(81,97),55)
					if(ranr==3)
						M.loc=locate(rand(9,13),rand(23,67),55)
					if(ranr==4)
						M.loc=locate(rand(75,83),rand(15,75),55)
					M.firing=0
			var/A=rand(1,Count)
			A=round(A/2)
			var/B=A
			while(B>0)
				var/obj/Inventory/Items/Chuunin_Exam/Heaven_Scroll/T=new();T.loc=locate(rand(7,100),rand(68,97),55)
				B--
			B=A
			while(B)
				var/obj/Inventory/Items/Chuunin_Exam/Earth_Scroll/T=new();T.loc=locate(rand(7,100),rand(68,97),55)
				B--
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/Bxw in towers)
					if(Bxw.Village==M.Village&&Bxw.z==M.z)
						if(M.VillageGPS)
							if(Count==0)
								M<<"<font color = #BB0EDA>Village Information:</font>The Chuunin Exam has been canceled. There weren't enough contestants."
								Chuunin_Commenced=0;return
							else
								M<<"<font color = #BB0EDA>Village Information:</font>The Chuunin Exam has begun! All contestants who had made it in time are now being teleported to the Forest of Death!"
			sleep(3000)//Default 3000
			for(var/mob/M in world)
				if(M.client&&M.Now_In_Chuunin)
					M<<"<b>5 more Minutes!"
			sleep(2400)//Default 2400
			for(var/mob/M in world)
				if(M.client&&M.Now_In_Chuunin)
					M<<"<b>1 more Minute!"
			sleep(600)//Default 600
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/Bxw in towers)
					if(Bxw.Village==M.Village&&Bxw.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>Chuunin Exam Part 1 is now over, the matches will now begin! The Iron Country has given you permission to watch via your Headbands with Village Options."

			Chuunin_Commenced=3
			for(var/mob/M in world)
				if(M.client&&M.Now_In_Chuunin==1)
					M<<"You have failed the Chuunin Exam, unfortunately! Better luck next time!";M.Now_In_Chuunin=0;M.GotoVillageHospital()
					for(var/obj/Inventory/Items/Chuunin_Exam/Heaven_Scroll/D in M.Items)
						del(D)
					for(var/obj/Inventory/Items/Chuunin_Exam/Earth_Scroll/D in M.Items)
						del(D)
			Count=0
			for(var/mob/M in world)
				if(M.client&&M.Now_In_Chuunin==2)
					Count++
					M.Get_Ready_For_Fight();M.Round_Your_On=1
					Chuunin_Entries+=M
					M<<"This is the final round of the Chuunin Exam. You and the other contestants must now face each other in a tournament. The winner will be awared the title of Chuunin. It'll begin in one minute, so mentally prepare yourself!"
			if(Count==0)
				for(var/mob/M in world)
					for(var/obj/Communication_Tower/Bxw in towers)
						if(Bxw.Village==M.Village&&Bxw.z==M.z)
							if(M.VillageGPS)
								M<<"<font color = #BB0EDA>Village Information:</font>The Chuunin Exam has been canceled. There weren't enough contestants."
								Chuunin_Commenced=0;return
			sleep(600)//Default 600
			Chuunin_Tournament()

	Chuunin_Tournament()
		if(Chuunin_Commenced==3)
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/BZX in towers)
					if(BZX.Village==M.Village&&BZX.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>Chuunin Exam Part 1 is now over, the matches will now begin! The Iron Country has given you permission to watch via your Headbands with Village Options."

		RSelection
		if(length(Chuunin_Entries)==0)
			world<<"ERROR: Chuunin failed because 0 entries!"
			Chuunin_Commenced=0
			Chuunin_BattleOn=0
			MatchNum=0
			MatchRound=1
			Chuunin_Entries=list("")
			return

		var/ToRu=0
		for(var/mob/X in Chuunin_Entries)
			ToRu++
		if(ToRu==1)
			for(var/mob/M in Chuunin_Entries)
				M<<"You have won the Chuunin Exam!"
				for(var/mob/MM in world)
					if(MM.Village==M.Village)
						for(var/obj/Communication_Tower/BZX in towers)
							if(BZX.Village==MM.Village&&BZX.z==M.z)
								if(MM.VillageGPS)
									MM<<"<font color = #BB0EDA>Village Information: [M] has succesfully won the Chuunin Exam!</font>"

				for(var/mob/Mra in world)
					for(var/obj/Communication_Tower/BZX in towers)
						if(BZX.Village==Mra.Village&&BZX.z==Mra.z)
							if(Mra.VillageGPS)
								Mra<<"<font color = #BB0EDA>Village Information:</font>The Chuunin Exam is now over! We hope you enjoyed the competition, and if you competed better luck next time! Outer Haven, out!"
				Chuunin_Commenced=0
				M.Chuunin_Promote()
				Chuunin_Entries-=M

				Chuunin_BattleOn=0
				MatchNum=0
				MatchRound=1
				Chuunin_Entries=list("")
				return


		var/FindOne=0
		for(var/mob/T in Chuunin_Entries)
			if(T.Round_Your_On==MatchRound)
				FindOne=1
		if(!FindOne)
			MatchRound++
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/BZX in towers)
					if(BZX.Village==M.Village&&BZX.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information:</font>Round [MatchRound] of the Chuunin Exam has now commenced! You have a minute waiting period!"
			sleep(600)

		Selection
		var/mob/A = pick(Chuunin_Entries)
		while(!A&& (length(Chuunin_Entries)>1)&&FindOne>0)
			A = pick(Chuunin_Entries)
		if(A.Round_Your_On!=MatchRound)
			goto Selection


		Selection2
		var/mob/B = pick(Chuunin_Entries)
		while(!B&& (length(Chuunin_Entries)>1)&&FindOne>0)
			B = pick(Chuunin_Entries)
		if(B.Round_Your_On!=MatchRound)
			goto Selection2

		if(A==B)
			goto Selection


		A.Get_Ready_For_Fight();Chuunin_Entries-=A
		B.Get_Ready_For_Fight();Chuunin_Entries-=B

		Chuunin_BattleOn=1
		MatchRound=1
		MatchNum++
		var/Arena=pick("Normal","Ocean","Desert","Forest")
		for(var/mob/M in world)
			if(M.client&&M.Now_In_Chuunin==2)
				M<<"<font color = #BB0EDA>Chuunin Exam Round [MatchRound] - Match [MatchNum]:</font>([A.Village])[A] VS ([B.Village])[B]! <i>([Arena] Arena)</i>"

		for(var/mob/M in world)
			for(var/obj/Communication_Tower/BZX in towers)
				if(BZX.Village==M.Village&&BZX.z==M.z&&M.Now_In_Chuunin==0)
					if(M.VillageGPS)
						M<<"<font color = #BB0EDA>Chuunin Exam Round [MatchRound] - Match [MatchNum]:</font>([A.Village])[A] VS ([B.Village])[B]! <i>([Arena] Arena)</i>"

		var/R=A.name
		var/RR=B.name
		A.firing=0;B.firing=0
		if(Arena=="Normal")
			A.loc=locate(10,83,53)
			B.loc=locate(31,83,53)
		if(Arena=="Ocean")
			A.loc=locate(10,55,53)
			B.loc=locate(31,55,53)
		if(Arena=="Desert")
			A.loc=locate(46,83,53)
			B.loc=locate(67,83,53)
		if(Arena=="Forest")
			A.loc=locate(46,55,53)
			B.loc=locate(67,55,53)
		while(Chuunin_BattleOn)
			sleep(50)
			if(!A)
				B<<"[R] has disappeared! You have automatically won the match!"
				Chuunin_Entries-=A
				B.Round_Your_On++;B.loc=locate(38,70,53);B.firing=1;Chuunin_Entries+=B
				Chuunin_BattleOn=0
			if(!B)
				A<<"[RR] has disappeared! You have automatically won the match!"
				Chuunin_Entries-=B
				A.Round_Your_On++;A.loc=locate(38,70,53);A.firing=1;Chuunin_Entries+=A
				Chuunin_BattleOn=0
			if(B.Dead)
				A<<"Your opponent is unable to battle, you have won the match!"
				A.Round_Your_On++;A.loc=locate(38,70,53);A.firing=1;Chuunin_Entries+=A
				Chuunin_BattleOn=0
			if(A.Dead)
				B<<"Your opponent is unable to battle, you have won the match!"
				B.Round_Your_On++;B.loc=locate(38,70,53);B.firing=1;Chuunin_Entries+=B
				Chuunin_BattleOn=0
		if(A.Round_Your_On>MatchRound)
			if(B)
				B.Round_Your_On=0;B.Now_In_Chuunin=0
				Chuunin_Entries-=B
				B.GotoVillageHospital()
			for(var/mob/M in world)
				if(M.client&&M.Now_In_Chuunin==2)
					M<<"<font color = #BB0EDA>Chuunin Exam Round [MatchRound] - [MatchNum] Winner:</font>([A.Village])[A]!!!"

			for(var/mob/M in world)
				for(var/obj/Communication_Tower/BX in towers)
					if(B.Village==M.Village&&BX.z==M.z&&M.Now_In_Chuunin==0)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Chuunin Exam Round [MatchRound] - [MatchNum] Winner:</font>([A.Village])[A]!!!"


		if(B.Round_Your_On>MatchRound)
			if(A)
				A.Round_Your_On=0;A.Now_In_Chuunin=0
				Chuunin_Entries-=A
				A.GotoVillageHospital()
			for(var/mob/M in world)

				if(M.client&&M.Now_In_Chuunin==2)
					M<<"<font color = #BB0EDA>Chuunin Exam Round [MatchRound] - [MatchNum] Winner:</font>([B.Village])[A]!!!"
			for(var/mob/M in world)
				for(var/obj/Communication_Tower/BX in towers)
					if(BX.Village==M.Village&&BX.z==M.z&&M.Now_In_Chuunin==0)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Chuunin Exam Round [MatchRound] - [MatchNum] Winner:</font>([B.Village])[A]!!!"
		goto RSelection
var
	Chuunin_BattleOn=0
	MatchNum=0
	MatchRound=1
	list/Chuunin_Entries=list("")
turf
	AAATeleporters
		Snow_Village
			Enter_Final_Round
				Wx=38
				Wy=70
				Wz=53
				Entered(atom/movable/O)
					if(ismob(O))
						var/mob/M = O
						var/Good=0
						for(var/obj/Inventory/Items/Chuunin_Exam/Heaven_Scroll/A in M.Items)
							Good+=1
						for(var/obj/Inventory/Items/Chuunin_Exam/Earth_Scroll/A in M.Items)
							if(Good==1)
								Good=2
						if(Good<2)
							M<<"You need both the Heaven and Earth Scroll to proceed!";return
						if(Wx && Wy && Wz)
							M.loc=locate(Wx, Wy, Wz)
							M.Now_In_Chuunin=2
							M.firing=1
							for(var/mob/Mx in world)
								for(var/obj/Communication_Tower/B in towers)
									if(B.Village==Mx.Village&&B.z==usr.z&&Mx.Village==M.Village)
										M<<"<font color = #BB0EDA>Chuunin Information:</font> [M] has passed the Forest Of Death!"


			Enter_Chuunin_One
				Wx=53
				Wy=18
				Wz=53
				Entered(atom/movable/O)
					if(ismob(O))
						var/mob/M = O
						if(Wx && Wy && Wz)
							M.loc=locate(Wx, Wy, Wz)
			Leave_Chuunin_One
				Wx=7
				Wy=21
				Wz=54
				Entered(atom/movable/O)
					if(ismob(O))
						var/mob/M = O
						if(M.Now_In_Chuunin)
							M<<"You can't leave! You're in the Chuunin Exam!";return
						if(Wx && Wy && Wz)
							M.loc=locate(Wx, Wy, Wz)
mob
	NPC
		Generic_Talkers
			Chuunin_Exam
				rank="Jounin"
				Village="None"
				Examination_Enter
					Gender="Male"
					name="Examination Officer(NPC)"
					Command()
						set src in oview(1)
						set name="Command"
						set hidden=1
						if(usr.alreadytalkingtohim)
							return
						usr.alreadytalkingtohim=1
						var/msg=""
						if(usr.Now_In_Chuunin)
							msg="Are you excited?"
							usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
							usr.alreadytalkingtohim=0
						msg="Hello I'm the Examination Officer for the Chuunin Exam. By talking to me, you can join the Chuunin."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						sleep(50)
						if(Chuunin_Commenced==0)
							msg="There doesn't seeem to be a Chuunin Exam going on right about now!"
						if(Chuunin_Commenced==1&&usr.rank=="Genin")
							msg="There is a Chuunin Exam going on right now! Would you like to be apart of it?"
						if(Chuunin_Commenced==1&&usr.rank!="Genin")
							msg="There is a Chuunin Exam going on right now!"
						if(Chuunin_Commenced>1)
							msg="There is a Chuunin Exam going on right now, unfortunately though I think it's too late to join."
						usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
						sleep(50)
						if(Chuunin_Commenced==1&&usr.rank=="Genin")
							switch(input(usr,"Would you like to join the Chuunin Exam?","Chuunin Exam") in list("Yes","No"))
								if("Yes")
									msg="Great! What you don't know is that you've already passed the first test! The first test of the Chuunin Exam is a test of endurance and speed skill to see if one can make the long vigorous travel to Outer Haven! The next round will be the Forest of Death. A seal has been placed on your body, when the time comes you will be summoned automatically to the Forest Of Death. Don't worry, you'll be healed on starting. And oh yeah, the seal may keep you a little Frozen for the time being haha, so you won't be able to attack until it starts! This seal also keeps you from leaving, so get ready!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
									usr.Now_In_Chuunin=1;usr.firing=1
									usr.alreadytalkingtohim=0
								if("No")
									msg="That's unfortunate, considering you ran all the way here!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
									usr.alreadytalkingtohim=0
						else
							usr.alreadytalkingtohim=0
mob/proc
	Get_Ready_For_Fight()
		src.Bone=src.Max_Bone;src.Organ=src.Max_Organ;src.Blood=src.Max_Blood
		src.Vitality=src.Max_Vitality
		src.Stamina=src.Max_Stamina
		src.Chakra=src.Max_Chakra
		src.Burning=0;src.screwed=0;src.Stun=0;src.deathcount=0

mob/var
	Round_Your_On=1




mob/proc
	Chuunin_Promote()
		src<<"You've been promoted to a Chuunin! Now go get some rest!"
		src<<"You're awared a full 40 Passive Points, 2 NP points, and some Chuunin Gear!"
		src.PassivePoints+=40;src.NP+=2
		if(src.Village=="Leaf")
			var/obj/Inventory/Gear/Body_Two/Leaf_Chuunin_Vest/A=new();src.Clothing+=A
		if(src.Village=="Rock")
			var/obj/Inventory/Gear/Body_Two/Rock_Chuunin_Vest/A=new();src.Clothing+=A
		if(src.Village=="Sound")
			var/obj/Inventory/Gear/Body_Two/Sound_Chuunin_Vest/A=new();src.Clothing+=A
		if(src.Village=="Rain")
			var/obj/Inventory/Gear/Body_Two/Rain_Chuunin_Vest/A=new();src.Clothing+=A
		src<<"The Chuunin Vest you've been given is also a Village Communication Device, just like your Headband!"
		src.rank="Chuunin"
		src.GotoVillageHospital()
		for(var/mob/M in world)
			if(M.Village==src.Village)
				for(var/obj/Communication_Tower/B in towers)
					if(B.Village==M.Village&&B.z==M.z)
						if(M.VillageGPS)
							M<<"<font color = #BB0EDA>Village Information: [src] has been promoted to Chuunin!</font>"
