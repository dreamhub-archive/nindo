var/list
	Mystic_Forest_Frog=list("")
	Mystic_Forest_Crocodile=list("")
	Wasteland_Snakes=list("")
obj/Spawners
	density=0
	invisibility=101
	layer=99999
	var
		Limits=5

	Sound_Village
	Sound_Wasteland
		Spawner_SoundWasteland_Snake
			Limits=15
			New()
				..()
				while(src)
					var/Count=0
					for(var/mob/NPC/Animals/Snake/Sound_Wasteland_Snake/D in Wasteland_Snakes)
						Count++
					if(Count<src.Limits)
						var/mob/NPC/Animals/Snake/Sound_Wasteland_Snake/F=new();F.loc=src.loc
						Wasteland_Snakes.Add(F)
					sleep(300)
	Mystic_Forest
		Spawner_MysticForest_Crocodile
			New()
				..()
				while(src)
					var/Count=0
					for(var/mob/NPC/Animals/Crocodile/Mystic_Forest_Crocodile/D in Mystic_Forest_Crocodile)
						Count++
					if(Count<src.Limits)
						var/mob/NPC/Animals/Crocodile/Mystic_Forest_Crocodile/F=new();F.loc=src.loc
						Mystic_Forest_Crocodile.Add(F)
					sleep(300)
		Spawner_MysticForest_Frog
			New()
				..()
				spawn()
					while(src)
						var/Count=0
						for(var/mob/NPC/Animals/Frog/Mystic_Forest_Frog/D in Mystic_Forest_Frog)
							Count++
						if(Count<src.Limits)
							var/mob/NPC/Animals/Frog/Mystic_Forest_Frog/F=new();F.loc=src.loc
						//	Mystic_Forest_Frog.Add(F)
						sleep(300)