mob/var/tmp
	If_Dodging=0
	Dodging=0

mob/proc
	Dodge()
		flick("Jutsu",src)
		src<<"You quickly evade the attack!"
		src.Dodging=0

mob/proc/DodgeCalculation(mob/M,Involvement="Taijutsu")
	if(M.If_Dodging)
		M.Dodging=1