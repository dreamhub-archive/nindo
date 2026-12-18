obj/Slots
	Skillcards
		Cold_Touch
			icon_state="Cold Touch"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(30,M)
				M.Cold_Touch(0)
		Shocking_Cold
			icon_state="Shocking Cold"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(100,M)
				M.Cold_Touch(1)
		Freezing_Touch
			icon_state="Freezing Touch"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M)
				M.Cold_Touch(2)


		Snowball
			icon_state="Snowball"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(10,M)
				M.Snowball()
		Giant_Snowball
			icon_state="Giant Snowball"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(10,M)
				M.Giant_Snowball()


		Ice_Shard
			icon_state="Ice Shard"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(110,M)
				M.Ice_Shard()
		Ice_Splinter
			icon_state="Ice Splinter"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(250,M)
				M.Ice_Shard(1)

		Ice_Field
			icon_state="Ice Field"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M)
				M.Ice_Field()
		Sharp_Ice_Field
			icon_state="Sharp Ice Field"
			Activate(mob/M)
				src.Uses+=1
				src.DelayIt(300,M)
				M.Sharp_Ice_Field()

		Left_Ice_Sword
			icon_state="Left Ice Sword"
			Deactivate(mob/M)
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Ice_Sword("Left")
		Right_Ice_Sword
			icon_state="Right Ice Sword"
			Deactivate(mob/M)
				src.TurnedOn=0
				src.DelayIt(100,M)
			Activate(mob/M)
				src.Uses+=1
				src.TurnedOn=1
				M.Ice_Sword("Right")
