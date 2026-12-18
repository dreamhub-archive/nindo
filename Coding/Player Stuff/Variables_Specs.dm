mob/var/NP=0

mob/var
	BaseR=100
	BaseG=66
	BaseB=44

	EyeR=83
	EyeG=153
	EyeB=173

	HairBase
	HairBaseTextString
	BHairBaseR
	BHairBaseG
	BHairBaseB
	HairBaseR
	HairBaseG
	HairBaseB

	HairBangs
	HairBangsTextString
	HairBangsR
	HairBangsG
	HairBangsB
	BHairBangsR
	BHairBangsG
	BHairBangsB

	HairTop
	HairTopTextString
	HairTopR
	HairTopG
	HairTopB
	BHairTopR
	BHairTopG
	BHairTopB

	HairBack
	HairBackTextString
	HairBackR
	HairBackG
	HairBackB
	BHairBackR
	BHairBackG
	BHairBackB
mob/var/list/namesknown[0]
mob/var
	Level=1
	EXP=0
	Max_EXP=100

	Vitality=1500
	Max_Vitality=1500

	Chakra=10
	Max_Chakra=10

	Stamina=3000
	Max_Stamina=3000


	tmp/Physique=33
	Max_Physique=33

	tmp/Capacity=33
	Max_Capacity=33

	tmp/Control=33
	Max_Control=33

	ChakraResevoir=6000
	MaxChakraResevoir=6000

	Endurance=100
	MEndurance=100
//Sub-Vitals
//If any of these reach 0, you die.
//Only way to get around these are through passives. For example, Kaguya Clan
//With bone ability, can not be affected by Bone. But this also gives their
//Clan a replenish gauge, because they use up the Bone to create their weapons
//In which they slowly just go back up.

//Ketsueki are more sensitive to blood levels. Incredibly hard to hit any of these.
	Bone=100
	Max_Bone=100
/*
When Bone is lower than 60, your Stamina no longer regenerates.
When Bone is lower than 40, you lose the ability to Run.
When Bone is lower than	25, every step takes away Stamina.
*/
	Blood=100
	Max_Blood=100
/*
The lower your blood the more you'll go into daze state. If Blood reaches lower than
30, your character will be forced to walk.*/

	Organ=100
	Max_Organ=100
/*
Organs do nothing other than fuck everything else up. They can rarely be hit.
But if they're hit, players will be fucked...Basically.
If you hit an Organ, it auto causes damage at controlled random to Bone or Blood.
Mainly Blood.
Causing Organ to reach less than 10, will cause you to slowly lose Blood.
*/

/*
When any Stats reach 0, you're fucked...
I mean like My Little Pony in a jail full of brolic black guys fucked.
Cept Rainbow Dash.
Cause Rainbow Dash is fucking boss.

Anything at 0 won't kill you, but you will fall and everything will start to fall to
0.



Although this may be cheap, there is nothing that can directly affect these things
except for chance. And you can do everything you can to decrease these chances,
such as wearing armor or clothing.
This gives taijutsu some what of a benefit in which it can crush Bones.


This also allows you to create more Jutsu that affect these, that are really really
slow and gives tons of warning so that you have a chance to leave.

The most chance to affect Organs would be Impale based moves.

In reality, Bleeding and Bones are the only thing you have to worry about really.*/

////////////////////
//Ninja Info
////////////////////////////////
	FirstName=""
	SecondName=""
	HandleName=""
	TitleName=""


	MonthBorn
	DateBorn
	YearBorn

	Age=10
	AgeEXP=0
	DeclineAge=80

	hunger=0
	thirst=0

	Gender=""
	Voice="Mute"

	Chakra_Signature=""//10 Digit Code with Random Letters and Numbers so no one should
	//have the same one.
	ChakraColorR=0
	ChakraColorG=0
	ChakraColorB=0

	Village
	VMorale=0//Village Morale
	BeginningVillage
	rank="Academy Student"

	Clan

	blevel
	bounty=0
	Leaf_bounty=0
	Sound_bounty=0
	Rain_bounty=0
	Rock_bounty=0



	Ryo=5000
	goldinbank=0
	calories=1000

	deaths=0
	kills=0

	Yonkami=0

	list/Techniques=list("")

	smission=0
	amission=0
	bmission=0
	cmission=0
	dmission=0
	emission=0


	mangC=""
/////////
	list/Clothing=list("")
	list/Weapons=list("")
	list/ThrowableWeapons=list("")
	list/Items=list("")
	list/Materials=list("")
/////////

	WeaponInLeftHand=""
	WeaponInRightHand=""
	ThrowingWeaponInLeftHand=""
	ThrowingWeaponInRightHand=""