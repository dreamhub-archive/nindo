mob/var/tmp
	ParticleCharge=1
	AkametsukiTrack=0
	Akametsuki=0
mob/Kyomou/verb
	AkametsukiSearch()
		set name="Akametsuki Search"
		set category="Doujutsu"
		if(usr.AkametsukiTrack)
			usr.AkametsukiTrack=0
			usr.firing=0
			usr.controlled=null
			usr.client.perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE
			usr.client.eye=usr
			for(var/mob/Kyomou/AkametsukiTrack/P in world) if(P.Owner == usr) del(P)
		else
			usr.firing=1
			var/mob/Kyomou/AkametsukiTrack/P=new()
			P.loc=locate(usr.x-1,usr.y,usr.z)
			P.Owner=usr
			usr.controlled = P
			usr.client.perspective=EYE_PERSPECTIVE|EDGE_PERSPECTIVE
			usr.client.eye = P
			usr.AkametsukiTrack=1
	ChangeParticles()
		set name="Change Particles"
		set category="Doujutsu"
		usr.ParticleCharge=input(usr,"Set your Particle Charge.") as num


obj/Kyomou
	Particles
		icon = 'Icons/Jutsu/GenjutsuTechniques.dmi'
		icon_state = "strong"
		mouse_opacity = 0
		layer=MOB_LAYER+1
		invisibility=100
		var
			Owner

	Makam
		icon = 'Icons/Jutsu/GenjutsuTechniques.dmi'
		icon_state = "strong"
		layer=MOB_LAYER+1
		screen_loc="1,1 to 19,19"
		mouse_opacity = 0
mob/Kyomou/AkametsukiTrack
	name=""
	density=0
mob/var/list/tmp/ParticlesList=list("")
mob/proc
	Akametsuki(Uses)
		if(src.Akametsuki)
			src<<"You deactivate your Akametsuki."
			src.Akametsuki=0
			src.ChakraSight(0)
			src.see_invisible=0;src.see_infrared=0
			src.verbs-=/mob/Kyomou/verb/ChangeParticles;src.verbs-=/mob/Kyomou/verb/AkametsukiSearch
			src.overlays-='REyes.dmi'
		else
			src<<"You activate your Akametsuki.";src.see_invisible=100;src.see_infrared=src.Max_Chakra*2
			src.Akametsuki=1
			src.overlays-='REyes.dmi';src.overlays+='REyes.dmi'
			src.ChakraSight(1)
			var/ChakraDrain=20
			for(var/obj/Passives/Clans/Kyomou/Akametsuki_Adept/ar in src.Passives)
				ChakraDrain=0
			src<<"Create a handseal to release particles!"
			while(src.Akametsuki)
				src.Chakra-=ChakraDrain
				sleep(rand(10,50))
				for(var/obj/Kyomou/Particles/ac in src.ParticlesList)
					if(ac.Owner)
						del(ac)
				if(src.icon_state=="handseal")
					for(var/turf/T in oview(2*src.Akametsuki,src))
						var/obj/Kyomou/Particles/B=new();B.loc=T;B.Owner=src;src.ParticlesList+=B
					var/AB=0;AB-=src.Capacity;AB+=src.Control;AB-=src.Physique;AB+=src.ParticleCharge
					AB+=src.ParticleCharge
					var/ParticleDoesThis="CDamage1"
					if(AB>50)
						ParticleDoesThis="CDamage2"
					if(AB==51)
						ParticleDoesThis="Resevoir"
					if(AB>=85)
						ParticleDoesThis="HDamage1"
					if(AB>=-45)
						ParticleDoesThis="HDamage2"
					if(AB>=-65)
						ParticleDoesThis="SDamage2"
					if(AB>100)
						ParticleDoesThis="SDamage1"
					if(AB>120&&AB<140)
						ParticleDoesThis="GenKaiShutOff"
					if(AB==99.5)
						ParticleDoesThis="Screw Movements"
					if(AB==12.5)
						ParticleDoesThis="Stun"
					if(AB==100)
						ParticleDoesThis="Sharingan"
					if(AB==200)
						ParticleDoesThis="Byakugan"
					if(ParticleDoesThis=="CDamage1")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									var/Damage=rand(100,500)
									M.Chakra-=Damage
					if(ParticleDoesThis=="CDamage2")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									var/Damage=rand(100,1000)
									M.Chakra-=Damage
					if(ParticleDoesThis=="Resevoir")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									M.ChakraResevoir-=rand(100,500)
					if(ParticleDoesThis=="HDamage1")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									var/Damage=rand(15,25)
									M.Vitality-=Damage
					if(ParticleDoesThis=="HDamage2")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									var/Damage=rand(1,250)
									M.DamageProc(Damage,"Health",src)
									spawn() M.Bloody()
					if(ParticleDoesThis=="HDamage3")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									var/Damage=rand(-15,-25)
									M.Vitality-=Damage
					if(ParticleDoesThis=="SDamage1")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									var/Damage=rand(5,100)
									M.Stamina-=Damage
					if(ParticleDoesThis=="SDamage2")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									var/Damage=rand(5,1000)
									M.Stamina-=Damage
					if(ParticleDoesThis=="GenKaiShutOff")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									M.gencounter=1
					if(ParticleDoesThis=="Screw Movements")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									var/randz=rand(2,4)
									if(randz==2)
										M.client:dir=SOUTH
									if(randz==3)
										M.client:dir=WEST
									if(randz==4)
										M.client:dir=EAST
									spawn(5)
										M.client:dir=NORTH
					if(ParticleDoesThis=="Stun")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src)
									M.Stun+=5
									if(M.Stun>5)
										M.Stun=5
					if(ParticleDoesThis=="Sharingan")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src&&M.Sharingan_Activated)
									M.Sharingan()
					if(ParticleDoesThis=="Byakugan")
						for(var/mob/M in oview(2*src.Akametsuki,src))
							spawn()
								if(M!=src&&M.bya)
									M.ByakuganOn()