extends Control

const BG := Color("#171a1b")
const PAPER := Color("#e6dfcf")
const MUTED := Color("#aaa394")
const ACCENT := Color("#b68b63")

const PLACES := {
	"darkroom": {
		"title": "La camera oscura",
		"subtitle": "Il luogo in cui le immagini tornano lentamente alla luce.",
		"description": "L'odore dei prodotti fotografici è rimasto nell'aria. Sul tavolo ci sono tre vaschette, un timer fermo e una busta di negativi senza data.",
		"exits": ["square"],
		"actions": [{"id": "negative", "label": "Esamina la busta di negativi"}, {"id": "timer", "label": "Controlla il timer fermo"}, {"id": "expose", "label": "Prepara ed esponi la carta"}, {"id": "develop_photo", "label": "Immergi nel rivelatore"}, {"id": "fix_photo", "label": "Fissa la fotografia"}]
	},
	"square": {
		"title": "La piazza",
		"subtitle": "Il centro del paese, dove tutti sembrano conoscersi.",
		"description": "Il barista sta sistemando i tavolini. Di fronte, l'insegna del vecchio studio fotografico è ancora visibile, anche se la porta è chiusa.",
		"exits": ["darkroom", "station", "house", "cinema"],
		"actions": [{"id": "noticeboard", "label": "Leggi gli annunci sulla bacheca"}, {"id": "bar", "label": "Scambia qualche parola al bar"}]
	},
	"station": {
		"title": "La vecchia stazione",
		"subtitle": "Un posto costruito per aspettare e ripartire.",
		"description": "La sala d'attesa è quasi vuota. Un orologio continua a funzionare, ma è in ritardo di sette minuti. Sul binario c'è una panchina con una targhetta consumata.",
		"exits": ["square", "river"],
		"actions": [{"id": "timetable", "label": "Osserva il tabellone degli orari"}, {"id": "bench", "label": "Esamina la panchina"}]
	},
	"house": {
		"title": "La casa dimenticata",
		"subtitle": "Le stanze conservano abitudini anche quando le persone se ne vanno.",
		"description": "La polvere è spessa, ma qualcuno ha lasciato una finestra socchiusa. Sul mobile dell'ingresso c'è una ciotola con chiavi di cui nessuno ricorda più la serratura.",
		"exits": ["square", "river"],
		"actions": [{"id": "drawer", "label": "Apri il cassetto del mobile"}, {"id": "window", "label": "Guarda fuori dalla finestra"}]
	},
	"river": {
		"title": "Il lungofiume",
		"subtitle": "L'acqua porta via le foglie, ma non sempre i pensieri.",
		"description": "Il fiume scorre lento sotto il ponte. Una figura è seduta sul parapetto, con una macchina fotografica appoggiata accanto.",
		"exits": ["station", "house", "cinema"],
		"actions": [{"id": "photographer", "label": "Avvicinati alla persona sul parapetto"}, {"id": "water", "label": "Osserva ciò che galleggia"}]
	},
	"cinema": {
		"title": "Il vecchio cinema",
		"subtitle": "Le storie finiscono sullo schermo. Quelle vere, un po' meno.",
		"description": "Le poltrone sono coperte da teli. Nella cabina di proiezione, una bobina è rimasta sul tavolo, accanto a una scatola di fotografie.",
		"exits": ["square", "river"],
		"actions": [{"id": "reel", "label": "Esamina la bobina"}, {"id": "seats", "label": "Controlla le ultime file"}]
	}
}

var current_place := "darkroom"
var photo_stage := 0
var discovered: Dictionary = {}
var notes: Array[String] = []
var panel: VBoxContainer
var status_label: Label


func _ready() -> void:
	_load_progress()
	discovered[current_place] = true
	_show_map()


