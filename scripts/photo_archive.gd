extends PanelContainer

const COMPACT_ENTRY_BREAKPOINT := 520.0

signal close_requested

var notes_label: Label
var entries_container: VBoxContainer
var entry_ids: Array[String] = []
var progress_label: Label
var progress_bar: ProgressBar
var progress_count := 0
var entry_completion: Dictionary = {}


func _ready() -> void:
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#202a29", 0.97)
	panel_style.border_color = Color("#d2c2a2", 0.58)
	panel_style.set_border_width_all(1)
	panel_style.set_corner_radius_all(12)
	panel_style.content_margin_left = 16
	panel_style.content_margin_right = 16
	panel_style.content_margin_top = 12
	panel_style.content_margin_bottom = 12
	add_theme_stylebox_override("panel", panel_style)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	add_child(content)
	var header := HBoxContainer.new()
	content.add_child(header)
	var heading := Label.new()
	heading.text = "ARCHIVIO DELLA CAMERA OSCURA"
	heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heading.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	heading.add_theme_font_size_override("font_size", 18)
	heading.add_theme_color_override("font_color", Color("#eee3d0"))
	header.add_child(heading)
	var close_button := Button.new()
	close_button.text = "CHIUDI"
	close_button.pressed.connect(_request_close)
	header.add_child(close_button)
	var subheading := Label.new()
	subheading.text = "Le immagini conservano i dettagli. Il loro significato resta aperto."
	subheading.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	subheading.add_theme_color_override("font_color", Color("#c7b99f"))
	content.add_child(subheading)
	progress_label = Label.new()
	progress_label.text = "TRACCE RICOMPOSTE  ·  0 / 6"
	progress_label.add_theme_font_size_override("font_size", 11)
	progress_label.add_theme_color_override("font_color", Color("#d9bd91"))
	content.add_child(progress_label)
	progress_bar = ProgressBar.new()
	progress_bar.min_value = 0.0
	progress_bar.max_value = 6.0
	progress_bar.value = 0.0
	progress_bar.show_percentage = false
	progress_bar.custom_minimum_size = Vector2(0, 8)
	var progress_track := StyleBoxFlat.new()
	progress_track.bg_color = Color("#111b1a")
	progress_track.set_corner_radius_all(4)
	progress_bar.add_theme_stylebox_override("background", progress_track)
	var progress_fill := StyleBoxFlat.new()
	progress_fill.bg_color = Color("#b69a70")
	progress_fill.set_corner_radius_all(4)
	progress_bar.add_theme_stylebox_override("fill", progress_fill)
	content.add_child(progress_bar)
	var scroll := ScrollContainer.new()
	scroll.name = "ArchiveScroll"
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.custom_minimum_size = Vector2(0, 190)
	content.add_child(scroll)
	# Entries and notes share one scrollable content column. On a small phone,
	# long notes must not push the archive footer beyond the visible panel.
	var scroll_content := VBoxContainer.new()
	scroll_content.name = "ArchiveScrollContent"
	scroll_content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll_content.add_theme_constant_override("separation", 8)
	scroll.add_child(scroll_content)
	entries_container = VBoxContainer.new()
	entries_container.name = "ArchiveEntries"
	entries_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	entries_container.add_theme_constant_override("separation", 8)
	scroll_content.add_child(entries_container)
	var notes_heading := Label.new()
	notes_heading.text = "APPUNTI RACCOLTI"
	notes_heading.add_theme_font_size_override("font_size", 13)
	notes_heading.add_theme_color_override("font_color", Color("#d9bd91"))
	scroll_content.add_child(notes_heading)
	notes_label = Label.new()
	notes_label.name = "ArchiveNotes"
	notes_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	notes_label.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	notes_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	notes_label.custom_minimum_size = Vector2(0, 58)
	notes_label.add_theme_font_size_override("font_size", 14)
	notes_label.add_theme_color_override("font_color", Color("#eee3d0"))
	scroll_content.add_child(notes_label)


func _request_close() -> void:
	close_requested.emit()


