mob/NPC
	Hair_Merchants
		Hair_Stylers
			New()
				src.Generate_Random_Body()
				..()
			Barber
				verb/Command()
					set src in oview(1)
					set name="Command"
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					usr.alreadytalkingtohim=1
					var/msg="Hello I cut hair for 100 Ryo!"
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
					switch(input(usr,"Would you like a hair cut?") in list("Yes","No"))
						if("Yes")
							if(usr.Ryo<100)
								msg="Sorry, you don't seem to have enough money."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								usr.alreadytalkingtohim=0;return
							usr.Ryo-=100
							switch(input(usr,"What would you like to cut?","Hair Cut") in list("Top","Bangs","Back","All","Cancel"))
								if("Top")
									usr.Set_Hairstyle("Top",null)
									msg="There you go, nice and fresh!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								if("Bangs")
									usr.Set_Hairstyle("Bangs",null)
									msg="There you go, nice and fresh!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								if("Back")
									usr.Set_Hairstyle("Back",null)
									msg="There you go, nice and fresh!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								if("All")
									usr.Set_Hairstyle("Top",null)
									usr.Set_Hairstyle("Back",null)
									usr.Set_Hairstyle("Bangs",null)
									usr.Set_Hairstyle("Base",null)
									msg="There you go, nice and fresh!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								else
									usr.Ryo+=100
					usr.alreadytalkingtohim=0
				Leaf_Village
					Village="Leaf"
					Leaf_Village_Barber
						name="Leaf Village Barber(NPC)"
				Rain_Village
					Village="Rain"
					Rain_Village_Barber
						name="Rain Village Barber(NPC)"
				Rock_Village
					Village="Rock"
					Rock_Village_Barber
						name="Rock Village Barber(NPC)"
				Sound_Village
					Village="Rock"
					Sound_Village_Barber
						name="Sound Village Barber(NPC)"
			Hair_Dyer
				verb/Command()
					set src in oview(1)
					set name="Command"
					set hidden=1
					if(usr.alreadytalkingtohim)
						return
					usr.alreadytalkingtohim=1
					var/msg="Hello, I provide Hair Dye in case you might want to change your hair color, or even do highlights! Whatever interests you!"
					usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"

					switch(input(usr,"Would you like to dye your hair/parts of your hair? You can only add color to your hair, you can not remove it using hair dye. Anything I can do for you will cost 100 Ryo.","But does it blend?") in list("Yes","No","Remove Hair Dye"))
						if("Yes")
							if(usr.Ryo<100)
								msg="Sorry, you don't seem to have enough money."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								usr.alreadytalkingtohim=0;return
							usr.Ryo-=100
							var/Choice=""
							switch(input(usr,"What would you like to dye?","Hair Parts") in list("Top","Bangs","Back","Roots","All","Cancel"))
								if("Top")
									Choice="Top"

									if(usr.HairTop==null)
										usr<<"You don't have any hair there...";usr.Ryo+=100;usr.alreadytalkingtohim=0;return
									usr.dir=SOUTH
								if("Bangs")
									Choice="Bangs"
									if(usr.HairBangs==null)
										usr<<"You don't have any hair there...";usr.Ryo+=100;usr.alreadytalkingtohim=0;return
									usr.dir=SOUTH
								if("Roots")
									Choice="Roots"
									if(usr.HairBase==null)
										usr<<"You don't have any hair there...";usr.Ryo+=100;usr.alreadytalkingtohim=0;return
									usr.dir=SOUTH
								if("All")
									Choice="All"
									usr.dir=SOUTH
								if("Back")
									Choice="Back"
									if(usr.HairBack==null)
										usr<<"You don't have any hair there...";usr.Ryo+=100;usr.alreadytalkingtohim=0;return
									usr.dir=NORTH
								if("Cancel")
									usr.Ryo+=100
									usr.alreadytalkingtohim=0;return
							if(Choice!="")
								var/R = input(usr,"How much Red Dye would you like to use?",) as num
								if(R>200)
									R=200
								if(R<0)
									R=0
								var/G = input(usr,"How much Green Dye would you like to use?",) as num
								if(G>200)
									G=200
								if(G<0)
									G=0
								var/B = input(usr,"How much Blue Dye would you like to use?",) as num
								if(B>200)
									B=200
								if(B<0)
									B=0

								if(Choice=="Top"||Choice=="All")
									usr.HairTopR+=R;usr.HairTopG+=G;usr.HairTopB+=B
									usr.Set_Hairstyle("Top",usr.HairTopTextString)
								if(Choice=="Bangs"||Choice=="All")
									usr.HairBangsR+=R;usr.HairBangsG+=G;usr.HairBangsB+=B
									usr.Set_Hairstyle("Bangs",usr.HairBangsTextString)
								if(Choice=="Back"||Choice=="All")
									usr.HairBackR+=R;usr.HairBackG+=G;usr.HairBackB+=B
									usr.Set_Hairstyle("Back",usr.HairBackTextString)
								if(Choice=="Roots"||Choice=="All")
									usr.HairBaseR+=R;usr.HairBaseG+=G;usr.HairBaseB+=B
									usr.Set_Hairstyle("Base",usr.HairBaseTextString)
						if("Remove Hair Dye")
							if(usr.Ryo<100)
								msg="Sorry, you don't seem to have enough money."
								usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
								usr.alreadytalkingtohim=0;return
							usr.Ryo-=100
							switch(input(usr,"What parts would you like to wash the hair dye out of?","Remove Hair Dye") in list("Top","Bangs","Back","Roots","All","Cancel"))

								if("Cancel")
									usr.Ryo+=100
									usr.alreadytalkingtohim=0;return
								if("Top")

									if(usr.HairTop==null)
										usr<<"You don't have any hair there...";usr.Ryo+=100;usr.alreadytalkingtohim=0;return
									msg="And there you have it, it should be as good as new!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
									usr.HairTopR=usr.BHairTopR;usr.HairTopG=usr.BHairTopG;usr.HairTopB=usr.BHairTopB
									usr.Set_Hairstyle("Top",usr.HairTopTextString)
									usr.alreadytalkingtohim=0;return
								if("Back")
									if(usr.HairBack==null)
										usr<<"You don't have any hair there...";usr.Ryo+=100;usr.alreadytalkingtohim=0;return
									msg="And there you have it, it should be as good as new!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
									usr.HairBackR=usr.BHairBackR;usr.HairBackG=usr.BHairBackG;usr.HairBackB=usr.BHairBackB
									usr.Set_Hairstyle("Back",usr.HairBackTextString)
									usr.alreadytalkingtohim=0;return
								if("Bangs")
									if(usr.HairBangs==null)
										usr<<"You don't have any hair there...";usr.Ryo+=100;usr.alreadytalkingtohim=0;return
									msg="And there you have it, it should be as good as new!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
									usr.HairBangsR=usr.BHairBangsR;usr.HairBangsG=usr.BHairBangsG;usr.HairBangsB=usr.BHairBangsB
									usr.Set_Hairstyle("Bangs",usr.HairBangsTextString)
									usr.alreadytalkingtohim=0;return
								if("Roots")
									if(usr.HairBase==null)
										usr<<"You don't have any hair there...";usr.Ryo+=100;usr.alreadytalkingtohim=0;return
									msg="And there you have it, it should be as good as new!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
									usr.HairBaseR=usr.BHairBaseR;usr.HairBaseG=usr.BHairBaseG;usr.HairBaseB=usr.BHairBaseB
									usr.Set_Hairstyle("Base",usr.HairBaseTextString)
									usr.alreadytalkingtohim=0;return
								if("All")
									msg="And there you have it, it should be as good as new!"
									usr<<"<font face=trebuchet MS><b><font color=red>[src]<font color=white> Says: [msg]</font></b>"
									usr.HairBangsR=usr.BHairBangsR;usr.HairBangsG=usr.BHairBangsG;usr.HairBangsB=usr.BHairBangsB
									usr.HairBaseR=usr.BHairBaseR;usr.HairBaseG=usr.BHairBaseG;usr.HairBaseB=usr.BHairBaseB
									usr.HairBackR=usr.BHairBackR;usr.HairBackG=usr.BHairBackG;usr.HairBackB=usr.BHairBackB
									usr.HairTopR=usr.BHairTopR;usr.HairTopG=usr.BHairTopG;usr.HairTopB=usr.BHairTopB

									usr.Set_Hairstyle("Base",usr.HairBaseTextString)
									usr.Set_Hairstyle("Top",usr.HairTopTextString)
									usr.Set_Hairstyle("Back",usr.HairBackTextString)
									usr.Set_Hairstyle("Bangs",usr.HairBangsTextString)

									usr.alreadytalkingtohim=0;return





					usr.alreadytalkingtohim=0
				Leaf_Village
					Village="Leaf"
					Leaf_Village_Hair_Dye_Stylist
						name="Leaf Village Hair Dye Stylist(NPC)"
				Rain_Village
					Village="Rain"
					Rain_Village_Hair_Dye_Stylist
						name="Rain Village Hair Dye Stylist(NPC)"
				Rock_Village
					Village="Rock"
					Rock_Village_Hair_Dye_Stylist
						name="Rock Village Hair Dye Stylist(NPC)"
				Sound_Village
					Village="Rock"
					Sound_Village_Hair_Dye_Stylist
						name="Sound Village Hair Dye Stylist(NPC)"
