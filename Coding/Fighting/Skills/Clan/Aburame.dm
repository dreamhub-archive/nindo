mob/var
	Konchuu
mob/var/tmp/list/BugsInWorld=list()
mob
	Bugs
		Kekkai
			name="Destruction Bugs"
			icon='Icons/Jutsu/KekkaiMale.dmi'
			icon_state="Bugs"
			density=1
			Max_Vitality=25
			Vitality=25
			Stamina=0
			Konchuu=1
			NPC=1
			var/IsArashi=0
			New()
				.=..()
				spawn()
					while(src)
						var/mob/O=src.Owner
						view(src)<<sound('SFX/Bugs.wav',0,0,rand(1,3))
						sleep(1)
						if(src.Stamina<0||src.Vitality<0)
							src.Death(src)
						if(!src.Clone)
							if(O&&src.Physique>(100))
								src.Physique=100
								if(src.IsArashi)
									src.Physique=src.Physique*0.25
						for(var/mob/M in oview(0,src))
							if(M==Owner||M.name==src.name&&!M.Clone)
								..()
							else
								var/mob/P=M
								if(P.knockedout&&P.StruggleAgainstDeath==0)
									if(src.Dead&&findtext(P.name,"corpse",1,0)==1)
										O<<"Your Destruction Bug devours [P]'s corpse!";src.Physique+=1;P.Vitality=0;P.Chakra=0
										del(P)
								else if(!P.knockedout)
									if(!src.firing)
										if(M.name!=src.name&&!M.Clone)
											src.firing=1;var/Damage=src.Physique
											if(P.Kaiten)
												del(src)
											if(P.Chakra<0)
												sleep(50)
												Damage=Damage*0.01
											P.Chakra-=Damage
											if(P.Chakra<=0)
												walk(src,0)
											spawn() P.Death(src.Owner)
									else
										walk(src,0)
									sleep(rand(5,50));src.firing=0
			Bump(A)
				if(ismob(A))
					var/mob/M = A
					if(M.Kaiten||M.sphere)
						return
					else
						if(src.Clone&&!src.firing)
							var/da=rand(1,3)
							if(da==1)
								src.Left_Hand_Attack()
							if(da==2)
								src.Right_Hand_Attack()
							else
								src.Kick()
						else
							if(!src.Clone)
								src.loc=M.loc
		BugShield
			name="Kikaichu"
			icon='Icons/Jutsu/Swarm.dmi'
			density=1
			Vitality=1000
			Stamina=0
			NPC=1
			Konchuu=1
			New()
				src.pixel_x+=rand(-5,5)
				src.pixel_y+=rand(-5,5)
				.=..()
				spawn()
					while(src)
						view(src)<<sound('SFX/Bugs.wav',0,0,rand(1,3))
						sleep(1)
						if(src.Stamina<0)
							var/A=src.Stamina;src.Vitality+=A
							if(src.Vitality<0)
								src.Death(src)
						for(var/mob/M in oview(0,src))
							if(M==Owner||M.name==src.name)
								..()
							else
								var/mob/P=M
								var/mob/O=src.Owner
								if(P.knockedout&&P.StruggleAgainstDeath==0)
									if(src.Dead&&findtext(P.name,"corpse",1,0)==1)
										O<<"Your Destruction Bug devours [P]'s corpse!";src.Physique+=1;P.Vitality=0;P.Chakra=0
										del(P)

						sleep(rand(5,50))
			Bump(A)
				if(ismob(A))
					var/mob/M = A
					if(M.Kaiten||M.sphere)
						return
					else
						src.loc=M.loc
						if(M==src.Owner)
							M.Konchuu++
							del(src)
				if(isobj(A))
					var/obj/M=A
					if(M.density)
						src.loc=M
				if(isturf(A))
					var/turf/M=A
					if(M.density)
						src.loc=M

		SpecialSwarm
			Swarm
			name="Mites"
			icon='Icons/Jutsu/Swarm.dmi'
			density=1
			Stamina=0
			NPC=1
			var/Mode="Health"
			var/Controllable=0
			New()
				..()
				spawn(150)
					src.Owner=null
					src.loc=null
			Bump(A)
				if(ismob(A))
					var/mob/M = A
					if(M.Kaiten||M.sphere)
						return
					if(src.type==M.type)
						return
					else
						src.loc=M.loc
						walk(src,0)
						src.Drain(M,src.Owner)
			proc/Drain(mob/M,mob/Owner)
				if(M!=Owner&&M.name!=src.name&&!M.Clone)
					while(src.loc==M.loc)
						if(M.knockedout&&M.StruggleAgainstDeath==0)
							if(M.Dead&&findtext(M.name,"corpse",1,0)==1)
								src.Owner<<"Your Destruction Bug devours [M]'s corpse!";src.Physique+=1;M.Vitality=0;M.Chakra=0
								del(M)
						else
							if(M.name!=src.name&&!M.Clone)
								src.firing=1
								var/Damage=Owner.Control
								if(src.Mode=="Health Heal")
									Damage*=-1
								if(M.Kaiten||M.SusanooIn)
									del(src)
								if(M.RaiArmor)
									if(prob(20))
										view(6,src)<<"The bug swarm is fried by [M]'s raiton armor!"
									del(src)
								if(M.Chakra<0)
									sleep(50)
									Damage=Damage*0.01
								if(!M.knockedout&&!M.ImmuneToDeath)
									if(Damage<0&&M.Vitality<M.Max_Vitality)
										M.DamageProc(Damage,"Health",Owner)
										if(prob(4))
											M<<"The nano mites are healing your wounds!"
									else if(Damage>0)
										M.DamageProc(Damage,"Health",Owner)
								if(M.Chakra<=0)
									walk(src,0)
								M.Death(Owner)
						sleep(5)
					return
				else
					return
		Swarm
			name="Kikaichu"
			icon='Icons/Jutsu/Swarm.dmi'
			density=1
			Stamina=0
			NPC=1
			Konchuu=1
			Physique=50
			New()
				.=..()
				spawn()
					while(src)
						var/mob/O=src.Owner
						view(src)<<sound('SFX/Bugs.wav',0,0,rand(1,3))
						sleep(1)
						if(src.Stamina<0)
							var/A=src.Stamina;src.Vitality+=A
							if(src.Vitality<0)
								src.Death(src)
						for(var/mob/M in oview(0,src))
							if(M!=Owner&&M.name!=src.name&&!M.Clone)
								var/mob/P=M
								if(P.knockedout&&P.StruggleAgainstDeath==0)
									if(P.Dead&&findtext(P.name,"corpse",1,0)==1)
										O<<"Your Destruction Bug devours [P]'s corpse!";src.Physique+=1;P.Vitality=0;P.Chakra=0
										del(P)
								else
									if(!src.firing)
										if(M.name!=src.name&&!M.Clone)
											src.firing=1;var/Damage=src.Physique
											if(P.Kaiten)
												del(src)
											if(P.Chakra<0)
												sleep(50);Damage=Damage*0.01
											P.Chakra-=Damage
											if(P.Chakra<=0)
												walk(src,0)
											P.Death(src.Owner)
								sleep(rand(1,50));src.firing=0

			Bump(A)
				if(ismob(A))
					var/mob/M = A
					if(M.Kaiten||M.sphere)
						return
					else
						src.loc=M.loc
	var
		tmp/havekonchuu=0
		tmp/konchuuperson
		tmp/konchuudraining=0
		tmp/UsingBugShield=0

