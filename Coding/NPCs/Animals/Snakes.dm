mob/NPC/Animals/Snake
	Species="Snake"
	Random_Walker=1
	Random_Direction=1
	Fear_Level=2
	Sound_Wasteland_Snake
		icon='Icons/NPCs/Animals/Green_Snake.dmi'
		Vitality=100
		Max_Vitality=100
		Stamina=100
		Max_Stamina=100
		Del()
			Wasteland_Snakes-=src
			src.loc=null;src.Owner=null;src.icon=null
			for(var/V in src.vars)
				V=null
				sleep(1)
			..()




