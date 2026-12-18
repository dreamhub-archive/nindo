mob/var/tmp/GateCharging=0
mob/var/tmp/SusanooCharging=0
mob/var/tmp/Charging=0
mob/var/tmp/Diving=0
//mob/var/tmp/HealGateTime=0
mob/var/tmp
	Charge_Delay=0
mob/GainedAfterLogIn/verb
	Z()
		set hidden=1
		if(src.TakenOverBody!="")
			src<<"You release your hold on [src.TakenOverBody]."
			for(var/mob/M in world)
				if(src.TakenOverBody==M)
					M.bcontrolled=null
					M.InYamanaka=0;M.StruggleAgainstYamanaka=0
			src.TakenOverBody="";src.firing=0;src.icon_state="";src.controlled=null
			src.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE;src.client.eye=src
		if(src.icon_state=="Katon"&&src.Frozen==1&&src.firing==2)
			src.icon_state="";return
		if(src.icon_state=="BowHold")
			return
		if(src.Charge_Delay||src.icon_state=="swimming"||usr.Status=="Asleep"||src.icon_state=="Katon")
			return
		if(usr.Mogu||usr.Frozen||usr.knockedout||usr.Stun>=1||usr.DoingHandseals||usr.doingG||usr.inso||usr.Kaiten||usr.ingat||usr.firing&&!usr.intank||usr.FrozenBind!=""&&usr.FrozenBind!="Syrup"&&usr.FrozenBind!="Spider Web"||usr.doingG||usr.Shibari||usr.UnableToChargeChakra)
			return
		if(usr.UsingDomu)
			usr<<"You are flowing your chakra into the rocks, you can't generate new chakra right now.";return
		usr.Frozen=1
		usr.Charging=1
		while(usr.Charging)
			if(usr.Guarding)
				usr.icon_state="Power"
				for(var/mob/Clones/Clone/B in world)
					if(B.Owner==usr)
						B:CallEffect()
				if(!src.Kage_Henshin&&!src.SusanooIn)
					if(src.Initial_Gate&&usr.Pill=="")
						usr.GateCharging+=1
					var/GateDamage=0
					if(usr.GateCharging>=2)
						if(usr.Initial_Gate&&usr.GateIn=="")
							usr<<"You unlock the first gate!"
							usr.GateCharging=0
							usr.GateIn="Initial"
							GateDamage=1
							var/count=0
							for(var/obj/ReleaseThingy/A in usr.client.screen)
								count=1
							if(count==0)
								usr.client.screen+=new/obj/ReleaseThingy
							while(usr.GateIn=="Initial")
								if(usr.Gate_Equalizer)
									GateDamage-=usr.Max_Physique
								usr.Vitality-=abs(GateDamage)
								sleep(10)
								usr.Death(usr)
							return
					if(usr.GateCharging>=3)
						if(usr.Heal_Gate&&usr.GateIn=="Initial")
							usr<<"You unlock the second gate!"
							usr.GateCharging=0
							usr.GateIn="Heal"
							usr.deathcount+=0.1
							usr.Hit_Vitals("Bones",rand(1,5))
							usr.Stamina=usr.Max_Stamina
							if(usr.Vitality<usr.Max_Vitality)
								usr.Vitality+=100
								if(usr.Vitality>usr.Max_Vitality)
									usr.Vitality=usr.Max_Vitality
							GateDamage=2
							var/count=0
							for(var/obj/ReleaseThingy/A in usr.client.screen)
								count=1
							if(count==0)
								usr.client.screen+=new/obj/ReleaseThingy
							while(usr.GateIn=="Heal")
								if(usr.Gate_Equalizer)
									GateDamage-=usr.Max_Physique
								usr.Vitality-=abs(GateDamage)
								sleep(10)
								usr.Death(usr)
							return
						if(usr.Life_Gate&&usr.GateIn=="Heal")
							usr<<"You unlock the third gate!"
							usr.CreateRocks("Strong")
							usr.GateCharging=0
							var/I='Base2.dmi';I+=rgb(160,36,14)
							usr.Oicon=usr.icon;usr.icon=I
							usr.overlays+='BEyes.dmi';usr.GateIn="Life"
							usr.Physique=usr.Max_Physique
							usr.Physique+=usr.Physique/8
							usr.deathcount+=0.5;usr.overlays+=/obj/Gates
							usr.Hit_Vitals("Bones",rand(1,5))
							spawn(30)
								usr.overlays-=/obj/Gates
							GateDamage=10
							var/count=0
							for(var/obj/ReleaseThingy/A in usr.client.screen)
								count=1
							if(count==0)
								usr.client.screen+=new/obj/ReleaseThingy
							while(usr.GateIn=="Life")
								if(usr.Gate_Equalizer)
									GateDamage-=usr.Max_Physique
								usr.Vitality-=abs(GateDamage)
								sleep(10)
								usr.Death(usr)
							return
						if(usr.Wound_Gate&&usr.GateIn=="Life")
							usr<<"You unlock the fourth gate!"
							usr.CreateRocks("Strong")
							usr.GateCharging=0;usr.GateIn="Wound";usr.deathcount+=2
							usr.overlays+=/obj/Gates1
							usr.Physique=usr.Max_Physique
							usr.Physique+=usr.Physique/8
							spawn(30)
								usr.overlays-=/obj/Gates1
							GateDamage=10
							var/count=0
							for(var/obj/ReleaseThingy/A in usr.client.screen)
								count=1
							if(count==0)
								usr.client.screen+=new/obj/ReleaseThingy
							usr.Hit_Vitals("Bones",rand(1,5))
							while(usr.GateIn=="Wound")
								if(usr.Gate_Equalizer)
									GateDamage-=usr.Max_Physique
								usr.Vitality-=abs(GateDamage)
								sleep(10)
								usr.Death(usr)
							return
						if(usr.Limit_Gate&&usr.GateIn=="Wound")
							usr<<"You unlock the fifth gate!"
							usr.CreateRocks("Strong")
							usr.GateCharging=0
							usr.GateIn="Limit"
							usr.Physique=usr.Max_Physique
							usr.Physique+=usr.Physique/5
							usr.deathcount+=2;usr.overlays+=/obj/Gates2
							spawn(30)
								usr.overlays-=/obj/Gates2
							GateDamage=20
							usr.Hit_Vitals("Bones",rand(3,6))
							usr.Hit_Vitals("Organs",rand(3,6))
							var/count=0
							for(var/obj/ReleaseThingy/A in usr.client.screen)
								count=1
							if(count==0)
								usr.client.screen+=new/obj/ReleaseThingy
							while(usr.GateIn=="Limit")
								if(usr.Gate_Equalizer)
									GateDamage-=usr.Max_Physique
								usr.Vitality-=abs(GateDamage)
								sleep(10)
								usr.Death(usr)
							return
						if(usr.View_Gate&&usr.GateIn=="Limit")
							usr<<"You unlock the sixth gate!"
							usr.CreateRocks("Strong")
							usr.GateCharging=0
							usr.GateIn="View"
							usr.deathcount+=2
							usr.Physique=usr.Max_Physique
							usr.Physique+=usr.Physique/3
							usr.glide_size=32
							usr.overlays+=/obj/Gates3
							spawn(30)
								usr.overlays-=/obj/Gates3
							GateDamage=20
							var/count=0
							for(var/obj/ReleaseThingy/A in usr.client.screen)
								count=1
							if(count==0)
								usr.client.screen+=new/obj/ReleaseThingy
							usr.Hit_Vitals("Bones",rand(1,5))
							while(usr.GateIn=="View")
								if(usr.Gate_Equalizer)
									GateDamage-=usr.Max_Physique
								usr.Vitality-=abs(GateDamage)
								sleep(10)
								usr.Death(usr)
							return
				else
					if(src.Kage_Henshin)
						if(src.Transformation_Shadow)
							src.Kage_Henshin_Transform_Rate++
							if(src.Kage_Henshin_Transform_Rate>5&&src.Kage_Henshin==1&&src.Warrior_Form)
								src.Kage_Henshin=2;src<<"You transform into the Warrior State!"
								src.overlays-='Icons/Player/Jutsu/KageWarriorForm.dmi';src.overlays+='Icons/Player/Jutsu/KageWarriorForm.dmi'
								sleep(10)
							if(src.Kage_Henshin_Transform_Rate>9&&src.Kage_Henshin==2&&src.Dragon_Form)
								src.Kage_Henshin=2;src<<"You transform into the Dragon State!"
								src.overlays-='Icons/Player/Jutsu/KageDragonForm.dmi';src.overlays+='Icons/Player/Jutsu/KageDragonForm.dmi'
								sleep(10)
					if(usr.SusanooIn)
						usr.icon_state="hands out"
						usr.SusanooCharging++

						if(usr.SusanooCharging>4&&usr.SusanooIn<2&&usr.Susanoo_Skelleton)
							usr.SusanooIn=2;usr<<"You release the Bones of the Susanoo!"
							var/obj/Jutsu/Uchiha/Susanoo_Bones/K=new();K.Owner=usr
							usr.SusanooList.Add(K)
							K.name="[usr]";K.loc=usr.loc;walk_towards(K,usr)
