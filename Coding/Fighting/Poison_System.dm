
//Types of Poisons and what they do.
/*
With this system, Poisons can be stacked ontop of each other in one's body.

When applying a poison, it can also raise a certain other poison's stats or lower. For example,
you can apply a Poison to the enemy that destroys their Health by 10 for each second and then apply
a poison that adds onto it to make it take away 5 stamina, but the poison also takes away health damage
by 2. This way people can make deadly poison combinations.*/


mob/var
	PoisonResistance=0//The Poisons Resistance in itself to being healed. As poisons are stacked, the poisons resistance levels up.
	PoisonTime=10//How long the Poison will last.
	PoisonTimer=60//How long the poison will wait before casting again.
	PoisonHealthDamage=0//If the poison hits Vitality, and how.
	PoisonStaminaDamage=0//If the poisons hits Stamina, and how.
	PoisonChakraDamage=0//If the Poison hits the Chakra System.
	PoisonChakraRDamage=0//If the person hits the Chakra Resevoir System.
	PoisonBonesDamage=0//If the poison hits the Bones of the enemy.
	PoisonOrgansDamage=0//Poison hits Organs.
	PoisonBloodDamage=0//Poison hits Blood. Very rare, along with Bones.
	Paralyzing_Stun=0//How much it Stuns, every PoisonTimer.
	Death_Poison=0//If the Poison is lethal, it'll force them to struggle off of the last poisoner.
	Poisoner=""

mob/proc/Poisoning()
	if(src.Vitality>0)
		src.Vitality-=src.PoisonHealthDamage
	if(src.Stamina>0)
		src.Stamina-=src.PoisonStaminaDamage
	src.Chakra-=src.PoisonChakraDamage
	if(src.ChakraResevoir>0)
		src.ChakraResevoir-=src.PoisonChakraRDamage
	if(src.Bone>0)
		src.Bone-=src.PoisonBonesDamage
	if(src.Organ>0)
		src.Organ-=src.PoisonOrgansDamage
	if(src.Blood>0)
		src.Blood-=src.PoisonBloodDamage
	if(src.Paralyzing_Stun)
		src.Stun+=src.Paralyzing_Stun
	if(src.Death_Poison)
		if(src.Poisoner)
			var/mob/M=src.Poisoner
			src.Death(M)
	PoisonTime--
	if(PoisonTime<=0)
		src.RemoveAllPoisonVars()
		src.PoisonTime=0
	sleep(PoisonTimer+1)
	src.Poisoning()
mob/proc
	PoisonAdd(mob/M,Resistance=0,Time=0,Timer=0,Health=0,Stamina=0,Chakra=0,ChakraR=0,Bones=0,Organs=0,Bloods=0,Stun=0,DeathPoison=0)
		src.PoisonResistance+=Resistance
		src.PoisonTime+=Time
		src.PoisonTimer+=Timer

		src.PoisonHealthDamage+=Health
		src.PoisonStaminaDamage+=Stamina
		src.PoisonChakraDamage+=Chakra
		src.PoisonChakraRDamage+=ChakraR

		src.PoisonBonesDamage+=Bones
		src.PoisonOrgansDamage+=Organs
		src.PoisonBloodDamage+=Bloods

		src.Paralyzing_Stun+=Stun
		src.Death_Poison+=DeathPoison

		src.Poisoner="[M]"


mob/proc/RemoveAllPoisonVars()//When you respawn, everything is fixed.
	PoisonResistance=0;PoisonTime=0
	PoisonTimer=60;PoisonHealthDamage=0
	PoisonStaminaDamage=0;PoisonChakraDamage=0
	PoisonChakraRDamage=0;PoisonBonesDamage=0
	PoisonOrgansDamage=0;PoisonBloodDamage=0
	Paralyzing_Stun=0;Death_Poison=0;Poisoner=""