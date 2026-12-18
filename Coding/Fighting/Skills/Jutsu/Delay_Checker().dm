mob/proc/CanIPerformJutsu(WhatsBeingUsed="")
	var/CanIPerformJutsu=1
	if(src.PlayMusicMode!=""||src.icon_state=="Katon"||src.icon_state=="swimming"||src.icon_state=="Controlling"||src.SoundSpinningKick||src.knockedout||src.buyou||src.Mogu||src.FuuinjutsuHandseal||src.CastingGenjutsu||src.Status=="Asleep"||src.intank||src.Guarding||src.DoingHandseals||src.doingG||src.inso||src.Kaiten||src.sphere||src.ingat||src.firing||src.FrozenBind!=""&&src.FrozenBind!="Spider Web"&&src.FrozenBind!="Syrup"||src.doingG||src.Chidorion||src.Rasenganon)
		CanIPerformJutsu=0

	return CanIPerformJutsu