mob/var/tmp
	Polarity=""



mob/proc/Set_Polarity(Element="")
	if(Element=="")
		src<<"You set your Polarity back to Normal!";src.Polarity="";return
	else
		src<<"You set your main Chakra to [Element], thus your chakra will transfer into that Element!"
		src.Polarity=Element

mob/proc
	Bring_Life_To_Clay()
		if(src.icon_state=="swimming"||src.icon_state=="Controlling"||src.SoundSpinningKick||src.knockedout||src.buyou||src.Mogu||src.FuuinjutsuHandseal||src.CastingGenjutsu||src.Status=="Asleep"||src.intank||src.Guarding||src.DoingHandseals||src.doingG||src.inso||src.Kaiten||src.sphere||src.ingat||src.firing||src.FrozenBind!=""&&src.FrozenBind!="Spider Web"&&src.FrozenBind!="Syrup"||src.doingG||src.Chidorion||src.Rasenganon)
			return
		spawn() viewers()<<sound('SFX/SEAL2.wav',0,0,1)
		src.icon_state="handseal";spawn(10)
			src.icon_state=""
		for(var/obj/Jutsu/Weapons/A in oview(25))
			if(A.Clay==1&&A.Owner==src)
				spawn() src.ChakraDrain(100)
				spawn()
					A.SoundEngine('SFX/Smoke.wav',10)
					var/obj/Effects/SmokeCloud/SS=new();SS.loc=A.loc;walk(A,0)
				A.Clay=2;A.Exploding=1;A.Elementz=src.Polarity;A.icon_state=A.SeIconstate;A.Move_Delay=A.Clay_Speed
				if(findtext("bird",A.SeIconstate))
					A.layer=5;A.density=0
				if(findtext("spider",A.SeIconstate))
					A.Clay=3
				spawn(100)
					if(A&&A.Clay<3)
						A.Explode()
				spawn(300)
					if(A&&A.Clay==3)
						A.Explode()
	Detonation_Clay()
		if(src.icon_state=="swimming"||src.icon_state=="Controlling"||src.SoundSpinningKick||src.knockedout||src.buyou||src.Mogu||src.FuuinjutsuHandseal||src.CastingGenjutsu||src.Status=="Asleep"||src.intank||src.Guarding||src.DoingHandseals||src.doingG||src.inso||src.Kaiten||src.sphere||src.ingat||src.firing||src.FrozenBind!=""&&src.FrozenBind!="Spider Web"&&src.FrozenBind!="Syrup"||src.doingG||src.Chidorion||src.Rasenganon)
			return
		spawn() viewers()<<sound('SFX/SEAL2.wav',0,0,1)
		src.icon_state="handseal";spawn(10)
			src.icon_state=""
		for(var/obj/Jutsu/Weapons/A in oview(19))
			if(A.Clay==2&&A.Owner==src)
				src.ChakraDrain(100)
				A.Explode()