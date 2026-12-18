mob/var/tmp
	hyoushou=0
	InMirror=0

mob/proc
	MakyouHyoushou()
		src.Handseals(5)
		if(src.HandsSlipped) return
		var/X=4+src.Crystal_Ice_Mirrors_Range
		src.icon_state="handseal"
		spawn(8)
			src.icon_state=""
		var/obj/Center=new /obj/
		Center.loc=src.loc;Center.density=0
		for(var/turf/T in oview(X,src))
			if(!(T in oview(X-1)))
				var/obj/Jutsu/Elemental/Hyouton/DemonMirror/A=new();A.Vitality=4000;A.loc=locate(T.x,T.y,T.z);A.Owner=src;A.underlays+=src.overlays;A.underlays+=src.icon
				src.JutsuList+=A
		src.hyoushou=1;src.UnableToChargeChakra=1
		while(src.hyoushou&&!src.knockedout&&distance(src,Center)<20)
			var/ChakraLoss=(30000**(((distance(src,Center))/7)))
			if(ChakraLoss>50000) ChakraLoss=50000
			if(src.Chakra>=0)
				src.ChakraDrain(ChakraLoss)
			else
				for(var/obj/Jutsu/Elemental/Hyouton/DemonMirror/S in src.JutsuList)
					del(S)
				src.hyoushou=0;src.UnableToChargeChakra=0
			sleep(11)
		src.hyoushou=0;src.UnableToChargeChakra=0
		for(var/obj/Jutsu/Elemental/Hyouton/DemonMirror/O in src.JutsuList)
			del(O)