func refresh(photo_stage: int, visited: Dictionary, notes: Array) -> void:
	if not is_instance_valid(entries_container):
		return
	entry_ids.clear()
	entry_completion.clear()
	progress_count = 0
	if photo_stage >= 3:
		progress_count += 1
	if bool(visited.get("station_clue", false)):
		progress_count += 1
	if bool(visited.get("house_memory", false)):
		progress_count += 1
	if int(visited.get("cinema_reel_stage", 0)) >= 2:
		progress_count += 1
	if int(visited.get("river_reflection_stage", 0)) >= 2:
		progress_count += 1
	if not str(visited.get("archive_ending_choice", "")).is_empty():
		progress_count += 1
	progress_label.text = "TRACCE RICOMPOSTE  ·  %d / 6" % progress_count
	progress_bar.value = progress_count
	for child in entries_container.get_children():
		entries_container.remove_child(child)
		child.queue_free()
	if photo_stage > 0:
		var photo_status := "Carta preparata; l'immagine è ancora latente."
		if photo_stage == 2:
			photo_status = "Nel rivelatore emergono la pensilina e una bicicletta."
		elif photo_stage >= 3:
			photo_status = "Stampa fissata. Sul retro compare la nota delle 18:10."
		_add_entry("photo_18_10", "La corsa delle 18:10", "FOTOGRAFIA", photo_status, "bus_stop", photo_stage >= 3)
	if bool(visited.get("station_clue", false)):
		_add_entry("station_board", "La riga incisa", "VECCHIA STAZIONE", "Il tabellone e la scritta sul margine raccontano due versioni della stessa attesa.", "station_board")
	if bool(visited.get("house_memory", false)):
		_add_entry("house_envelope", "La busta di Lidia", "CASA DIMENTICATA", "Una ricevuta di riparazione e poche parole lasciate sul retro. Non spiegano tutto.", "envelope")
	if bool(visited.get("station_clerk_memory", false)):
		_add_entry("station_clerk_memory", "Due panini per l'attesa", "MARTA", "Un dettaglio quotidiano rimasto nella memoria di chi teneva aperta la stazione. Non chiarisce chi sia arrivato.", "station_board")
	if int(visited.get("cinema_reel_stage", 0)) >= 2:
		_add_entry("cinema_reel", "Il fotogramma bruciato", "VECCHIO CINEMA", "Una persona lascia un pacco alla stazione. Il fotogramma successivo non conserva abbastanza luce per mostrare chi torna.", "cinema_reel")
	if int(visited.get("river_reflection_stage", 0)) >= 2:
		_add_entry("river_reflection", "Due ombre sul ponte", "LUNGOFIUME", "Una lastra allineata al riflesso mostra due sagome. Non permette di riconoscere i volti né di stabilire se siano le persone della bobina.", "river_reflection")
	var choice := str(visited.get("photographer_choice", ""))
	if choice == "shown":
		_add_entry("photographer_choice", "Una fotografia condivisa", "SCELTA", "La fotografa ha riconosciuto il cestino di vimini. Il dettaglio cambia ciò che si può immaginare, non ciò che si può sapere.", "shared_photo")
	elif choice == "kept":
		_add_entry("photographer_choice", "Una fotografia custodita", "SCELTA", "Hai tenuto la stampa per te. Il dettaglio resta tuo, almeno per ora.", "kept_photo")
	var ending_choice := str(visited.get("archive_ending_choice", ""))
	match ending_choice:
		"shared":
			_add_entry("archive_ending", "Immagini condivise", "CIÒ CHE RESTA", "Hai lasciato consultabili le fotografie insieme ai dubbi che le accompagnano.", "archive_ending")
		"returned":
			_add_entry("archive_ending", "Buste senza certezze", "CIÒ CHE RESTA", "Hai restituito ciò che poteva avere un destinatario e custodito anonime le immagini senza nome.", "archive_ending")
		"preserved":
			_add_entry("archive_ending", "Un archivio custodito", "CIÒ CHE RESTA", "Hai conservato le fotografie senza imporre loro una storia definitiva.", "archive_ending")
	if entry_ids.is_empty():
		var empty_label := Label.new()
		empty_label.text = "Nessuna stampa catalogata. Torna al banco della camera oscura e osserva ciò che emerge."
		empty_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		empty_label.custom_minimum_size = Vector2(0, 72)
		empty_label.add_theme_color_override("font_color", Color("#c7b99f"))
		entries_container.add_child(empty_label)
	if notes.is_empty():
		notes_label.text = "Nessun appunto, per ora."
	else:
		var lines := PackedStringArray()
		for note in notes:
			lines.append("— " + str(note))
		notes_label.text = "\n".join(lines)


func _add_entry(entry_id: String, title: String, category: String, description: String, artwork_kind: String, is_complete := true) -> void:
	entry_ids.append(entry_id)
	entry_completion[entry_id] = is_complete
	var card := PanelContainer.new()
	var card_style := StyleBoxFlat.new()
	card_style.bg_color = Color("#303a36", 0.92)
	card_style.border_color = Color("#bca987", 0.30)
	card_style.set_border_width_all(1)
	card_style.set_corner_radius_all(8)
	card_style.content_margin_left = 8
	card_style.content_margin_right = 8
	card_style.content_margin_top = 7
	card_style.content_margin_bottom = 7
	card.add_theme_stylebox_override("panel", card_style)
	entries_container.add_child(card)
	var compact_layout := uses_compact_entry_layout(get_viewport_rect().size.x)
	var row: BoxContainer
	if compact_layout:
		row = VBoxContainer.new()
		row.add_theme_constant_override("separation", 6)
	else:
		row = HBoxContainer.new()
		row.add_theme_constant_override("separation", 12)
	card.add_child(row)
	var artwork := Control.new()
	artwork.set_script(preload("res://scripts/archive_artwork.gd"))
	artwork.set("artwork_kind", artwork_kind)
	artwork.custom_minimum_size = Vector2(124, 84)
	row.add_child(artwork)
	var copy := VBoxContainer.new()
	copy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	copy.add_theme_constant_override("separation", 3)
	row.add_child(copy)
	var category_label := Label.new()
	category_label.text = category
	category_label.add_theme_font_size_override("font_size", 10)
	category_label.add_theme_color_override("font_color", Color("#d6b98b"))
	copy.add_child(category_label)
	var status_label := Label.new()
	status_label.text = "TRACCIA COMPLETATA" if is_complete else "TRACCIA IN CORSO"
	status_label.add_theme_font_size_override("font_size", 9)
	status_label.add_theme_color_override("font_color", Color("#a9c0a7") if is_complete else Color("#d6b98b"))
	copy.add_child(status_label)
	var title_label := Label.new()
	title_label.text = title
	title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_label.add_theme_font_size_override("font_size", 16)
	title_label.add_theme_color_override("font_color", Color("#f0e5d1"))
	copy.add_child(title_label)
	var description_label := Label.new()
	description_label.text = description
	description_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description_label.add_theme_font_size_override("font_size", 12)
	description_label.add_theme_color_override("font_color", Color("#c7c5b7"))
	copy.add_child(description_label)


func get_entry_ids() -> Array[String]:
	return entry_ids.duplicate()


func get_progress_count() -> int:
	return progress_count


func uses_compact_entry_layout(viewport_width: float) -> bool:
	return viewport_width < COMPACT_ENTRY_BREAKPOINT


func is_entry_complete(entry_id: String) -> bool:
	return bool(entry_completion.get(entry_id, false))
