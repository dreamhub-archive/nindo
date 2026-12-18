mob/var/tmp
	Rasenganon=0
	RasenganCharge=0
	RasenganD=0
	RasenganType=0

/*Rasengan:
Chargeable move designed to destroy an opponent from spiraling damage.
*/
mob/proc/Rasengan()
	if(src.intank|src.Kaiten|src.sphere|src.inso|src.firing|src.Rasenganon)
		return
	else
		src<<"Hold down Z to charge your Rasengan!";src.RasenganCharge=1;src.Rasenganon=1;src.RasenganType=0
		var/A='Icons/Jutsu/Rasengan.dmi';src.overlays-=A;src.overlays+=A;flick("Power",A)
		while(src.Rasenganon)
			src.SoundEngine('SFX/RasCharge.wav',100)
			if(!src.RasenganCharge)
				src.RasenganD-=(10-src.Rasengan_Charge_Control)
				for(var/obj/Jutsu/Elemental/Suiton/Kiriame/S2 in src.loc)
					src.RasenganD=0
				if(src.RasenganD<=0)
					src.overlays-='Icons/Jutsu/Rasengan.dmi';src<<"Your Rasengan ran out of energy!";src.Rasenganon=0
			sleep(8)
/*Giant Rasengan:
Increases the size of the current Rasengan causing it to do massive damage.
*/
mob/proc/Giant_Rasengan()
	if(src.intank|src.Kaiten|src.sphere|src.inso|src.firing)
		return
	else
		if(src.Rasenganon&&!src.RasenganCharge)
			src.ChakraDrain(20000);src<<"The size of your Rasengan doubles in size!";src.RasenganType+=0.5;src.RasenganD=src.RasenganD*2
