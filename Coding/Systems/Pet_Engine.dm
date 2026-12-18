mob/var
//Pet System
	Pet_Owner=0

	Pet_Name=""
	Pet_Species=""
	Pet_Age=0
	Pet_Age_EXP=0
	Pet_Icon=null

	Pet_Vitality=0
	Pet_Max_Vitality=0
	Pet_Chakra=0
	Pet_Max_Chakra=0
	Pet_Stamina=0
	Pet_Max_Stamina=0

	Pet_Physique=0
	Pet_Capacity=0
	Pet_Control=0

	PetOut=0

	Pet_Agetwo
	Pet_Agetwonum
	Pet_Agethree
	Pet_Agethreenum

mob/proc
	Tame(mob/NPC/Animals/M)
		if(M.Owner)
			src<<"You can't tame someone else's pet.";return
		else
			switch(input(usr,"Are you sure you'd like to Tame [M.name]? You can not have any other Pets, and this is permanent for the rest of your life.", "") in list ("Yes","No","Cancel"))
				if("Yes")
					usr.Pet_Name=input(usr,"Please select a name for your new [M.Species].") as text

					src.Pet_Owner=1
					src.Pet_Species=M.Species
					src.Pet_Age=M.Age
					src.Pet_Icon=M.icon
					src.Give_Skillcard("Drop_Pet")
					src.Give_Skillcard("Pickup_Pet")

					src.Pet_Vitality=M.Max_Vitality
					src.Pet_Max_Vitality=M.Max_Vitality

					src.Pet_Chakra=M.Max_Chakra
					src.Pet_Max_Chakra=M.Max_Chakra

					src.Pet_Stamina=M.Max_Stamina
					src.Pet_Max_Stamina=M.Max_Stamina

					src.Pet_Physique=M.Physique
					src.Pet_Capacity=M.Capacity
					src.Pet_Control=M.Control

					src.Pet_Agetwo=M.Second_Icon
					src.Pet_Agetwonum=M.AgeEvo_Second
					src.Pet_Agethree=M.Third_Icon
					src.Pet_Agethreenum=M.AgeEvo_Third

					M.Owner=src

	Drop_Pet()
		if(usr.inso)
			usr<<"You're currently fused with your pet.";return
		if(usr.PetOut)
			usr<<"Your pet is already out.";return
		if(usr.UsingDomu)
			return
		if(usr.Pet_Vitality<=0)
			usr<<"Your pet is knocked out!";return
		else
			usr<<"You drop [src.Pet_Name]."
			var/mob/NPC/Animals/P=new()
			P.icon=src.Pet_Icon
			usr.PetOut=1
			if(P)
				P.name=src.Pet_Name
				P.loc = src.loc
				P.Owner=src
				P.Species=src.Pet_Species
				P.Max_Stamina=src.Pet_Max_Stamina
				P.Max_Vitality=src.Pet_Max_Vitality
				P.Max_Chakra=src.Pet_Max_Chakra

				P.Stamina=src.Pet_Stamina
				P.Vitality=src.Pet_Vitality
				P.Chakra=src.Pet_Chakra

				P.Physique=src.Pet_Physique;P.Max_Physique=src.Pet_Physique
				P.Capacity=src.Pet_Capacity;P.Max_Capacity=src.Pet_Capacity
				P.Control=src.Pet_Control;P.Max_Control=src.Pet_Control
			//locate(usr.x+1, usr.y, usr.z)
			/*
			if(src.Pet_Agetwonum>0||src.Pet_Agetwonum!=null)
				if(src.Pet_Age>=src.Pet_Agetwonum)
					if(src.Pet_Agetwo!=null)
						P.icon=src.Pet_Agetwo
			if(src.Pet_Agethreenum>0||src.Pet_Agethreenum!=null)
				if(src.Pet_Age>=src.Pet_Agethreenum)
					if(src.Pet_Agethree!=null)
						P.icon=src.Pet_Agethree*/



	Pickup_Pet()
		for(var/mob/NPC/Animals/P in oview(1))
			if(P.Owner==usr)
				src.PetOut=0

				src.Pet_Stamina=P.Stamina
				src.Pet_Chakra=P.Chakra
				src.Pet_Vitality=P.Vitality

				del(P)
			else
				usr<<"This is not your pet."
	Aggressive()
		for(var/mob/NPC/Animals/P in oview(1))
			if(P.Owner==usr)
				if(!P.Aggression)
					P.Aggression = 1
					usr<<"Your dog will now attack anything it bumps into."
				else
					usr<<"Your dog will no longer attack anything."
					P.Aggression = 0

	Come()
		for(var/mob/NPC/Animals/P in oview(192,src))
			if(P.Owner==usr)
				P.Frozen=0
				walk_towards(P,src)