func _load_progress() -> void:
	var config := ConfigFile.new()
	if config.load("user://progress.cfg") != OK:
		return
	var saved_place: String = str(config.get_value("progress", "current_place", "darkroom"))
	if PLACES.has(saved_place):
		current_place = saved_place
	photo_stage = int(config.get_value("progress", "photo_stage", 0))
	var saved_discovered = config.get_value("progress", "discovered", {})
	if saved_discovered is Dictionary:
		discovered = saved_discovered
	var saved_notes = config.get_value("progress", "notes", [])
	if saved_notes is Array:
		notes.clear()
		for note in saved_notes:
			notes.append(str(note))


func _save_progress() -> void:
	var config := ConfigFile.new()
	config.set_value("progress", "current_place", current_place)
	config.set_value("progress", "photo_stage", photo_stage)
	config.set_value("progress", "discovered", discovered)
	config.set_value("progress", "notes", notes)
	config.save("user://progress.cfg")


func _clear() -> void:
	for child in get_children():
		child.queue_free()


func _base() -> void:
	var backdrop_script = preload("res://scripts/environment_backdrop.gd")
	var backdrop := Control.new()
	backdrop.set_script(backdrop_script)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backdrop.set("place_id", current_place)
	add_child(backdrop)
	var shade := ColorRect.new()
	shade.color = Color(0.04, 0.045, 0.05, 0.48)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_bottom", 22)
	add_child(margin)
	var scroll := ScrollContainer.new()
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	margin.add_child(scroll)
	panel = VBoxContainer.new()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.add_theme_constant_override("separation", 12)
	scroll.add_child(panel)


func _label(copy: String, size: int, color: Color = PAPER, align := HORIZONTAL_ALIGNMENT_LEFT) -> Label:
	var item := Label.new()
	item.text = copy
	item.horizontal_alignment = align
	item.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	item.add_theme_font_size_override("font_size", size)
	item.add_theme_color_override("font_color", color)
	panel.add_child(item)
	return item


func _button(copy: String, action: Callable) -> void:
	var item := Button.new()
	item.text = copy
	item.custom_minimum_size = Vector2(0, 48)
	item.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	item.add_theme_font_size_override("font_size", 17)
	item.pressed.connect(action)
	panel.add_child(item)


func _spacer() -> void:
	var gap := Control.new()
	gap.custom_minimum_size.y = 5
	panel.add_child(gap)


func _show_map() -> void:
	_clear()
	_base()
	_label("LA LUCE LATENTE", 32, ACCENT, HORIZONTAL_ALIGNMENT_CENTER)
	_label("Scegli dove andare", 19, PAPER, HORIZONTAL_ALIGNMENT_CENTER)
	_label("IL PAESE", 15, MUTED)
	for place_id in ["darkroom", "square", "station", "house", "river", "cinema"]:
		var place: Dictionary = PLACES[place_id]
		var prefix := "• " if discovered.has(place_id) else ""
		_button(prefix + str(place["title"]), _go_to.bind(place_id))
	_spacer()
	_button("Apri il taccuino  (%d)" % notes.size(), _show_journal)


func _go_to(place_id: String) -> void:
	if not PLACES.has(place_id):
		return
	current_place = place_id
	discovered[place_id] = true
	_save_progress()
	_show_place()


func _show_place() -> void:
	_clear()
	_base()
	var place: Dictionary = PLACES[current_place]
	_label(str(place["title"]).to_upper(), 30, ACCENT, HORIZONTAL_ALIGNMENT_CENTER)
	_label(str(place["subtitle"]), 16, MUTED, HORIZONTAL_ALIGNMENT_CENTER)
	_spacer()
	_label(str(place["description"]), 19)
	status_label = _label(" ", 15, MUTED)
	_spacer()
	_label("COSA PUOI FARE", 14, ACCENT)
	for action_data in place["actions"]:
		_button(str(action_data["label"]), _interact.bind(str(action_data["id"])))
	_spacer()
	_label("LUOGHI VICINI", 14, MUTED)
	for exit_id in place["exits"]:
		_button(str(PLACES[exit_id]["title"]), _go_to.bind(exit_id))
	_button("Taccuino", _show_journal)
	_button("Mappa del paese", _show_map)


