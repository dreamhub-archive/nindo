obj/Inventory
	Items
		Ancient_Texts
			icon_state="Texts"
			var
				Ability=""
				Passive=""
			Click()
				usr<<"The Ancient Text reacted to your Chakra!"
				usr<<"[src.Ability] was added to your Potential Passives!"

				usr.PPasives_Add("[src.Passive]")

				usr<<"The text burned to ashes."
				del(src)

