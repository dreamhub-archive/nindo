obj/Slots
	Skillcards
		Crystal_Ice_Mirrors
			icon_state="Crystal Ice Mirrors"
			Activate(mob/M)
				if(M.hyoushou)
					for(var/obj/Jutsu/Elemental/Hyouton/DemonMirror/S in world)
						if(S.Owner==M)
							del(S)
					sleep(1)
					M.hyoushou=0
					M.UnableToChargeChakra=0
					src.DelayIt(600,M,"Clan")
					return
				src.Uses+=1
				M.MakyouHyoushou()