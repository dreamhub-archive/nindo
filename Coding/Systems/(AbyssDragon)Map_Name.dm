/*MapName v1.2
  written by AbyssDragon (abyssdragon@molotov.nu)
  http://www.molotov.nu

  Feel free to modify/improve/destroy/steal/use any of this code however you see fit.
  A thanks or mention in your project would be nice, but neither are required.
*/
var/map_names[] = list()  	//Global list to hold map_names, so we don't have to search the world.

obj/map_name
	icon = 'Interact.dmi'
	icon_state="MapName"	//This is so you can see the map_name in the mapper
	invisibility = 101		//Set to maximum invisibility, so it cannot be seen in game
	New(loc, set_tag)
		tag = set_tag
		spawn(1)
			map_names += src
		return ..(loc)
	Del()
		map_names -= src
		return ..()

proc/map_Locate(x, y, z_name)	//Upgraded locate() that lets you specify a map_name instead of a z level   ie. Locate(5,9,"forest")
	if(istext(z_name))//Uses a name
		var/obj/map_name/O = locate(z_name) in map_names
		if(O)
			return locate(x, y, O.z)
		else
			return null
	else	//Uses old-style number
		return locate(x, y, z_name)

proc/map_zname(num)		//Returns the name of the z level num
	for(var/obj/map_name/O in map_names)
		if(O.z == num)
			return O.name
	return null		//This z level is not named!