mob/proc/DelBugs()
	for(var/mob/Bugs/Kekkai/A in src.BugsInWorld)
		A.loc=src.loc;sleep(1);src.Konchuu+=3*5;del(A)

mob/proc
////////
	SummonKonchuu(Defense=0)
		if(src.Konchuu<10)
			if(Defense==0)
				src<<"You don't have enough Destruction Bugs."
			return
		else
			var/Count=0
			for(var/mob/Bugs/Kekkai/D in src.BugsInWorld)
				Count++
			if(Count>=(1+src.Summon_Limit))
				if(Defense<=0)
					src<<"You can't have any more Out!"
				return
			if(src.Summon_Speed)
				var/A=1+src.Summon_Limit
				while(A>0)
					var/mob/Bugs/Kekkai/S=new();src.Konchuu-=10
					src.BugsInWorld.Add(S)
					if(S)
						S.Vitality=25+(src.Destruction_Bug_Health*20);S.Max_Stamina=25+(src.Destruction_Bug_Health*20);S.Max_Vitality=S.Vitality
						S.Owner=src
						S.Physique=rand(20,50)
						S.loc=locate(src.x, src.y, src.z)
						S.pixel_x+=rand(-15,15);S.pixel_y+=rand(-15,15)
					A--
					sleep(2)
			else
				var/mob/Bugs/Kekkai/S=new();src.Konchuu-=10
				src.icon_state="hands out";spawn(10)
					src.icon_state=""
				src.BugsInWorld.Add(S)
				if(S)
					S.Vitality=25+(src.Destruction_Bug_Health*20);S.Max_Stamina=25+(src.Destruction_Bug_Health*20);S.Max_Vitality=S.Vitality
					S.Owner=src
					S.Physique=rand(20,50)
					S.loc=locate(src.x, src.y, src.z)
					S.pixel_x+=rand(-15,15);S.pixel_y+=rand(-15,15)
			if(src.Summon_Limit==0)
				if(prob(5)) src.PPasives_Add("Clans/Aburame/Summon_Limit")
			if(src.Summon_Speed==0)
				if(prob(5)) src.PPasives_Add("Clans/Aburame/Summon_Speed")
	unsummonkonchuu()
		src.DelBugs()
	Placekonchuu()
		if(src.KBunshinOn)
			usr=src.controlled
		else
			usr=src
		if(src.firing)
			return
		if(src.Konchuu<1)
			usr<<"You don't have enough Destruction Bugs!!";return
		if(src.target)
			src.dir=get_dir(src,src.target)
		for(var/mob/M in oview(1))
			if(M)
				if(M.havekonchuu)
					src<<"You already have a bug on [M].";return
				src<<"You place a Female bug on [M]!"
				spawn(1200)
					if(M)
						if(M.havekonchuu&&M.konchuuperson==src)
							src<<"Your bug has fallen off."
							M<<"A bug has fallen off your shoulder?!"
							M.konchuudraining=0;M.havekonchuu=0;M.konchuuperson=""
				if(M.Kaiten||M.sphere)
					src<<"Your Destruction Bug died on [M]!";return
				src.Konchuu-=1;M.havekonchuu=1;M.konchuuperson="[src]"
	DestroyKonchuu()
		for(var/mob/M in world)
			if(M.konchuuperson=="[src]"&&M.havekonchuu)
				M<<"A Destruction Bug has fallen off your shoulder?";M.konchuudraining=0;M.havekonchuu=0;M.konchuuperson="";src<<"You take off the bug on [M]'s shoulder"
