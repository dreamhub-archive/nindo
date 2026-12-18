mob/var/tmp
	Owner//Owner var used for telling the Owner.
	DoingHandseals=0//States you are doing Handseals at the moment

//This is designed for letting the Jutsu Engine known, it'll explain everything happening.
mob/var/tmp/HandsSlipped=0//States whether or not your Hands are slipped.
//When performing a Jutsus, it also uses this variable if there is a reason why you can't use a jutsu.
//This is the very reason you can't use two jutsu at the same time/multi-spam them.
//It's a 2.5 second delay between using jutsu basically.

//More explanation below.
mob/proc/Handseals(HandsealTime,Effect)//The Proc for making Handseals
	if(src.PlayMusicMode!=""||src.icon_state=="swimming"||src.icon_state=="Controlling"||src.icon_state=="Katon"||src.SoundSpinningKick||src.knockedout||src.buyou||src.Mogu||src.FuuinjutsuHandseal||src.CastingGenjutsu||src.Status=="Asleep"||src.intank||src.Guarding||src.DoingHandseals||src.doingG||src.inso||src.Kaiten||src.sphere||src.ingat||src.firing||src.FrozenBind!=""&&src.FrozenBind!="Spider Web"&&src.FrozenBind!="Syrup"||src.doingG||src.Chidorion||src.Rasenganon)
		src.HandsSlipped=1;spawn(25)
			src.HandsSlipped=0
	if(src.Fire_Bending_Stance&&Effect!="Katon"||src.Wind_Bending_Stance&&Effect!="Fuuton"||src.Water_Bending_Stance&&Effect!="Suiton"||src.Earth_Bending_Stance&&Effect!="Doton")
		src.HandsSlipped=1;spawn(25)
			src.HandsSlipped=0
	if(src.LeftHandSheathe||src.RightHandSheathe)
		src<<"Sheathe your Weapon first! You can't make a Handseal like that!"
		src.HandsSlipped=1;spawn(25)
			src.HandsSlipped=0
/*As explained above, this basically says if any of those variables are on the user
will automatically slip their hands. As long as HandsSlipped variable is on, the user
can not perform ANY jutsu requiring handseals at all. This is why all Jutsu that
have handseals have lines like these;
	src.Handseals(1)
	if(src.HandsSlipped) return

It's saying they perform the handseals, then if for any reason their HandsSlipped var
equals 1, they automatically stop the jutsu there.
*/
	if(src.GateIn=="Wound"||src.GateIn=="Limit"||src.GateIn=="View")
		src<<"<b>Your hands slipped! Your muscles are twitching too quickly to form handseals!</b>"
		src.HandsSlipped=1;spawn(25)
			src.HandsSlipped=0
	if(src.HandsSlipped||src.Fire_Bending_Stance&&Effect=="Katon"||src.Wind_Bending_Stance&&Effect=="Fuuton"||src.Earth_Bending_Stance&&Effect=="Doton")
		return
	var/HandsealMastery=src.Handseal_Mastery
	var/HandsealSpeed=src.Handseal_Speed
/*
The progression for handseal based passives below. Nothing too special.
No one has to touch this really, unless the Passive System were to change.
*/
	if(prob((HandsealMastery+1)*25))
//If the probability of their Handseal Mastery+1 x 25. In explanation if:
//I have 3 Handseal Mastery, it adds 1 and multiplies by 25 and that means I have
//100% chance of proper handseals compared to if I had 1.1, then I have 50.4% chance.
//This is how the math is done.
//Basically saying if it's in the probability of this number.
		src.firing=1;src.Frozen=1

		if(HandsealTime<0)//If it's a Negative time...
			HandsealTime=0//Just make it 0.


		spawn(HandsealTime-HandsealSpeed)//It spawns the handseal time.
			src.firing=0;src.Frozen=0//Remember difference between spawn and sleep is
//Sleep stops the whole process while spawn just makes it so you wait.
		src.icon_state="handseals"
		src<< sound('SFX/SEAL1.wav',1,0,1);sleep(HandsealTime-HandsealSpeed);src<<sound(0,0,1);viewers()<<sound('SFX/SEAL2.wav',0,0,1);src.icon_state=""
//Above makes it so that they perform the handseals for the amount of sleep
//time with the SFX and afterwards it turns off the sound with the seal sound.
	else
		src.firing=1;src.HandsSlipped=1;spawn(HandsealTime-HandsealSpeed)
			src.HandsSlipped=0;src.firing=0
		src<<"<b>You perform the seals incorrectly!"
		src.icon_state="";src.firing=0
		//Lol this part just says if it fails. It's an Else directly toward the if.

/*How to use the Handseal Proc:
When placing it in the jutsu it's simply two lines that you'll use all the time:
	src.Handseals(1-src.HandsealSpeed)
	if(src.HandsSlipped) return

	Unless the time that you do your handseals aren't affected by the passive
	always have -src.HandsealSpeed.

	src.Handseals(X-src.HandsealSpeed) is the number of centiseconds you're
	performing handseals.

	The maximum handseal speed can reach is 30.

	Every number you put in there are the amount of handseals. Houka requires 40
	handseals for example.


	Remember 10 Centiseconds is a second and for realism and gameplay, don't go too
	far with numbers.
*/