func _record(key: String, message: String) -> void:
	if discovered.has(key):
		status_label.text = "Hai già osservato questo dettaglio."
		return
	discovered[key] = true
	notes.append(message)
	_save_progress()
	status_label.text = message


func _interact(action_id: String) -> void:
	match action_id:
		"negative":
			_record(action_id, "Sul bordo del negativo c'è una data: 14 ottobre. Sul retro, una seconda data è stata cancellata.")
		"expose":
			if photo_stage == 0:
				photo_stage = 1
				_save_progress()
				status_label.text = "La carta è stata esposta. I contorni sono appena visibili: ora serve il rivelatore."
			else:
				status_label.text = "La carta è già stata esposta. Non serve altra luce."
		"develop_photo":
			if photo_stage == 1:
				photo_stage = 2
				_save_progress()
				status_label.text = "L'immagine emerge lentamente: una stanza, una sedia e una figura vicino alla finestra."
			elif photo_stage < 1:
				status_label.text = "Prima devi esporre la carta. Senza luce non c'è immagine da rivelare."
			else:
				status_label.text = "L'immagine è già emersa. Il passaggio successivo è fissarla."
		"fix_photo":
			if photo_stage == 2:
				photo_stage = 3
				_save_progress()
				_record("photo_complete", "La fotografia è stabile. Sul retro compare una nota: 'Non era solo'.")
			elif photo_stage < 2:
				status_label.text = "Non puoi fissare un'immagine che non è ancora emersa."
			else:
				status_label.text = "La fotografia è già stata fissata."
		"timer":
			_record(action_id, "Il timer è fermo su 03:17. Qualcuno ha interrotto lo sviluppo a metà.")
		"noticeboard":
			_record(action_id, "Tra gli annunci c'è un foglio ingiallito: il cinema proiettava ancora film fino a dodici anni fa.")
		"bar":
			_record(action_id, "Il barista ricorda molte fotografie, ma dice che le persone nelle immagini non tornavano mai a ritirarle.")
		"timetable":
			_record(action_id, "Una vecchia corsa serale è stata cancellata dal tabellone, ma qualcuno ne ha ripassato il nome a matita.")
		"bench":
			_record(action_id, "Sotto la panchina trovi un piccolo frammento di carta fotografica, protetto dalla pioggia.")
		"drawer":
			_record(action_id, "Nel cassetto c'è una busta vuota con scritto soltanto: 'Per quando sarai pronto'.")
		"window":
			_record(action_id, "Da qui si vede il fiume. Sul vetro è rimasto il contorno chiaro di una fotografia tolta da poco.")
		"photographer":
			_record(action_id, "La persona non vuole essere fotografata. Ti chiede invece se hai mai sviluppato un'immagine senza sapere chi fosse ritratto.")
		"water":
			_record(action_id, "Tra le foglie galleggia una fotografia troppo sbiadita per essere letta. La corrente la porta sotto il ponte.")
		"reel":
			_record(action_id, "La bobina non contiene un film, ma una sequenza di fotogrammi vuoti intervallati da brevi lampi di luce.")
		"seats":
			_record(action_id, "Sotto una poltrona trovi un biglietto mai strappato. Il posto è segnato, ma la data è illeggibile.")
		_:
			status_label.text = "Non trovi nulla di particolare."


func _show_journal() -> void:
	_clear()
	_base()
	_label("TACCUINO", 30, ACCENT, HORIZONTAL_ALIGNMENT_CENTER)
	_label("Le cose che hai notato finora.", 17, MUTED, HORIZONTAL_ALIGNMENT_CENTER)
	_spacer()
	if notes.is_empty():
		_label("Per ora le pagine sono vuote. Esplora il paese e osserva con attenzione.", 18)
	else:
		for note in notes:
			_label("— " + note, 17)
	_spacer()
	_button("Torna alla mappa", _show_map)
	_button("Continua da " + str(PLACES[current_place]["title"]), _show_place)