//
						if(usr.SusanooCharging>9&&usr.SusanooIn<3&&usr.Susanoo_Armor)
							usr.SusanooIn=3;usr<<"You release the Armor of the Susanoo!"
							var/obj/Jutsu/Uchiha/Susanoo_Armor/K=new();K.Owner=usr
							usr.SusanooList.Add(K)
							K.name="[usr]";K.loc=usr.loc;walk_towards(K,usr)
//
			else
				if(usr.intank)
					usr.GatheredUpMeatTankCalories+=1
					if(usr.GatheredUpMeatTankCalories==1)
						usr<<"You begin to charge up for a Meat Tank Rush Attack!"
					usr.calories-=2
					if(usr.GatheredUpMeatTankCalories>=2)
						usr<<"You have charged up [usr.GatheredUpMeatTankCalories] calories!"

				else if(usr.ChargingRaikyuu)
					usr.icon_state="Power"
					usr.Chakra-=usr.Chakra/usr.Control
					for(var/obj/Jutsu/Elemental/Raiton/Raikyuu/A in oview(3))
						if(findtext(A.icon_state,"Raikyuu",1,0)==1&&A.Owner==usr)
							A.ChargedDamage+=round((usr.Capacity/10)+usr.Lightningball_Charge_Speed)
				else if(usr.RasenganCharge)
					var/Charge_Speed=5+src.Chidori_Charge_Speed
					Charge_Speed=Charge_Speed*0.01
					usr.RasenganD+=Charge_Speed
					usr.Chakra-=Charge_Speed/(usr.Rasengan_Drain_No_More+1)
				else if(usr.ChidoriCharge)
					usr.icon_state="weapon"
					var/Charge_Speed=5+src.Chidori_Charge_Speed
					Charge_Speed=Charge_Speed*0.01
					if(usr.Raikirion&&usr.ChidoriD<1500)
						usr.ChidoriD+=Charge_Speed
						usr.Chakra-=Charge_Speed/(usr.Chidori_Drain_No_More+1)
					else
						if(usr.ChidoriD<1200)
							usr.ChidoriD+=Charge_Speed
							usr.Chakra-=Charge_Speed/(usr.Chidori_Drain_No_More+1)
				else if(usr.UserChargingForChakraPunch)
					usr.ChargedChakraForPunch+=(usr.Chakra/rand(10,13))
					usr.Chakra-=usr.Chakra/rand(8,14)
					if(usr.ChargedChakraForPunch>1000)
						usr.ChargedChakraForPunch=1000
				else if(usr.UserChargingForChakraKick)
					usr.ChargedChakraForKick+=(usr.Chakra/rand(10,13))
					usr.Chakra-=usr.Chakra/rand(8,14)
					if(usr.ChargedChakraForKick>1000)
						usr.ChargedChakraForKick=1000
				else if(usr.ChargingForBaikaNoJutsu&&usr.calories>2)
					if(usr.BaikaCharged>(3+usr.Body_Expansion_Size_Cap))
						usr<<"You can't charge anymore, that is your limit!";return
					usr.calories-=4
					usr.BaikaCharged+=2
					usr<<output("You charged up [usr.BaikaCharged] calories and have [usr.calories] left!","Attack")
				else
					if(!usr.ChidoriCharge&&!usr.RasenganCharge&&usr.GateIn=="")
						usr.icon_state="handseal"
						if(usr.ChakraResevoir<=0)
							usr.ChakraResevoir=0
							usr<<"You have no chakra left to draw out!"
							usr.Stamina-=(usr.Max_Stamina/50)
							return
						if(usr.Chakra<usr.Max_Chakra)
							var/Drain=src.Control*3*(src.Charge_Speed+1)
							usr.Chakra+=Drain
							usr.ChakraResevoir-=(Drain/(src.Reserved_Chakra+1))
							if(usr.Chakra>usr.Max_Chakra)
								usr.Chakra=usr.Max_Chakra
					//		if(prob(80))
					//			usr.exp+=pick(0.5,1)
					else
						return
			sleep(10)
