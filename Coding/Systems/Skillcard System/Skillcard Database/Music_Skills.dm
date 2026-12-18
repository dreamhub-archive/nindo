obj/Slots
	Skillcards
		Play_Guitar
			icon_state="Play Guitar"
			Deactivate(mob/M)
				M.GuitarPlaying()
				src.TurnedOn=0
			Activate(mob/M)
				if(M.icon_state=="swimming"||M.icon_state=="Controlling"||M.SoundSpinningKick||M.knockedout||M.buyou||M.Mogu||M.FuuinjutsuHandseal||M.CastingGenjutsu||M.Status=="Asleep"||M.intank||M.Guarding||M.DoingHandseals||M.doingG||M.inso||M.Kaiten||M.sphere||M.ingat||M.firing||M.FrozenBind!=""&&M.FrozenBind!="Spider Web"&&M.FrozenBind!="Syrup"||M.doingG||M.Chidorion||M.Rasenganon||M.LeftHandSheathe||M.RightHandSheathe)
					return
				src.Uses+=1
				src.TurnedOn=1
				M.GuitarPlaying()
		Play_Ocarina
			icon_state="Play Ocarina"
			Deactivate(mob/M)
				M.OcarinaPlaying()
				src.TurnedOn=0
			Activate(mob/M)
				if(M.icon_state=="swimming"||M.icon_state=="Controlling"||M.SoundSpinningKick||M.knockedout||M.buyou||M.Mogu||M.FuuinjutsuHandseal||M.CastingGenjutsu||M.Status=="Asleep"||M.intank||M.Guarding||M.DoingHandseals||M.doingG||M.inso||M.Kaiten||M.sphere||M.ingat||M.firing||M.FrozenBind!=""&&M.FrozenBind!="Spider Web"&&M.FrozenBind!="Syrup"||M.doingG||M.Chidorion||M.Rasenganon||M.LeftHandSheathe||M.RightHandSheathe)
					return
				src.Uses+=1
				src.TurnedOn=1
				M.OcarinaPlaying()
		Play_Flute
			icon_state="Play Flute"
			Deactivate(mob/M)
				M.FlutePlaying()
				src.TurnedOn=0
			Activate(mob/M)
				if(M.icon_state=="swimming"||M.icon_state=="Controlling"||M.SoundSpinningKick||M.knockedout||M.buyou||M.Mogu||M.FuuinjutsuHandseal||M.CastingGenjutsu||M.Status=="Asleep"||M.intank||M.Guarding||M.DoingHandseals||M.doingG||M.inso||M.Kaiten||M.sphere||M.ingat||M.firing||M.FrozenBind!=""&&M.FrozenBind!="Spider Web"&&M.FrozenBind!="Syrup"||M.doingG||M.Chidorion||M.Rasenganon||M.LeftHandSheathe||M.RightHandSheathe)
					return
				src.Uses+=1
				src.TurnedOn=1
				M.FlutePlaying()
		Play_Harp
			icon_state="Play Harp"
			Deactivate(mob/M)
				M.HarpPlaying()
				src.TurnedOn=0
			Activate(mob/M)
				if(M.icon_state=="swimming"||M.icon_state=="Controlling"||M.SoundSpinningKick||M.knockedout||M.buyou||M.Mogu||M.FuuinjutsuHandseal||M.CastingGenjutsu||M.Status=="Asleep"||M.intank||M.Guarding||M.DoingHandseals||M.doingG||M.inso||M.Kaiten||M.sphere||M.ingat||M.firing||M.FrozenBind!=""&&M.FrozenBind!="Spider Web"&&M.FrozenBind!="Syrup"||M.doingG||M.Chidorion||M.Rasenganon||M.LeftHandSheathe||M.RightHandSheathe)
					return
				src.Uses+=1
				src.TurnedOn=1
				M.HarpPlaying()