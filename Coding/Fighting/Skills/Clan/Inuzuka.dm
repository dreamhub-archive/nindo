mob/var/tmp
	inso=0
	intsu=0
	ingat=0
	ManBeastClaws=0
	inchoke=0
mob/Bump(mob/src)
	..()
	if(istype(src,/turf))//if it's turf...
		return//return...
	if(istype(src,/obj))//if it's obj...
		return//return...
	if(src&&usr&&usr.inchoke||src&&usr&&src.inchoke)
		return
 if(istype(src,/turf))//if it's turf...
  return//return...
 if(istype(src,/mob/Bugs/)&&src.Owner==usr)
  usr.loc=src.loc
  return
 if(istype(src,/mob/Bees/)&&src.Owner==usr)
  usr.loc=src.loc
  return

 else if(usr.Rasenganon)
  if(src.Chidorion||src.Raikirion)
   usr.Frozen=1;src.Frozen=1
   usr.firing=1;src.firing=1
   usr<<"You clash your Rasengan with [src]'s Chidori!";src<<"You clash your Chidori with [usr]'s Rasengan!"
   while(usr.Rasenganon&&src.Chidorion||usr.Rasenganon&&src.Raikirion)
   	sleep(10)
    usr.RasenganD-=50
    src.ChidoriD-=50
 //   spawn() for(var/mob/M in oview(7))
  //   Quake_Effect(M,10,1)
    if(prob(50))
     usr.CreateSmoke("Light");src.CreateSmoke("Light")
    if(prob(25))
     usr.CreateCrator();src.CreateCrator()
   usr.Frozen=0;src.Frozen=0
   src.firing=0;usr.firing=0
   if(usr.Rasenganon)
    usr.RasenganD=5000
    usr.Attacking(src,"Hands")
   if(src.Chidorion)
    src.ChidoriD=5000
    src.Attacking(usr,"Hands")
 else if(usr.Chidorion||usr.Raikirion)
  if(src.Rasenganon)
   usr.Frozen=1;src.Frozen=1
   usr.firing=1;src.firing=1
   usr<<"You clash your Chidori with [src]'s Rasengan!";src<<"You clash your Rasengan with [usr]'s Chidori!"
   while(src.Rasenganon&&usr.Chidorion||src.Rasenganon&&usr.Raikirion)
   	sleep(10)
    src.RasenganD-=50
    usr.ChidoriD-=50
    spawn()
  //   for(var/mob/M in oview(7))
 //     Quake_Effect(M,10,1)
     if(prob(50))
      usr.CreateSmoke("Light");src.CreateSmoke("Light")
     if(prob(25))
      usr.CreateCrator();src.CreateCrator()
   usr.Frozen=0;src.Frozen=0
   src.firing=0;usr.firing=0
   if(src.Rasenganon)
    src.RasenganD=5000
    src.Attacking(usr,"Hands")
   if(usr.Chidorion)
    usr.ChidoriD=5000
    usr.Attacking(src,"Hands")

 else if(usr.intank)//MEAT TANK
  var/Damage=round(rand(usr.Physique*505,usr.Physique*1005))
  if(usr.GatheredUpMeatTankCalories>=1)
  	Damage=Damage*(usr.GatheredUpMeatTankCalories)
  Damage=Damage/src.Endurance
  if(usr.GatheredUpMeatTankCalories<=0)
  	Damage=600
  src.DamageProc(Damage,"Stamina",usr)
  view()<<"[usr] hit [src] by the Human Boulder for [Damage]!"//say it to those who are near you...
  if(usr.intankele=="Fire")
  	src.Burning+=rand(5,10)
  if(usr.intankele=="Lightning")
  	if(prob(75))
  		src.Shock_Effect()
  step_rand(src);step(src,src.dir);step(src,src.dir)
  if(usr.GatheredUpMeatTankCalories>=1)
  	step_rand(src);step(src,src.dir);step(src,src.dir)
  usr.GatheredUpMeatTankCalories=0
 else if(usr.intsu)
  var/damage=round(rand(usr.Physique*150,usr.Physique*300))
  src.DamageProc(damage/(src.Endurance),"Stamina",usr)
  view()<<"[usr] hit [src] with their Tsuuga for [damage/(src.Endurance)]!"
  if(usr.ManBeastClaws)
  	src.DamageProc(damage/(src.Endurance),"Health",usr)
  	spawn()
  		src.Bloody();src.Bloody();src.Bloody()
  src.HitBack(4,rand(1,8))
 else if(usr.ingat)
  var/damage=round(rand(usr.Physique*350,usr.Physique*500))*usr.ingat
  src.DamageProc(damage/(src.Endurance),"Stamina",usr)
  if(usr.ingat==2)
  	view()<<"[usr] hit [src] with their Garouga for [damage/(src.Endurance)]!"
  else
  	view()<<"[usr] hit [src] with their Gatsuuga for [damage/(src.Endurance)]!"
  if(usr.ManBeastClaws)
  	src.DamageProc(damage/(src.Endurance),"Health",usr)
  	spawn()
  		src.Bloody();src.Bloody();src.Bloody()
  step(src,usr.dir);step(src,src.dir);step(src,src.dir);step(src,src.dir)
