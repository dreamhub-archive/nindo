mob/Login()
	var/A='Base2.dmi'
	A+=rgb(src.SkinsRed,src.SkinsGreen,src.SkinsBlue)
	src.icon=A
	src.loc=locate(1,1,1)
	src.Add_Gender()
	src.Add_Eye_Color()
	src.verbs+=typesof(/mob/GainedAfterLogIn/verb)
	src.Give_Starting_Passives()


mob/var/tmp
	HairBase
	HairBangs
	HairTop
	HairBack
	HairR
	HairB
	HairG
mob/verb/Chuunin_Vest_Add()
	src.overlays+='Leaf_Jounin_Suit.dmi'
	src.overlays+='Leaf_Chuunin_Vest.dmi'
	src.overlays+='Shoes.dmi'
mob/verb/WeaponAdd()
	src.overlays+='L-HandedBladeSheathe.dmi'
	src.overlays+='L-HandedBladeStrap.dmi'
mob/verb/HeadbandAdd()
	src.overlays-='Headband.dmi'
	src.overlays+='Headband.dmi'
mob/verb/HeadbandTake()
	src.overlays-='Headband.dmi'
mob/verb/Lolhair()
//	src.overlays+='Long.dmi'
//	src.overlays+='Pants.dmi'
	var/obj/A='BaseHairstyle.dmi'
	switch(input(src,"Choose Hairstyle?",text)in list("Bald","Buz-Cut","Customize","Nevermind"))
		if("Bald")
			src.overlays-=src.HairBase
			src.overlays-=src.HairBangs
			src.overlays-=src.HairTop
			src.overlays-=src.HairBack
			src.HairBase=null
			src.HairBangs=null
			src.HairTop=null
			src.HairBack=null
		if("Buz-Cut")
			var/b = input(usr,"How light do you want it? (alpha).",) as num
			A+=rgb(0,0,0,b)
			src.overlays-=src.HairBase
			src.overlays-=src.HairBangs
			src.overlays-=src.HairTop
			src.overlays-=src.HairBack
			src.HairBase=null
			src.HairBangs=null
			src.HairTop=null
			src.HairBack=null
			src.HairBase=A
		if("Customize")
			src.overlays-=src.HairBangs
			src.overlays-=src.HairBase
			src.overlays-=src.HairTop
			src.overlays-=src.HairBack
			src.HairBase=A
			switch(input(src,"Choose a Back.",text)in list(\
			"Long","Ponytail","Spikey Ponytail","Carrot","None"))
				if("Long")
					src.HairBack='Long.dmi'
				if("Ponytail")
					src.HairBack='Ponytail.dmi'
				if("Spikey Ponytail")
					src.HairBack='Ponytail_Spikey.dmi'
				if("Carrot")
					src.HairBack='Ponytail_Carrot.dmi'

			switch(input(src,"Choose a Front.",text)in list(\
			"Covering Eye(Left)","Covering Eye(Right)","Forehead Spikes","Parted Bangs"\
			,"Parted Bangs","Side Swept(Left)","Side Swept(Right)","None"))
				if("Covering Eye(Left)")
					src.HairBangs='Eye_Covering_Left.dmi'

				if("Covering Eye(Right)")
					src.HairBangs='Eye_Covering_Right.dmi'
				if("Forehead Spikes")
					src.HairBangs='ForeheadBangs.dmi'
				if("Parted Bangs")
					src.HairBangs='Parted_Bangs.dmi'
				if("Side Swept(Left)")
					src.HairBangs='Side_Swept_Left.dmi'
				if("Side Swept(Right)")
					src.HairBangs='Side_Swept_Right.dmi'

			switch(input(src,"Choose a Top.",text)in list(\
			"Pigtails","Pigtail(Left)","Pigtail(Right)","Spikes","None"))
				if("Pigtails")
					src.HairTop='Pigtails.dmi'
				if("Pigtail(Left)")
					src.HairTop='Ponytail_Side_Left.dmi'
				if("Pigtail(Right)")
					src.HairTop='Ponytail_Side_Right.dmi'
				if("Spikes")
					src.HairTop='Spikes.dmi'
			var/Red = input(usr,"How much red.",) as num
			var/Blue = input(usr,"How much blue.",) as num
			var/Green = input(usr,"How much green blabla.",) as num
			src.HairR=Red
			src.HairB=Blue
			src.HairG=Green

			src.HairBase+=rgb(src.HairR,src.HairB,src.HairG)
			src.HairBangs+=rgb(src.HairR,src.HairB,src.HairG)
			src.HairTop+=rgb(src.HairR,src.HairB,src.HairG)
			src.HairBack+=rgb(src.HairR,src.HairB,src.HairG)
	//		src.Hair=A
	src.overlays+=src.HairBase
	src.overlays+=src.HairBangs
	src.overlays+=src.HairTop
	src.overlays+=src.HairBack
mob/verb
	Punch()
		var/a=rand(1,5)
		if(a==1)
			flick("Attack",src)
		if(a==2)
			flick("Attack1",src)
		if(a==3)
			flick("Attack2",src)
		if(a==4)
			flick("AttackJyuuken",src)
		if(a==5)
			flick("AttackJyuuken2",src)
	Run()
		src.icon_state="running"
	Walk()
		src.icon_state=""
