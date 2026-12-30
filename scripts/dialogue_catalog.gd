extends RefCounted

## Centralizes short, state-aware conversations without owning game state.
static func get_dialogue(npc_id: String, already_met: bool, photo_stage: int, visited: Dictionary) -> Dictionary:
	var speaker := ""
	var lines: Array[String] = []
	var choice_available := false
	match npc_id:
		"barista":
			speaker = "IL BARISTA"
			if already_met and visited.has("archive_ending_choice"):
				match str(visited.get("archive_ending_choice", "")):
					"shared":
						lines = ["Il barista indica la bacheca. «Ci sono soltanto le immagini autorizzate o non identificative. La gente si ferma a guardare, e hai lasciato anche gli appunti: così nessuno deve indovinare il resto»."]
					"returned":
						lines = ["Il barista asciuga un bicchiere. «Le buste le hai preparate solo dove c’era un destinatario attendibile. Le altre restano qui: meglio così che mandare una fotografia alla persona sbagliata»."]
					"preserved":
						lines = ["Il barista guarda la porta della camera oscura. «Le scatole sono ancora lì, ma almeno adesso sai cosa contengono. Non tutto deve stare in vetrina»."]
			elif already_met:
				lines = ["Il barista posa il bicchiere sul banco. «Se trovi altre fotografie, non avere fretta di decidere cosa raccontano»."]
			else:
				lines = [
					"«Le fotografie? Qui tutti ne hanno una scatola. Ma quasi nessuno torna a prenderle».",
					"«Una volta la stazione si riempiva ogni sera. Non per i treni: per chi aspettava».",
					"«C'era una corsa delle 18:10. La gente arrivava in anticipo, anche quando sapeva che avrebbe aspettato a lungo»."
				]
		"station_clerk":
			speaker = "MARTA"
			if already_met and visited.has("archive_ending_choice"):
				match str(visited.get("archive_ending_choice", "")):
					"shared":
						lines = ["Marta ha visto la selezione sulla bacheca. «Hai lasciato soltanto immagini autorizzate o non identificative. E hai scritto quello che non sai: è raro trovare una didascalia che non pretenda di chiudere una storia»."]
					"returned":
						lines = ["Marta osserva le buste rimaste sul tavolo. «Hai preparato le buste soltanto per le immagini con un destinatario sostenuto da elementi attendibili. Per le altre non hai inventato un nome. I registri dovrebbero imparare da te»."]
					"preserved":
						lines = ["Marta sfiora il bordo di una scatola. «Custodire non vuol dire dimenticare. Vuol dire anche sapere quando non si ha il diritto di completare una frase»."]
			elif already_met and visited.has("house_memory") and not visited.has("station_clerk_memory"):
				# Deliver the one-time house testimony before later episode reactions.
				# Otherwise the archive could record a memory the player never heard.
				lines = [
					"Marta rilegge la ricevuta. «Lidia non aspettava quella corriera. Aspettava qualcuno che arrivasse da quella parte».",
					"«Quella sera aveva comprato due panini, non uno. È un dettaglio sciocco, ma è quello che mi è rimasto».",
					"«Non so chi sia arrivato. Il registro segna soltanto che la sala d'attesa è rimasta aperta fino a tardi»."
				]
			elif already_met and int(visited.get("river_reflection_stage", 0)) >= 2:
				lines = [
					"Marta osserva le due ombre riflesse. «Nei registri non c'è il fiume. Non saprei nemmeno da quale parte cominciare a cercare».",
					"«Se erano in due, forse uno aspettava l'altro. Ma non posso scriverlo in un registro come se l'avessi visto»."
				]
			elif already_met and int(visited.get("cinema_reel_stage", 0)) >= 2:
				lines = [
					"Marta cerca una riga nel registro. «Quel pacco non compare. Non era una spedizione, o nessuno lo ha mai preso in carico».",
					"«Non so se fosse stato lasciato per chi doveva arrivare o per chi stava per partire».",
					"«I registri non segnano le intenzioni. A volte nemmeno i nomi»."
				]
			elif already_met:
				lines = ["Marta sistema una pila di vecchi orari. «Le tabelle erano precise. Le attese, molto meno»."]
			else:
				lines = [
					"«Mi chiamo Marta. Per trent'anni ho tenuto aperta questa biglietteria».",
					"«La corsa delle 18:10 compariva sul tabellone anche nelle sere in cui non arrivava nessun autobus».",
					"«Io annotavo soltanto quello che vedevo. Non sempre bastava a capire chi stesse aspettando»."
				]
		"photographer":
			speaker = "LA FOTOGRAFA"
			if already_met and visited.has("archive_ending_choice"):
				match str(visited.get("archive_ending_choice", "")):
					"shared":
						lines = ["La fotografa osserva la bacheca. «Hai condiviso soltanto una selezione autorizzata o non identificativa, con provenienza e limiti espliciti. Non hai consegnato a nessuno il diritto di completare le storie al posto degli altri»."]
					"returned":
						lines = ["La fotografa sistema una busta. «Hai preparato le buste per le immagini con un destinatario attendibile. È diverso dal decidere al posto delle persone»."]
					"preserved":
						lines = ["La fotografa guarda le scatole chiuse. «Hai scelto di custodirle. Non è una risposta per sempre, ma per adesso può bastare»."]
			elif already_met and photo_stage >= 3 and not visited.has("photographer_choice"):
				choice_available = true
				lines = [
					"La fotografa guarda la stampa che hai sviluppato. «Hai deciso cosa farne?».",
					"«Non devi mostrarmela per forza. Ma se lo fai, potrei riconoscere qualcosa che a te è sfuggito»."
				]
			elif already_met and int(visited.get("river_reflection_stage", 0)) >= 2:
				lines = ["La fotografa inclina la lastra verso la luce. «Due ombre non sono due identità. E un riflesso non ci dice se qualcuno stesse arrivando o andando via»."]
			elif already_met and int(visited.get("cinema_reel_stage", 0)) >= 2:
				lines = ["La fotografa guarda il fotogramma bruciato. «Non è un vuoto da riempire. È il limite di quello che la pellicola ci ha restituito»."]
			elif already_met:
				lines = ["La fotografa segue con lo sguardo la corrente. «Non confondere quello che ricordi con quello che hai visto»."]
			elif photo_stage >= 3:
				lines = [
					"«Hai sviluppato quella fotografia. La bicicletta è nitida, la persona no».",
					"«Forse chi ha scattato voleva ricordare qualcuno. O forse voleva lasciare fuori qualcuno».",
					"«Se vai alla stazione, guarda la riga delle 18:10. Non fermarti al tabellone»."
				]
			else:
				lines = [
					"«A volte la cosa importante non è quello che entra nell'inquadratura, ma quello che resta appena fuori».",
					"«Quando avrai una fotografia tra le mani, prova a guardare anche i bordi»."
				]
		_:
			speaker = "ABITANTE"
			lines = ["La persona ti saluta con un cenno. Per ora non ha altro da aggiungere."]
	return {
		"speaker": speaker,
		"lines": lines,
		"choice_available": choice_available
	}