mob/GainedAfterLogIn/verb/ZRelease()
	set hidden=1
	usr.client.removeGrid()
//	if(usr.InEisou)
//		for(var/obj/Jutsu/Elemental/Raiton/EisouHead/A in world)
//			if(A.Owner==usr)
//				del(A)
	if(usr.KaitenCharge&&!src.Kaiten)
		usr.KaitenCharge+=1
	if(src.icon_state=="swimming"||src.Mogu)
		return
	for(var/obj/Jutsu/Kiro/ShurikenStar/S in src.JutsuList)
		if(S.Owner==src)
			src.Chakra+=100
			del(S)
	if(src.Clan=="Sabaku")
		for(var/obj/Jutsu/Sand/kyuu/K in src.JutsuList)
			if(K.Owner==usr)
				del(K)
		for(var/obj/Jutsu/Sand/SandWave/S in world)
			if(S.Owner==usr)
				del(S)
		for(var/obj/Jutsu/Sand/SandTurf/S2 in world)
			if(S2.Owner==usr)
				del(S2)
	for(var/obj/Nara/KageNui/A in src.shadowList)
		if(A.Owner==src)
			del(A)
	if(src.doingG)
		return
	if(usr.CastingGenjutsu)
		usr.GenjutsuCanceling()
	usr.Frozen=0
	usr.Charging=0
	usr.Charge_Delay=1
	spawn(15)
		usr.Charge_Delay=0
