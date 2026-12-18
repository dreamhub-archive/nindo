mob/Summons/NPC_Summons
	var
		DesignatedTarget
	New()
		..()
		src.Commence_Summon_AI()
	proc/Commence_Summon_AI()
		set background = 1
		if(src.client)
			return
		else
			var
				list/piv

			while(src.Vitality>0)
				Roam
				sleep(5)
				piv = list()
				while(piv.len<=0)
					if(src.FrozenBind==""||src.FrozenBind==null)
						step_rand(src)
						sleep(25)
						var/mob/O=src.Owner
						if(O&&O.target)
							piv+=src.attacker
						else
							sleep(50)
				var/A=pick(piv)
				if(src.DesignatedTarget)
					A=src.DesignatedTarget
				src.attacker=A
				while(get_dist(src.attacker,src)<=src.view&&!src.attacker:knockedout&&!src.attacker:Dead)
					var/SleepTimez=1
					sleep(SleepTimez)
					if(src.Stun>0) src.Stun--;sleep(1)
					if(src.Stun>0)
						src.Stun--
						sleep(1)
					if(src.Stamina<0)
						var/Drain=abs(src.Stamina)
						src.Stamina=0
						src.Vitality-=Drain
					if(src.Vitality<src.Max_Vitality*0.1)
						spawn(30)
							var/obj/Effects/SmokeCloud/S=new();S.loc=locate(src.x,src.y,src.z)
							src.loc=null
						walk_away(src,src.attacker,20,2)

				if(src.attacker:Dead||src.attacker:z!=src.z)
					src.attacker=null
				goto Roam
	Slugs
		Generic_Slug
			name="Slug"
			icon='Icons/NPCs/Summons/Slugs/Generic_Slug.dmi'
			Healer=1
			density=0
			Max_Vitality=20
			Vitality=20

			Stamina=20
			Max_Stamina=20

			Chakra=20
			Max_Chakra=20

			Physique=10
			Max_Physique=10

			Capacity=5
			Max_Capacity=5

			Control=30
			Max_Control=30
	Snakes
		Generic_Snake
			name="Snake"
			icon='Icons/NPCs/Summons/Snakes/Green_Snake.dmi'
			Max_Vitality=100
			Vitality=100

			Stamina=100
			Max_Stamina=100

			Chakra=100
			Max_Chakra=100

			Physique=30
			Max_Physique=30

			Capacity=10
			Max_Capacity=10

			Control=10
			Max_Control=10
		Poison_Snake
			name="Snake"
			icon='Icons/NPCs/Summons/Snakes/Green_Snake.dmi'
			Max_Vitality=100
			Vitality=100

			Stamina=100
			Max_Stamina=100

			Chakra=100
			Max_Chakra=100

			Physique=30
			Max_Physique=30

			Capacity=10
			Max_Capacity=10

			Control=10
			Max_Control=10