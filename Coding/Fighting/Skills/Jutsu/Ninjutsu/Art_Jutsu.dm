mob/proc/Create_Clay(Creating="",Cost=1)
	var/HaveSome=0
	for(var/obj/Inventory/Items/Ninja_Items/Clay/A in src.Items)
		if((A.Amount-Cost)>(-1))
			A.Amount--
			HaveSome=1
	if(!HaveSome)
		usr<<"You don't have any Clay to craft!";return

	usr<<"You craft a [Creating] made out of Clay!"
	if(Creating=="Bird")
		var/FoundThem=0
		for(var/obj/Inventory/Throwable_Weapons/Clay/Clay_Bird/xxA in src.ThrowableWeapons)
			xxA.Amount++;FoundThem=1;xxA.Update()
		if(!FoundThem)
			var/obj/Inventory/Throwable_Weapons/Clay/Clay_Bird/A=new();A.Amount=1
			A.MerchantOwner=null;A.MerchantHasIt=0;usr.ThrowableWeapons+=A

	if(Creating=="Spider")
		var/FoundThem=0
		for(var/obj/Inventory/Throwable_Weapons/Clay/Clay_Spider/xxA in src.ThrowableWeapons)
			xxA.Amount++;FoundThem=1;xxA.Update()
		if(!FoundThem)
			var/obj/Inventory/Throwable_Weapons/Clay/Clay_Spider/A=new();A.Amount=1
			A.MerchantOwner=null;A.MerchantHasIt=0;usr.ThrowableWeapons+=A

mob/proc/Create_Paper(Creating="",Cost=1)
	var/HaveSome=0
	for(var/obj/Inventory/Items/Ninja_Items/Paper/A in src.Items)
		if((A.Amount-Cost)>(-1))
			A.Amount--
			HaveSome=1
	if(!HaveSome)
		usr<<"You don't have any Paper to craft!";return

	usr<<"You fold Paper into a Origami [Creating]!"
	if(Creating=="Bird")
		var/FoundThem=0
		for(var/obj/Inventory/Throwable_Weapons/Paper/Origami_Bird/xxA in src.ThrowableWeapons)
			xxA.Amount++;FoundThem=1;xxA.Update()
		if(!FoundThem)
			var/obj/Inventory/Throwable_Weapons/Paper/Origami_Bird/A=new();A.Amount=1
			A.MerchantOwner=null;A.MerchantHasIt=0;usr.ThrowableWeapons+=A

	if(Creating=="Spider")
		var/FoundThem=0
		for(var/obj/Inventory/Throwable_Weapons/Paper/Origami_Spider/xxA in src.ThrowableWeapons)
			xxA.Amount++;FoundThem=1;xxA.Update()
		if(!FoundThem)
			var/obj/Inventory/Throwable_Weapons/Paper/Origami_Spider/A=new();A.Amount=1
			A.MerchantOwner=null;A.MerchantHasIt=0;usr.ThrowableWeapons+=A

mob/proc/Revert_To_Clay()
	usr<<"Not in yet."