/*
	if(usr.TimeToAttack==9)
		src.TimeToAttack=10
		var/style = "<style>BODY {margin:0;font:arial;background:black;\
			color:white;}</style>"
		sd_Alert(usr, "You charged your chakra!","[src]",,,,0,"400x150",,style)
		for(var/obj/Effects/ZMash/AAC in src.client.screen)
			del(AAC)*/
	if(usr.Guarding)
		usr.icon_state="Block"
	else
		if(usr.icon_state=="handseal")
			usr.icon_state=""
	if(usr.ChargingRaikyuu)
		for(var/obj/Jutsu/Elemental/Raiton/Raikyuu/A in oview(3))
			if(A.Owner==usr)
				walk(A,usr.dir)
				flick("blast",usr)
				usr.ChargingRaikyuu=0
	if(usr.RasenganCharge)
		usr.RasenganCharge=0
	if(usr.intank&&usr.GatheredUpMeatTankCalories>=1)
		var/A=usr.GatheredUpMeatTankCalories
		if(A>10)
			A=10
		while(A>0)
			A--;step(usr,usr.dir);sleep(1)
	if(usr.ChidoriCharge)
		usr.ChidoriCharge=0
	if(usr.UserChargingForChakraPunch)
		usr.UserChargingForChakraPunch=0
		usr<<output("You have 30 seconds to utilize the chakra charged into your punch before it ends!","Attack")
		usr<<"Click X+A/S to strike the ground but end your Chakra Punch energy."
		spawn(300)
			usr.ChargedChakraForPunch=0
	if(usr.UserChargingForChakraKick)
		usr.UserChargingForChakraKick=0
		usr<<output("You have 30 seconds to utilize the chakra charged into your kick before it ends!","Attack")
		spawn(300)
			usr.ChargedChakraForKick=0
	if(usr.ChargingForBaikaNoJutsu)
		var/obj/Effects/SmokeCloud/A=new();A.loc=usr.loc
		usr.ChargingForBaikaNoJutsu=0;view()<<"<font color=silver><b><font face=verdana>[usr]: Baika No Jutsu!!"
		usr<<output("You have 100 seconds until the jutsu ends, if you don't already waste your calories!","Attack")
		spawn(1000)
			if(usr&&usr.BaikaCharged)
				usr.BaikaCharged=0;usr<<output("Your technique ended.","Attack")