mob/var
	SkinsRed=100
	SkinsGreen=66
	SkinsBlue=44

	EyesRed=83
	EyesGreen=153
	EyesBlue=173

	Gender="Male"

mob/proc/Add_Eye_Color()
	src.overlays-='Eyes.dmi'
	src.overlays-='MaleEyes.dmi'
	if(src.Gender=="Male")
		src.overlays+='MaleEyes.dmi'
	if(src.Gender=="Female")
		src.overlays+='FemaleEyes.dmi'
	var/A='Eyes.dmi'
	A+=rgb(src.EyesRed,src.EyesGreen,src.EyesBlue)
	src.overlays+=A
mob/proc/Add_Gender()
	src.overlays-='MouthOverlay.dmi'
	src.overlays+='MouthOverlay.dmi'
	src.overlays-='Boxers.dmi'
	src.overlays-='Panties.dmi'
	src.overlays-='Bra.dmi'
	if(src.Gender=="Male")
		src.overlays+='Boxers.dmi'
	else
		src.overlays+='Panties.dmi'
		src.overlays+='Bra.dmi'

mob/verb/ChangeGender()
	if(src.Gender=="Male")
		src.Gender="Female"
		src.Add_Eye_Color()
		src.Add_Gender()
	else
		src.Gender="Male"
		src.Add_Eye_Color()
		src.Add_Gender()
mob/verb/Change_Eye_Color_To_Blue()
	src.EyesRed=83
	src.EyesGreen=153
	src.EyesBlue=173
	src.Add_Eye_Color()
mob/verb/Change_Eye_Color_To_Sharingan()
	src.EyesRed=189
	src.EyesGreen=59
	src.EyesBlue=50
	src.Add_Eye_Color()
mob/verb/Change_Eye_Color_To_Green()
	src.EyesRed=84
	src.EyesGreen=157
	src.EyesBlue=101
	src.Add_Eye_Color()
mob/verb/Change_Eye_Color_To_Byakugan()
	src.EyesRed=236
	src.EyesGreen=251
	src.EyesBlue=233
	src.Add_Eye_Color()
mob/verb/Change_Eye_Color_To_Purple()
	src.EyesRed=101
	src.EyesGreen=91
	src.EyesBlue=161
	src.Add_Eye_Color()
mob/verb/Change_Eye_Color_To_Black()
	src.EyesRed=0
	src.EyesGreen=0
	src.EyesBlue=0
	src.Add_Eye_Color()

mob/verb/Increase_Gate()
	src.SkinsRed+=10
	var/A='Base2.dmi'
	A+=rgb(SkinsRed,SkinsGreen,SkinsBlue)
	src.icon=A
	src.Add_Gender()
	src.Add_Eye_Color()
	src<<"This is your current Skin Tone: [src.SkinsRed],[src.SkinsGreen],[src.SkinsBlue]. Racist..."
mob/verb/Decrease_Gate()
	src.SkinsRed+=10
	var/A='Base2.dmi'
	A+=rgb(SkinsRed,SkinsGreen,SkinsBlue)
	src.icon=A
	src.Add_Gender()
	src.Add_Eye_Color()
	src<<"This is your current Skin Tone: [src.SkinsRed],[src.SkinsGreen],[src.SkinsBlue]. Racist..."

mob/verb/Decrease_Blue()
	src.SkinsBlue-=2
	var/A='Base2.dmi'
	A+=rgb(SkinsRed,SkinsGreen,SkinsBlue)
	src.icon=A
	src.Add_Gender()
	src.Add_Eye_Color()
	src<<"This is your current Skin Tone: [src.SkinsRed],[src.SkinsGreen],[src.SkinsBlue]. Racist..."

mob/verb/Increase_Blue()
	src.SkinsBlue+=2
	var/A='Base2.dmi'
	A+=rgb(SkinsRed,SkinsGreen,SkinsBlue)
	src.icon=A
	src.Add_Gender()
	src.Add_Eye_Color()
	src<<"This is your current Skin Tone: [src.SkinsRed],[src.SkinsGreen],[src.SkinsBlue]. Racist..."

mob/verb/Decrease_Skin_Tone()
	src.SkinsRed-=2
	src.SkinsGreen-=2
	src.SkinsBlue-=2
	var/A='Base2.dmi'
	A+=rgb(SkinsRed,SkinsGreen,SkinsBlue)
	src.icon=A
	src.Add_Gender()
	src.Add_Eye_Color()
	src<<"This is your current Skin Tone: [src.SkinsRed],[src.SkinsGreen],[src.SkinsBlue]. Racist..."


mob/verb/Increase_Skin_Tone()
	src.SkinsRed+=2
	src.SkinsGreen+=2
	src.SkinsBlue+=2
	var/A='Base2.dmi'
	A+=rgb(SkinsRed,SkinsGreen,SkinsBlue)
	src.icon=A
	src.Add_Gender()
	src.Add_Eye_Color()
	src<<"This is your current Skin Tone: [src.SkinsRed],[src.SkinsGreen],[src.SkinsBlue]. Racist..."