/*
There are currently over 500+ passives, AKA, too much to count by August 21st, 2012.

~~ Starting Genjutsu Skills so they can be learned on August 22nd, 2012.



Glitches:
1 - This one is a pretty big one, it's about Shopping. When you try to buy an item
you already have, it'll go through all of your items and it's supposed to increase
the amount of that item after finding it. But instead of doing that, it finds
any item related to it and just increass all items in your inventory. It's kinda gay.

For example.

If you throw a Shuriken with an empty inventory Throwing, it'll be like, "OH YU GOT NO SHURIKENS."
So you'll get a Shuriken. Afterwards when you try to buy a Kunai, since they're
both the same pathway of obj/Inventory/Throwing_Weapons or something like that, it'll
just increase the Shuriken. I dunno how to make it SPECIFICALLY look for obj/Inventory/Thro-
wing_Weapons/Kunai. Well, I do, but I dunno how to...Look at the code and you'll see
exactly what I mean and what I was trying to do. The buying system is in "00_Items.dm".
This is only a problem with items bought in bulks.






2 - Saving/Loading world variables don't seem to work. I'm not sure if this was ever tested
with the Village savefiles, nor did I test the village savefiles but at least for the
Day/Night/Date system, it's not working. Not sure if you'd wanna take a look at it. Once
again, I'm laz. Though I did do some research on BYOND, I am doing everything correctly,
and I think the file is saving, I think it's just not loading/



*/