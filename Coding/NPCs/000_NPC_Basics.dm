mob/var
	NPC=0
	CNNPC=0
	tmp/alreadytalkingtohim=0
mob/NPC
	icon='Icons/NPCs/NPC_Basic.dmi'
	icon_state=""
	//Holds all NPCs.
	//When placing an Animal give their most youngest forms.
	NPC=1
	var
		Overriding_Target
		Species="Human"
		NPC_Type=""
	Merchants
		NPC_Type="Merchants"
		CNNPC=1
	Generic_Talkers
		NPC_Type="Talkers"
		var

		//Reason all of these start with A is so it's easier to get them via map states,
			AAHas_To_Say=""
			AATalkingSFX

			AAAuto_Talker=0
			AAAuto_Talk=""


			AARandom_Walker=0
			AARandom_Direction=0
			NeedsRandomBody=1
		New()
			..()
			if(NeedsRandomBody)
				src.Generate_Random_Body()
			src.Commence_AI()
		verb
			Command()
				set src in oview(1)
				set hidden=1
				if(usr.alreadytalkingtohim)
					return
				usr.alreadytalkingtohim=1;src.alreadytalkingtohim=1
				spawn(30)
					usr.alreadytalkingtohim=0;src.alreadytalkingtohim=0
				usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [AAHas_To_Say]</font></b>"

	Ninja
		NPC_Type="Ninja"
		Guard
			NPC_Type="Ninja Guard"
			Leaf_Village
				Village="Leaf"
				Leaf_Genin
					name="Leaf Genin(NPC)"
					rank="Genin"
				Leaf_Chuunin
					name="Leaf Chuunin(NPC)"
					rank="Chuunin"
				Leaf_Jounin
					name="Leaf Jounin(NPC)"
					rank="Jounin"
				Leaf_ANBU
					name="Leaf ANBU(NPC)"
					rank="ANBU"
			Rain_Village
				Village="Rain"
				Rain_Genin
					name="Rain Genin(NPC)"
					rank="Genin"
				Rain_Chuunin
					name="Rain Chuunin(NPC)"
					rank="Chuunin"
				Rain_Jounin
					name="Rain Jounin(NPC)"
					rank="Jounin"
				Rain_ANBU
					name="Rain ANBU(NPC)"
					rank="ANBU"
			Rock_Village
				Village="Rock"
				Rock_Genin
					name="Rock Genin(NPC)"
					rank="Genin"
				Rock_Chuunin
					name="Rock Chuunin(NPC)"
					rank="Chuunin"
				Rock_Jounin
					name="Rock Jounin(NPC)"
					rank="Jounin"
				Rock_ANBU
					name="Rock ANBU(NPC)"
					rank="ANBU"
			Sound_Village
				Village="Sound"
				Sound_Genin
					name="Sound Genin(NPC)"
					rank="Genin"
				Sound_Chuunin
					name="Sound Chuunin(NPC)"
					rank="Chuunin"
				Sound_Jounin
					name="Sound Jounin(NPC)"
					rank="Jounin"
				Sound_ANBU
					name="Sound ANBU(NPC)"
					rank="ANBU"
		New()
			..()
			src.Generate_Random_Body()
			src.Commence_AI()
	Teachers
		NPC_Type="Teachers"
		CNNPC=1
		Frozen=1
		Frozen2=1
		FrozenBind="Teacher"
		firing=1
		ImmuneToDeath=1
		var
			ClanSpecific=0
			TalkingSFX
			VillageSpecific=0//Determines whether or not they teach only to their village.
			LevelOfTeaching=0//Their level of teaching is determined on the economic background of the village.
			ChargingToTeach=0//If they're charging to teach, oh lordie lordie.
	Animals
		NPC_Type="Animal"
		var
			Random_Walker=0
			Random_Direction=0

			Fear_Level=2
			Speaks//Sound File

			Second_Icon
			AgeEvo_Second
			Third_Icon
			AgeEvo_Third

			Aggression=0
		Bump(mob/M)
			..()
			if(istype(M,/mob/))
				if(M==Owner||src.Aggression==0)
					return
				else
					var/Swiftt=0
					if(src.Owner)
						var/mob/A=src.Owner
						Swiftt=A.Pet_Swift
					if(src.AttackDelay)
						return
					src.AttackDelay=1
					flick("Attack",usr)
					src.Attacking(M,"Hands")
					sleep(11-Swiftt)
					src.AttackDelay=0
					return
		New()
			..()
			var/obj/Ax=new();Ax.icon='ShadowX3.dmi';Ax.pixel_y-=1;src.underlays+=Ax
			src.Commence_AI()