mob/var/tmp
	Guarding=0

//Guard
mob/GainedAfterLogIn/verb
	G()
		set hidden=1
/*		if(usr.InEisou)
			for(var/obj/Jutsu/Elemental/Raiton/EisouHead/A in oview(100))
				if(A.Owner==usr&&A.MainHead)
					A.Execute();return
		if(usr.GenerativeScrollOn)
			if(usr.PressAButton=="X")
				usr<<"You gained 100 EXP!"
				usr.exp+=100
				for(var/obj/Effects/ZMash/A in usr.client.screen)
					del(A)
				for(var/obj/Effects/XMash/A in usr.client.screen)
					del(A)
				usr.PressAButton=""
				if(usr.GenerativeScrollOn==2)
					if(prob(15))
						for(var/obj/Passives/Type_Ninjutsu/AAAElements/Fire_Style/Fire_Style/ASD in usr.Passives)
							ASD.Current_Number+=1
				if(usr.GenerativeScrollOn==3)
					if(prob(15))
						for(var/obj/Passives/Type_Ninjutsu/AAAElements/Wind_Style/Wind_Style/ASD in usr.Passives)
							ASD.Current_Number+=1
				if(usr.GenerativeScrollOn==4)
					if(prob(15))
						for(var/obj/Passives/Type_Ninjutsu/AAAElements/Earth_Style/Earth_Style/ASD in usr.Passives)
							ASD.Current_Number+=1
				if(usr.GenerativeScrollOn==5)
					if(prob(15))
						for(var/obj/Passives/Type_Ninjutsu/AAAElements/Water_Style/Water_Style/ASD in usr.Passives)
							ASD.Current_Number+=1
				if(usr.GenerativeScrollOn==6)
					if(prob(15))
						for(var/obj/Passives/Type_Ninjutsu/AAAElements/Lightning_Style/Lightning_Style/ASD in usr.Passives)
							ASD.Current_Number+=1
			if(usr.PressAButton=="Z")
				usr.CanUseScroll=0
				spawn(150)
					usr.CanUseScroll=1
				usr<<"Wrong button!"
				for(var/obj/Effects/ZMash/A in usr.client.screen)
					del(A)
				for(var/obj/Effects/XMash/A in usr.client.screen)
					del(A)
				usr.PressAButton=""
				usr.GenerativeScrollOn=0
				usr.Frozen=0
		if(usr.sphere)
			usr.SandAttack()*/
		if(src.icon_state=="BowHold")
			return
		if(usr.Mogu||usr.firing||usr.Status=="Asleep")
			return
		else
			if(src.target)
				src.dir=get_dir(src,src.target)
			if(usr.icon_state=="swimming"&&src.Dive)
				for(var/turf/Landscape/Water/A in oview(0,src))
					if(A.DeepWater)
						src.SoundEngine('Dive.wav',100)
						usr.layer=A.layer-1
						usr.icon_state=""
						usr.Diving=1
						if(usr.client)
							usr.client.screen+=new/obj/HUD/Air
						usr<<"You dive into the water!"
				return
			if(usr.Diving)
				if(usr.Stamina<=0)
					usr<<"You don't have enough Stamina to get back up!";return
				usr<<"You Re-emerge from the water."
				src.SoundEngine('Surface.wav',100)
				usr.icon_state="swimming"
				usr.layer=4
				usr.Diving=0
				for(var/obj/HUD/Air/D in src.client.screen)
					del(D)
				return
			usr.icon_state="Block"
			usr.Guarding=1
			usr.Endurance=usr.Endurance+src.Impenetrable
			while(usr.Guarding)
				if(usr.Genjutsu_Release==1)
					usr.gencounter=1
				if(usr.LeftHandSheathe||usr.RightHandSheathe)
					usr.Deflection=1
				sleep(10)
			usr.Deflection=0
	GRelease()
		set hidden=1
		if(usr.Mogu||usr.firing||usr.Status=="Asleep")
			return
		if(usr.Diving||usr.icon_state=="swimming")
			return
		usr.Endurance=usr.MEndurance