///////
	KonchuuDrain()
		for(var/mob/M in world)
			if(M.konchuuperson==src&&M.havekonchuu)
				if(M.konchuudraining)
					M.konchuudraining=0
					src<<"Your bug has fallen off."
					M<<"A bug has fallen off your shoulder?!"
					M.konchuudraining=0;M.havekonchuu=0;M.konchuuperson=""
					src<<"You stop draining [M]'s chakra.";sleep(20);return
				else
					M.konchuudraining=1
					src<<"You begin to drain [M]'s chakra."
					while(M&&M.konchuudraining)
						if(!M.knockedout)
							M.Chakra-=rand(30,100)
						sleep(10)
					return
	Konchuutracking()
		if(src.Konchuu<=1000)
			src<<"You don't have enough Destruction Bugs!";return
		src<<"You search for your Destruction Bugs."
		var/obj/X=new();X.icon='Icons/Jutsu/KekkaiMale.dmi';X.icon_state="tracking";X.name="Destruction Bug"
		usr.Frozen=1
		sleep(30)
		for(var/mob/M in world)
			if(M.konchuuperson==src&&M.havekonchuu)
				if(M.z==src.z)
					src<<"[M] is located at [M.x],[M.y]!"
				else
					src<<"[M] seems way too far off."
		usr.Frozen=0
		del(X)



	KekkaiKonchuuBunshinnoJutsu()
		for(var/mob/Bugs/Kekkai/A in view(5,src))
			if(A.icon!=src.icon&&A.Clone==0)
				A.icon=src.icon;A.Clone=1;A.overlays=src.overlays;A.density=1;A.Physique=src.Physique
			return
	KonchuuShield()
		if(src.Konchuu<350)
			src<<"Not enough Destruction Bugs!";return
		else
			src.UsingBugShield=1
			src.Handseals(10)
			if(src.HandsSlipped) return
			src<<output("You release a torrent of bugs!","Attack")
			src.Konchuu-=350
			for(var/turf/T in oview(4))
				var/mob/Bugs/BugShield/S=new();S.Owner=src;S.Physique=rand(20,50);S.loc=T
				if(S)
					src.BugsInWorld.Add(S)
					S.Vitality=25+(src.Destruction_Bug_Health*20);S.Max_Stamina=50+(src.Destruction_Bug_Health*20);S.Max_Vitality=S.Vitality
					S.Owner=src
					S.Physique=rand(20,50)
					S.loc=locate(src.x, src.y, src.z)
					S.pixel_x+=rand(-15,15);S.pixel_y+=rand(-15,15)
	MushiDama()
		if(src.Konchuu<100)
			src<<"Not enough Destruction Bugs!";return
		if(src.firing)
			return
		if(src.FrozenBind!=""||src.Frozen||src.Stun)
			src.AwardMedal("Bug Supply")
		src<<output("You send off a swarm of bugs!","Attack")
		for(var/turf/T in oview(1))
			var/mob/Bugs/Swarm/S=new()
			if(S)
				src.BugsInWorld.Add(S)
				S.Vitality=25+(src.Destruction_Bug_Health*20);S.Max_Stamina=50+(src.Destruction_Bug_Health*20);S.Max_Vitality=S.Vitality
				S.Owner=src;S.Physique=rand(20,50)
				S.Physique=rand(20,50)
				S.loc=locate(src.x, src.y, src.z)
				S.pixel_x+=rand(-5,5);S.pixel_y+=rand(-5,5)
			if(src.target)
				src.dir=get_dir(src,src.target);var/mob/M=src.target;walk_towards(S,M)
			else
				walk_rand(S)
		sleep(150)
		for(var/mob/Bugs/Swarm/B in src.BugsInWorld)
			B.Owner=null;src.BugsInWorld.Remove(B);B.loc=null
	KekkaiArashi()
		if(src.Konchuu<4000)
			src<<"Not enough Destruction Bugs!";return
		if(src.firing)
			return
		if(src.FrozenBind!=""||src.Frozen||src.Stun)
			src.AwardMedal("Bug Supply")
		src.Konchuu-=4000;src<<output("You send off a swarm of bugs!","Attack");var/Z=4
		while(Z>0)
			for(var/turf/T in oview(Z))
				if(!(T in oview(Z-1)))
					var/mob/Bugs/Kekkai/S=new()
					if(S)
						src.BugsInWorld.Add(S)
						S.Vitality=50+(src.Destruction_Bug_Health*20);S.Max_Stamina=50+(src.Destruction_Bug_Health*20);S.Max_Vitality=S.Vitality
						S.Owner=src;S.Physique=rand(20,50)
						S.Physique=rand(20,50)
						S.loc=locate(src.x, src.y, src.z)
						S.pixel_x+=rand(-5,5);S.pixel_y+=rand(-5,5)
			Z--
			sleep(1)
		spawn(300)
			for(var/mob/Bugs/Kekkai/S in src.BugsInWorld)
				if(S.IsArashi)
					S.Owner=null;src.BugsInWorld.Remove(S);S.loc=null

