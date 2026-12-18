obj/Landscape
	Signs
		name="Sign"
		icon='Icons/Map/Turfs/Cityscape.dmi'
		Signs
			icon_state="Sign1"
			var
				WhatItSays=""
			New()
				..()
				src.overlays+=/obj/Landscape/Signs/Sign_Top
			verb
				Command()
					set src in oview(1)
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					usr.alreadytalkingtohim=1
					spawn(5)
						usr.alreadytalkingtohim=0
					usr<<"<CENTER><b>[WhatItSays]</CENTER></b>"


		Sign_Top
			name="Sign Top"
			icon_state="Sign2"
			pixel_y=32
		Statue_Signs
			var
				WhatItSays=""
			verb
				Command()
					set src in oview(1)
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					usr.alreadytalkingtohim=1
					spawn(5)
						usr.alreadytalkingtohim=0
					usr<<"<CENTER><b>[WhatItSays]</CENTER></b>"

turf/Landscape
	Signs
		Shop_Signs
			icon='Icons/Map/Turfs/Signs.dmi'