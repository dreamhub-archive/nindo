mob/var/tmp
	ButterflyDance=0
	PaperStyleDance=0



mob/proc/DoIHavePaper()
	var/HavePaper=0
	for(var/obj/Inventory/Items/Ninja_Items/Paper/A in src.contents)
		HavePaper=1;A.Amount-=1;A.Update()
	if(!HavePaper)
		src<<"You've ran out of paper."
		src.PaperStyleDance=0

obj/Jutsu/Paper
	icon='Icons/Jutsu/PaperObjects.dmi'
	JutsuLevel=1
	density=1

	Butterfly_Dance
		density=0
		layer=MOB_LAYER+1
		icon_state="butterflydance"
	Butterflies
		density=0
		icon_state="butterfly"
		var
			FirstSpawned
		New()
			..()
			while(src)
				if(src.FirstSpawned)
					step_rand(src)
					sleep(rand(2,5))
				else
					step_rand(src)
					for(var/mob/M in oview(3,src))
						if(M.client)
							M<<"There is a [M.Village] ninja at [M.x],[M.y]."
					sleep(100)
	Shuriken
		icon_state="shuriken"
		var/Rating=1
		New()
			..()
			spawn(25)
				del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.Kaiten||M.sphere)
					del(src)
				Rating=round(Rating/10)
				if(Rating<1) Rating=1
				if(Rating>45) Rating=45
				Rating=Rating*0.01
				var/damage=round(M.Max_Vitality*Rating)
				if(!O.Paper_Cut)
					damage=0
				M.DamageProc(damage,"Health",O)
				if(damage>0)
					spawn() M.Bloody();M.Bloody();M.Bloody()
					view(M)<<output("<font color=#BB0000 size=2>[M] was penetrated by the paper attack!([damage])</font>","Attack")
				del(src)
	Spear
		icon_state="Spearthrow"
		New()
			..()
			flick("Spearthrowform",src)
			spawn(5)
				walk(src,src.dir)
		Bump(A)
			if(ismob(A))
				var/mob/M=A
				var/mob/O=src.Owner
				if(M.Kaiten||M.sphere)
					src.CreateSmoke("Strong")
					del(src)
				var/damage=round(M.Max_Vitality*0.75,M.Max_Vitality*0.95)
				if(!O.Paper_Cut)
					damage=0
				M.DamageProc(damage,"Health",O)
				spawn() M.Bloody();M.Bloody();M.Bloody()
				spawn() src.CreateSmoke("Strong")
				spawn()
					var/turf/T=src.loc
					PushBackOfEpicProportions(O,5,T)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob/var/tmp/Folding=1
mob/proc
	PaperStyleDance(Uses)
		var/A=round(Uses/100)
		if(A<1)
			A=1
		src<<"You enter the Paper Controlling Stance!"
		src<<"Guarding how now become a paper fading tactic."
		src.PaperStyleDance=A
		if(A>5)
			src<<"You have progressed so far in controlling Paper that you don't even have to guard, it'll just take paper from you and you'll avoid any hit."
		while(src.PaperStyleDance)
			src.Chakra-=10
			src.DoIHavePaper()
			if(src.knockedout)
				src.PaperStyleDance=0
			sleep(100)
		src<<"You exit the stance."
	Origami_Bird_Projectile()
		var/obj/Inventory/Throwable_Weapons/Paper/Origami_Bird/BA=new()

		var/obj/Jutsu/Weapons/A=new();A.Path=BA.Path;A.icon_state=BA.Icon_State_Used;A.Paper=BA.Paper;A.Clay=BA.Clay;A.SeIconstate=BA.SeIconstate;A.Clay_Speed=BA.Clay_Speed
		A.Damage1=BA.Damage1;A.Damage2=BA.Damage2;A.Type=BA.Type;BA.Amount--;BA.Update()
		A.Throwing_Speed=BA.Throwing_Speed-(src.Throwing_Speed/10);A.Critical_Ratio=BA.Critical_Ratio

		A.loc=src.loc;A.dir=src.dir;A.Owner=src
		A.icon_state="Paper Form"
		sleep(20-src.Folding_Time)
		A.icon_state=BA.Icon_State_Used
		walk(A,src.dir)
	Origami_Spider_Projectile()
		var/obj/Inventory/Throwable_Weapons/Paper/Origami_Spider/BA=new()

		var/obj/Jutsu/Weapons/A=new();A.Path=BA.Path;A.icon_state=BA.Icon_State_Used;A.Paper=BA.Paper;A.Clay=BA.Clay;A.SeIconstate=BA.SeIconstate;A.Clay_Speed=BA.Clay_Speed
		A.Damage1=BA.Damage1;A.Damage2=BA.Damage2;A.Type=BA.Type;BA.Amount--;BA.Update()
		A.Throwing_Speed=BA.Throwing_Speed-(src.Throwing_Speed/10);A.Critical_Ratio=BA.Critical_Ratio

		A.loc=src.loc;A.dir=src.dir;A.Owner=src
		A.icon_state="Paper Form"
		sleep(20-src.Folding_Time)
		A.icon_state=BA.Icon_State_Used
		walk(A,src.dir)

	Origami_Shuriken()
		if(src.hyoushou||src.caught||src.knockedout||src.Stun>=1||src.Frozen||src.Status=="Asleep"||src.FrozenBind!=""||src.Kumosenkyuu||src.Shibari||src.CastingGenjutsu||src.client.eye!=src)
			return


		src.Folding=1;src.icon_state="Controlling";src<<"You begin folding the paper!"
		sleep(30-src.Folding_Time)
		src.Folding=0;src.icon_state=""


		flick("throwL",src)