//		if(usr.BoneMembrane)
//			usr.Endurance=100000
		if(usr.icon_state=="Block")
			usr.icon_state=""
		usr.Guarding=0;usr.gencounter=0
		if(usr.Kaiten)
			usr.Kaiten=0
/*		if(usr.UsingDomuCrush)
			usr.UsingDomuCrush=0
			if(usr.DotonCrushTarget!=null)
				var/mob/P=usr.DotonCrushTarget
				for(var/obj/Jutsu/Elemental/Doton/DorouDomu/Objects in range(1,P))
					if(Objects.Owner==usr)
						Objects.icon_state="[Objects.icon_state]A"
				if(P.BoneMembrane) P.DamageProc(50,"Health",usr)
				else P.DamageProc(1500,"Health",usr)
				for(var/turf/T in range(1,P))
					var/a=rand(3,5)
					while(a>0)
						spawn()P.Bloody()
						a--
				sleep(10)
				if(!P.knockedout)
					P.sight &= ~BLIND
				usr.DotonCrushTarget=null
				for(var/obj/Jutsu/Elemental/Doton/DorouDomu/O in range(1,P))
					if(O.Owner==usr)
						del(O)

			else
				for(var/obj/Jutsu/Elemental/Doton/DorouDomu/Objects in range(10,usr))
					spawn()
						if(Objects.Owner==usr)
							Objects.icon_state="[Objects.icon_state]A"
							sleep(10)
							del(Objects)
			usr<<"You stop using Iwakazushi and release the Earth."
			for(var/obj/SkillCards/DorouDomuCrush/AC in usr.LearnedJutsus)
				AC.DelayIt(1200,usr,"Nin")
			usr.DotonCrushTarget=null
		if(usr.TimeToAttack==7)
			src.TimeToAttack=8
			var/style = "<style>BODY {margin:0;font:arial;background:black;\
				color:white;}</style>"
			sd_Alert(usr, "You guarded!","[src]",,,,0,"400x150",,style)
			for(var/obj/Effects/XMash/AAC in src.client.screen)
				del(AAC)
		for(var/obj/Jutsu/Elemental/Raiton/Raikyuu/R in orange(20,usr))
			if(R.Owner==usr)
				del(R)
*/















////////////
obj/Gates
	icon='Icons/Jutsu/Gatez.dmi'
	icon_state="2"
	layer = MOB_LAYER
	New()
		overlays+=/obj/Gates/A
		overlays+=/obj/Gates/B
		overlays+=/obj/Gates/C
	A
		icon_state="1"
		pixel_x = -32
	B
		icon_state="3"
		pixel_x = 32
	C
		icon_state="4"
		pixel_y = 32
obj/Gates1
	icon='Icons/Jutsu/Gatez.dmi'
	icon_state="2A"
	layer = MOB_LAYER
	New()
		overlays+=/obj/Gates1/A
		overlays+=/obj/Gates1/B
		overlays+=/obj/Gates1/C
	A
		icon_state="1A"
		pixel_x = -32
	B
		icon_state="3A"
		pixel_x = 32
	C
		icon_state="4A"
		pixel_y = 32
