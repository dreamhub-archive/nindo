mob/var/tmp
	BindingSpell=0
mob/proc
	Binding_Snake_Glare_Spell()
		var/GotBlood=0
		for(var/obj/Blood/A in oview(1,src))
			if(A.Owner==src)
				GotBlood=1
		if(GotBlood)
			src<<"You need some of your blood to summon the Binding Snakes."
		src.ChakraDrain(10000)
		src.Handseals(10)
		if(src.HandsSlipped) return
		src.BindingSpell=1
		var/turf/T=src.loc
		for(var/mob/M in oview(1))
			M.overlays-='Binding_Snake.dmi';M.overlays+='Binding_Snake.dmi'
			while(src.BindingSpell&&M)
				M.FrozenBind="Binding Snake";M.Frozen=0;M.firing=1
				if(src.loc!=T)
					src.BindingSpell=0
				sleep(5)
			if(M.FrozenBind=="Binding Snake")
				M.FrozenBind="";M.Frozen=0;M.firing=0;M.overlays-='Binding_Snake.dmi'

		src.BindingSpell=0