mob/proc
	SpecialSwarm(Mode="Health",Controllable=0,Number=1,Line=0,Circle=0,RequiredBugs=100)
		if(src.Konchuu<RequiredBugs)
			src<<"Not enough bugs! ([src.Konchuu]/[RequiredBugs])";return
		if(src.firing)
			return
		src<<output("You send off a swarm of bugs!","Attack")
		if(!Line&&!Circle)
			while(Number>0)
				var/mob/Bugs/SpecialSwarm/S=new()
				src.BugsInWorld.Add(S)
				S.Vitality=50+(src.Destruction_Bug_Health*20);S.Owner=src
				S.pixel_x+=rand(-5,5);S.pixel_y+=rand(-5,5)
				S.loc=src.loc
				S.Mode=Mode;S.Controllable=Controllable
				if(!Controllable)
					walk(S,src.dir)
				Number--
		else if(Circle)
			for(var/turf/T in getcircle(src,2))
				var/mob/Bugs/SpecialSwarm/S=new()
				src.BugsInWorld.Add(S)
				S.Vitality=50+(src.Destruction_Bug_Health*20);S.Owner=src
				S.pixel_x+=rand(-5,5);S.pixel_y+=rand(-5,5)
				S.loc=T
				S.Mode=Mode;S.Controllable=Controllable
				if(!Controllable)
					walk(S,get_dir(src,S))
		else
			while(Number>0)
				for(var/turf/T in oview(2,src))
					if(src.dir==get_dir(src,T)||src.dir==turn(get_dir(src,T),45)||src.dir==turn(get_dir(src,T),-45))
						var/mob/Bugs/SpecialSwarm/S=new()
						src.BugsInWorld.Add(S)
						S.Vitality=50+(src.Destruction_Bug_Health*20);S.Owner=src
						S.pixel_x+=rand(-5,5);S.pixel_y+=rand(-5,5)
						S.loc=T
						S.Mode=Mode;S.Controllable=Controllable
						if(!Controllable)
							walk(S,src.dir)
						Number--