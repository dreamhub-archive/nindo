client
	show_popup_menus=0
	perspective=MOB_PERSPECTIVE|EDGE_PERSPECTIVE
var
	AlphaTesting=2
	worldC=1
	OOCEnabled=0
	list/TesterList=list("")
world
	New()
		LeafWinningNumber=rand(0,999999)
		RockWinningNumber=rand(0,999999)
		SoundWinningNumber=rand(0,999999)
		RainWinningNumber=rand(0,999999)
		if(AlphaTesting)
			OOCEnabled=1
			CreateTesterList()
		..()
		LoadVillageStuff()
		LoadDay()
		world.CreateVoiceList()
		spawn()
			Change_Weather()
		ChangeTimeOfDay()

#define DEBUG


var
	list/DebugKeys=list("Riku 123q","DemonicK","CobraT1337","Linkred123")


world/proc
	CreateTesterList()
		TesterList+=""
		TesterList+="Connerchris112"
		TesterList+="Solstice of Summer"
		TesterList+="Genatrex";TesterList+="Salbei Amaedus"
		TesterList+="Kowala"
		TesterList+="Iceman3";TesterList+="Iceman30"
		TesterList+="SaltySwirl";TesterList+="TheAlmightyBox"
		TesterList+="Proski Broski"
		TesterList+="TheOneWhoNeverLies"
		TesterList+="The Jefferson"
		TesterList+="Kyubikid13"
		TesterList+="KnightRegel"
		TesterList+="DragonZ22";TesterList+="Sugjavier"
		TesterList+="Mouchy"
		TesterList+="RageFury33"
		TesterList+="SilvaKing"
		TesterList+="CobraT1337"
		TesterList+="DemonicK"

mob/proc
	Alpha_Testing_Message()
		if(AlphaTesting)
			if(src.key in TesterList)
				usr<<"<b>Controls:</br> \
				Q/S - Sheathe/Unsheathe Left/Right Weapon \
				A/S - Left/Right Hand Attack, Ctrl+A/S - Throw Left/Right Hand Throwing Weapon </br> \
				D - Kick, X - Guard, Z - Charge, X+Z - Power Charge </br> \
				DblTap Directional Keys - Run \
				I - Check Inventory, O - Check Jutsu, P - Check Passives \
				Shift+Click to set Skillcards"
				if(src.key in DebugKeys)
					src.verbs+=typesof(/mob/Debug/verb)

			else
				if(AlphaTesting==1)
					src<<"You don't seem to be a Tester. Sorry. If you are a tester post your key(s) in this topic: http://s8.zetaboards.com/NarutoFinalFight/topic/8386777/1/ Thank you! :)"
					del(src)