obj/Gates2
	icon='Icons/Jutsu/Gatez.dmi'
	icon_state="2B"
	layer = MOB_LAYER
	New()
		overlays+=/obj/Gates2/A
		overlays+=/obj/Gates2/B
		overlays+=/obj/Gates2/C
	A
		icon_state="1B"
		pixel_x = -32
	B
		icon_state="3B"
		pixel_x = 32
	C
		icon_state="4B"
		pixel_y = 32
obj/Gates3
	icon='Icons/Jutsu/Gatez.dmi'
	icon_state="2C"
	layer = MOB_LAYER
	New()
		overlays+=/obj/Gates3/A
		overlays+=/obj/Gates3/B
		overlays+=/obj/Gates3/C
	A
		icon_state="1C"
		pixel_x = -32
	B
		icon_state="3C"
		pixel_x = 32
	C
		icon_state="4C"
		pixel_y = 32

obj/ChakraSystem
	icon='Icons/Jutsu/NarutoStuff.dmi'
	icon_state="Aura"
	invisibility=99
obj/ChakraCoils
	icon='Icons/Jutsu/Chakra Pulse.dmi'
	invisibility=100
mob/var/tmp/Struggle=0
mob/verb/CENTER()
	set name="DADAMNSPACEBUTTON"
	set hidden=1
	usr.Struggle+=0.5
	usr.Struggle+=0.5
	usr.Struggle+=0.25
	if(usr.deathcount>2&&!src.Persistent_Struggler)
		usr.Struggle-=0.5
	if(usr.deathcount>5&&!src.Persistent_Struggler)
		usr.Struggle-=0.25
	if(usr.Tough&&usr.deathcount<7)
		usr.Struggle+=0.5
	if(usr.deathcount>5)
		usr.Struggle-=0.25
	if(prob(1)&&!src.Struggler)
		src.PPasives_Add("Basic/Death_Passives/Struggler")
	if(prob(1)&&!src.Persistent_Struggler)
		src.PPasives_Add("Basic/Death_Passives/Persistent_Struggler")
	if(prob(1)&&!src.Tough)
		src.PPasives_Add("Basic/Death_Passives/Tough")
///////////

mob
	verb/C()
		set name="C"
		set hidden=1
		if(usr.Charging&&usr.Chakra_Sensor)
			usr.client.removeGrid()
			usr.client.drawGrid(10)
			usr.client.radarUpdate()
			return
/*		for(var/mob/A in oview(1))
			if(usr.NinjutsuKnowledge>1000&&usr.GenjutsuKnowledge>1000)
				usr.SavedHengeIcon=A.icon;usr.SavedHengeName=A.name;A.SavedHengeIconState=A.icon_state
				usr.SavedHengeOverlays=list(A.overlays)
				usr<<"Your saved henge icon has been set to [A.name]'s icon. This is only until you logout."
*/
	verb/CRelease()
		set name="CRelease"
		set hidden=1
		usr.client.removeGrid()
/*
obj
	verb/C()
		set src in oview(1)
		set name="C"
		set hidden=1
		if(usr.NinjutsuKnowledge>1000&&usr.GenjutsuKnowledge>1000)
			usr.SavedHengeIcon=src.icon;usr.SavedHengeName=src.name;usr.SavedHengeIconState=src.icon_state
			usr.SavedHengeOverlays=list(src.overlays)
			usr<<"Your saved henge icon has been set to [src.name]'s icon. This is only until you logout."


*/
obj/ReleaseThingy
	icon='Icons/HUD/cancel.dmi'
	icon_state="Release"
	layer = MOB_LAYER+999
	screen_loc="19,19"
	Click()
	//	if(usr.Pill!="")
	//		usr.Pill=""
	//		usr<<"You stop the effects of the pill."
		if(usr.GateIn!="")
			usr<<"You release the [usr.GateIn] gate!"
			usr.GateIn=""
			usr.icon=usr.Oicon
			usr.overlays-='Icons/Player/BEyes.dmi'
			usr.Physique=usr.Max_Physique
			usr.glide_size=0
			sleep(1)
		del(src)