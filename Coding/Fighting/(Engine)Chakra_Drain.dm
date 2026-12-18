mob/proc/ChakraDrain(TheAmountDrained)
//	if(!src.BeingFuuinjutsuControlled)
//		TheAmountDrained=TheAmountDrained
	TheAmountDrained=TheAmountDrained/(src.Control*2)/2
	src.Chakra-=(TheAmountDrained/((1+src.Chakra_Preservation)/2))

mob/proc/StaminaDrain(Number=1)
	if(src.calories>0)
		var/Physique=src.Max_Physique
		Physique=Physique/10
		var/CalorieLost=Number/10
		CalorieLost-=Physique
		if(CalorieLost<1)
			CalorieLost=1
		if(!src.Calorie_Drain)
			src.calories-=CalorieLost/10
		else
			src.calories-=CalorieLost/15
		if(src.calories<0)
			src.calories=0
	else
		var/StaminaLost=Number*1.5-src.Max_Physique
		if(StaminaLost<10)
			StaminaLost=10
		src.Stamina-=StaminaLost