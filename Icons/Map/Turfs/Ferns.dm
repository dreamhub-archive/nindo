obj/Cityscape
	icon='Icons/Map/Turfs/Cityscape.dmi'
	Lamp
		icon_state="Lamp"
		layer=5
obj/Landscape
	Ferns
		icon='Icons/HUD/Pickupables.dmi'
		icon_state="Ferns"
		density=0
		layer=4
		var
			AOriginal_Icon_State=""
			AGrowth="Growth"
			ASeasonal=""
			APath=""

			ANoSenseOfGrowth=0
			ARare=1
		proc
			Growth_Cycle()
				if(src.AGrowth=="Grown")
					if(src.ASeasonal=="Summer"&&Season!="Summer"||src.ASeasonal=="Winter"&&Season!="Winter"||src.ASeasonal=="Spring"&&Season!="Spring"||src.ASeasonal=="Fall"&&Season!="Fall")
						if(!src.ANoSenseOfGrowth)
							src.icon_state="FernsGone"
						else
							src.icon_state=""
						src.AGrowth="Seed"

				if(src.AGrowth=="Seed")
					if(prob(50))
						if(src.ASeasonal=="Summer"&&Season!="Summer"||src.ASeasonal=="Winter"&&Season!="Winter"||src.ASeasonal=="Spring"&&Season!="Spring"||src.ASeasonal=="Fall"&&Season!="Fall")
							return

						src.AGrowth="Grown"
						src.icon_state=AOriginal_Icon_State
		New()
			..()
			while(src)
				src.Growth_Cycle()
				sleep((rand(600,72000))*(ARare+1))
		verb
			Command()
				set src in oview(1)
				set name="Command"
				set hidden=1
				if(layer==1&&usr.layer!=1)
					return
				if(src.AGrowth=="Seed")
					usr<<"There's nothing there."
				else
					src.AGrowth="Seed"
					if(!src.ANoSenseOfGrowth)
						src.icon_state="FernsGone"
					else
						src.icon_state=""

					var/C = APath

					var/T = text2path("/obj/Inventory/Materials/Ferns/[C]")
					var/obj/Inventory/Materials/Ferns/O = T
					var/TsThere=0
					for(O in usr.Materials)
						TsThere=1;O.Amount++;O.Update()
					if(!TsThere)
						var/obj/Inventory/Materials/A = new T
						A.MerchantOwner=null;A.MerchantHasIt=0
						usr.Materials+=A