/* else if(usr.usingA == 1)
  var/Damage=src.Max_Vitality*0.02
  if(src&&usr)
   if(src.Stamina>0)
    Damage=src.Max_Stamina*(0.02)
    src.Stamina-=Damage
   else
    src.Vitality-=Damage
   spawn()M.Bloody()
   view()<<"[src] was hit for [Damage] damage by [usr]'s arm bone!"
   src.Death(usr)*/
 else if(usr.InGarou)
  if(src&&usr)
   if(src.InGarou)
   	spawn() src.HitBack(4,(src.dir-4))
   	spawn() usr.HitBack(4,(usr.dir-4))
    if(prob(5))
     src.InGarou=0
    if(prob(5))
     usr.InGarou=0
   else
    src.DamageProc(rand(1,10),"Health",usr)
    src.DamageProc(rand(10,50),"Stamina",usr)
    spawn() src.Bloody()
   	spawn() src.HitBack(4,(src.dir-2))
  else
   return



mob/var/tmp/Jujin=0
mob
	proc
		JuujinBunshin()
			if(src.inso==1)
				usr<<"Not while in Soutourou!"
			if(!src.shika)
				usr<<"You must be in Four Legged Technique!"
				return
			if(!usr.PetOut)
				usr<<"Your pet isn't out!"
				return
			else
				src.ChakraDrain(10000)
				usr.Handseals(1)
				if(usr.HandsSlipped) return
				for(var/mob/NPC/Animals/M in oview(1))
					if(M.Owner==usr)
						if(M.Jujin)
							usr.Jujin=0
							M.Jujin=0
							M.overlays=null
							M.icon=src.Pet_Icon
							if(src.Pet_Agetwonum>0||src.Pet_Agetwonum!=null)
								if(src.Pet_Age>=src.Pet_Agetwonum)
									if(src.Pet_Agetwo!=null)
										M.icon=src.Pet_Agetwo
							if(src.Pet_Agethreenum>0||src.Pet_Agethreenum!=null)
								if(src.Pet_Age>=src.Pet_Agethreenum)
									if(src.Pet_Agethree!=null)
										M.icon=src.Pet_Agethree
							return
						src.Jujin=1
						sleep(3)
						M.icon=src.icon
						M.shika=1
						var/obj/Effects/SmokeCloud/S=new();S.loc=locate(M.x,M.y,M.z)
						M.overlays+=src.overlays
						sleep(5)
						M.Jujin=1
		Tsuuga()
			if(src.ingat||src.Kaiten||src.firing||src.icon_state=="Swimming")
				return
			if(src.inso == 1)
				usr<<"Not while in Soutourou!"
			else
				if(src.target)
					src.dir=get_dir(src,src.target)
				src.intsu=1;src.firing=1
				src.overlays-='Icons/Jutsu/Tsuuga.dmi';src.overlays+='Icons/Jutsu/Tsuuga.dmi'
				sleep(30)
				src.intsu=0;src.overlays-='Icons/Jutsu/Tsuuga.dmi';src.firing=0
		Gatsuuga()
			if(src.ingat||src.Kaiten||src.firing||src.icon_state=="Swimming")
				return
			if(src.inso)
				return
			else
				for(var/mob/NPC/Animals/P in oview(11,usr))
					if(!src.Jujin||!P.Jujin)
						usr<<"You need to use Man Beast Clone first!"
						return
					src.firing=1;src.ingat=1;P.ingat=1
					src.overlays-='Icons/Jutsu/Tsuuga.dmi';P.overlays-='Icons/Jutsu/Tsuuga.dmi'
					src.overlays+='Icons/Jutsu/Tsuuga.dmi';P.overlays+='Icons/Jutsu/Tsuuga.dmi'
					src.Constant()
					P.Constant()
					if(src.target)
						var/mob/T=src.target
						var/a=25
						while(a>0&&T)
							var/d=get_dir(usr,T)
							if(src.dir!=d)
								src.dir=turn(src.dir,45)
							if(P.dir!=d)
								P.dir=turn(P.dir,-45)
							step(usr,src.dir)
							step(P,P.dir)
							a--
							sleep(2)
					else
						walk(usr,src.dir)
						walk(P,P.dir)
						sleep(30)
					walk(usr,0)
					walk(P,0)
					src.ingat=0
					P.ingat=0
					src.overlays-='Icons/Jutsu/Tsuuga.dmi'
					P.overlays-='Icons/Jutsu/Tsuuga.dmi'
					P.Normal()
					src.Normal()
					src.firing=0