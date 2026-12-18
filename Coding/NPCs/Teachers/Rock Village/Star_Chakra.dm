mob/NPC/Teachers/Village
	Rock
		Clan=""
		Village="Rock"
		rank="Jounin"
		The_Star
			The_Star_Fragment
				name="The Star Fragment"
				Gender="Male"
				ClanSpecific=0
				New()
					..()
					spawn()
						src.icon=null
				verb
					Command()
						set src in oview(1)
						set name="Command"
						set hidden=1
						if(usr.alreadytalkingtohim)
							return
						usr.alreadytalkingtohim=1
						if(src.VillageSpecific)
							if(usr.Village!=src.Village)
								usr<<"It's a beautiful jewel.";usr.alreadytalkingtohim=0;return

						usr<<"The jewel radiats its chakra around you."

						if(prob(30))
							src.Vitality-=rand(50,100)
						usr.PPasives_Add("Ninjutsu/Morning_Peacock_Passives/Exposed_To_The_Star")
						usr.alreadytalkingtohim=0