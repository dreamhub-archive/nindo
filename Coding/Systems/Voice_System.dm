var/list/MaleVoiceList=list("")
var/list/FemaleVoiceList=list("")

world/proc/CreateVoiceList()
	MaleVoiceList+="Rigid Voice";MaleVoiceList+="Motivated Voice"
	MaleVoiceList+="Intelligent Voice";MaleVoiceList+="Avenger Voice"
	MaleVoiceList+="Aggrivated Voice";MaleVoiceList+="Depressed Voice"
	MaleVoiceList+="Weird Voice";MaleVoiceList+="Strong Voice"
	MaleVoiceList+="Courageous Voice";MaleVoiceList="Noble Voice"
	MaleVoiceList="Innocent Voice";MaleVoiceList="Brave Voice"
	MaleVoiceList="Son Voice"//;MaleVoiceList="Spirited Voice"
	MaleVoiceList+="Mute"


	FemaleVoiceList+="Cheery Voice";FemaleVoiceList+="Serious Voice"
	FemaleVoiceList+="Mature Voice";FemaleVoiceList+="Tough Voice"
	FemaleVoiceList+="Shy Voice"
	FemaleVoiceList+="Mute"


/*
Voice: Pretty easy. Just use it like:
src.Voice("Attack") or src.Voice("Hurt")
*/
mob/proc/Voice(Sequence)
	if(src.Voice=="Mute")
		return
	if(Sequence=="Attack")
		var/X=rand(1,6)
		if(src.Voice=="Rigid Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Attack6.wav',src)}

		if(src.Voice=="Son Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Attack6.wav',src)}

		if(src.Voice=="Innocent Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Attack6.wav',src)}

		if(src.Voice=="Brave Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Attack6.wav',src)}


		if(src.Voice=="Noble Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Attack6.wav',src)}

		if(src.Voice=="Courageous Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Attack6.wav',src)}
		if(src.Voice=="Weird Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Attack6.wav',src)}
		if(src.Voice=="Aggrivated Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Attack6.wav',src)}
		if(src.Voice=="Intelligent Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Attack6.wav',src)}
		if(src.Voice=="Motivated Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Attack6.wav',src)}
		if(src.Voice=="Avenger Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Attack6.wav',src)}
		if(src.Voice=="Depressed Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Attack6.wav',src)}
		if(src.Voice=="Strong Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Attack6.wav',src)}


		if(src.Voice=="Cheery Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Attack6.wav',src)}
		if(src.Voice=="Serious Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Attack6.wav',src)}
		if(src.Voice=="Shy Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Attack6.wav',src)}

		if(src.Voice=="Tough Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Attack6.wav',src)}


		if(src.Voice=="Mature Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Attack1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Attack2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Attack3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Attack4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Attack5.wav',src)}
			if(X==6) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Attack6.wav',src)}
	if(Sequence=="Hurt")
		var/X=rand(1,5)
		if(src.Voice=="Rigid Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Ichigo/Hurt5.wav',src)}

		if(src.Voice=="Son Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/GokuJ/Hurt5.wav',src)}

		if(src.Voice=="Brave Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/SoraJ/Hurt5.wav',src)}

		if(src.Voice=="Innocent Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sora/Hurt5.wav',src)}

		if(src.Voice=="Noble Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Byakuya/Hurt5.wav',src)}


		if(src.Voice=="Courageous Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Link/Hurt5.wav',src)}
		if(src.Voice=="Intelligent Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Aizen/Hurt5.wav',src)}
		if(src.Voice=="Weird Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Gin/Hurt5.wav',src)}
		if(src.Voice=="Aggrivated Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hitsugaya/Hurt5.wav',src)}
		if(src.Voice=="Motivated Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Naruto/Hurt5.wav',src)}
		if(src.Voice=="Depressed Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Itachi/Hurt5.wav',src)}
		if(src.Voice=="Avenger Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Sasuke/Hurt5.wav',src)}
		if(src.Voice=="Strong Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Neji/Hurt5.wav',src)}


		if(src.Voice=="Cheery Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Orihime/Hurt5.wav',src)}
		if(src.Voice=="Serious Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Soifon/Hurt5.wav',src)}
		if(src.Voice=="Shy Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Hinata/Hurt5.wav',src)}

		if(src.Voice=="Mature Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Rukia/Hurt5.wav',src)}
		if(src.Voice=="Tough Voice")
			if(X==1) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Hurt1.wav',src)}
			if(X==2) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Hurt2.wav',src)}
			if(X==3) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Hurt3.wav',src)}
			if(X==4) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Hurt4.wav',src)}
			if(X==5) {src.client.sound_system.PlaySound('SFX/PlayerVoices/Yoruichi/Hurt5.wav',src)}
