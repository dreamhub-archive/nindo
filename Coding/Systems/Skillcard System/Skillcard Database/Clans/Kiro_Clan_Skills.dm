obj/Slots
	Skillcards
		Spiral_Star
			icon_state="Spiral Star"
			Activate(mob/M)
				var/RasenHoshi=0
				for(var/obj/Jutsu/Kiro/ShurikenStar/A in world)
					if(A.Owner==M)
						RasenHoshi=1
						del(A)
				if(RasenHoshi)
					src.DelayIt(15,M)
					return
				src.Uses+=1
				M.RasenHoshi()
		Spiral_Star_Projectile
			icon_state="Spiral Star Projectile"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(15,M)
				M.RasenHoshiProjectile()
		Tornado_Blade
			icon_state="Tornado Blade"
			Activate(mob/M)
				src.Uses+=1
			//	src.DelayIt(15,M)
				M.Tornado_Blade()