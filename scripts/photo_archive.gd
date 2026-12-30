extends PanelContainer

const COMPACT_ENTRY_BREAKPOINT := 520.0

signal close_requested

var notes_label: Label
var entries_container: VBoxContainer
var archive_scroll: ScrollContainer
var entry_ids: Array[String] = []
var entry_completion: Dictionary = {}
var entry_artwork_kinds: Dictionary = {}
var entry_record_types: Dictionary = {}
var last_photo_stage := 0
var last_visited: Dictionary = {}
var last_notes: Array = []
var last_compact_layout := false
var has_refresh_snapshot := false
var layout_viewport_width := 1280.0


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
	close_button.name = "ArchiveCloseButton"
	close_button.text = "CHIUDI"
	close_button.custom_minimum_size = Vector2(88, 44)
	close_button.pressed.connect(_request_close)
	header.add_child(close_button)
	var subheading := Label.new()
	subheading.text = "Le immagini conservano i dettagli. Il loro significato resta aperto."
	subheading.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	subheading.add_theme_color_override("font_color", Color("#c7b99f"))
	content.add_child(subheading)
	archive_scroll = ScrollContainer.new()
	var scroll := archive_scroll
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
	notes_heading.text = "NOTE DI LAVORO"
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
	layout_viewport_width = get_viewport_rect().size.x
	last_compact_layout = uses_compact_entry_layout(layout_viewport_width)
	_layout_archive_for_viewport(get_viewport_rect().size)
	get_viewport().size_changed.connect(_on_viewport_size_changed)


func _request_close() -> void:
	close_requested.emit()


func refresh(photo_stage: int, visited: Dictionary, notes: Array) -> void:
	last_photo_stage = photo_stage
	last_visited = visited.duplicate(true)
	last_notes = notes.duplicate(true)
	layout_viewport_width = get_viewport_rect().size.x
	last_compact_layout = uses_compact_entry_layout(layout_viewport_width)
	has_refresh_snapshot = true
	_rebuild_entries()


func _on_viewport_size_changed(viewport_width: float = -1.0) -> void:
	_layout_archive_for_viewport(get_viewport_rect().size)
	if viewport_width <= 0.0:
		viewport_width = get_viewport_rect().size.x
	var compact_layout := uses_compact_entry_layout(viewport_width)
	layout_viewport_width = viewport_width
	if not has_refresh_snapshot or compact_layout == last_compact_layout:
		last_compact_layout = compact_layout
		return
	last_compact_layout = compact_layout
	var scroll_bar := archive_scroll.get_v_scroll_bar()
	var previous_max_scroll := maxf(scroll_bar.max_value - scroll_bar.page, 0.0)
	var previous_scroll_ratio := scroll_bar.value / previous_max_scroll if previous_max_scroll > 0.0 else 0.0
	_rebuild_entries()
	call_deferred("_restore_archive_scroll_ratio", previous_scroll_ratio)


func _restore_archive_scroll_ratio(scroll_ratio: float) -> void:
	await get_tree().process_frame
	if not is_instance_valid(archive_scroll):
		return
	var scroll_bar := archive_scroll.get_v_scroll_bar()
	var max_scroll := maxf(scroll_bar.max_value - scroll_bar.page, 0.0)
	archive_scroll.scroll_vertical = int(round(clampf(scroll_ratio, 0.0, 1.0) * max_scroll))


func _layout_archive_for_viewport(viewport_size: Vector2) -> void:
	if not is_instance_valid(archive_scroll):
		return
	# The archive panel occupies 76% of the viewport height. Reduce the scroll
	# minimum on short landscape screens so its header and close action remain
	# inside the panel while entries and notes stay reachable by scrolling.
	var scroll_height := clampf(maxf(viewport_size.y, 180.0) * 0.38, 72.0, 190.0)
	archive_scroll.custom_minimum_size = Vector2(0, scroll_height)


func _rebuild_entries() -> void:
	if not is_instance_valid(entries_container):
		return
	entry_ids.clear()
	entry_completion.clear()
	entry_artwork_kinds.clear()
	entry_record_types.clear()
	for child in entries_container.get_children():
		entries_container.remove_child(child)
		child.queue_free()
	if last_photo_stage > 0:
		var photo_status := "Carta preparata; l'immagine è ancora latente."
		if last_photo_stage == 2:
			photo_status = "Nel rivelatore emergono la pensilina, la bicicletta e una figura tagliata dal bordo."
		elif last_photo_stage >= 3:
			photo_status = "Stampa fissata. Sul retro compare la nota delle 18:10."
		_add_entry("photo_18_10", "La corsa delle 18:10", "FOTOGRAFIA", photo_status, "bus_stop", last_photo_stage >= 3, "OSSERVATO")
	if bool(last_visited.get("station_clue", false)):
		_add_entry("station_board", "La riga incisa", "VECCHIA STAZIONE", "Il tabellone riporta la corsa delle 18:10; sul margine compare la scritta «non è partita».", "station_board", true, "OSSERVATO")
	if bool(last_visited.get("house_memory", false)):
		_add_entry("house_envelope", "La busta di Lidia", "CASA DIMENTICATA", "La ricevuta riguarda la riparazione di una bicicletta, datata il giorno della corsa delle 18:10; sul retro è scritto: «Lidia, ti aspetto alla pensilina».", "envelope", true, "OSSERVATO")
	if bool(last_visited.get("station_clerk_memory", false)):
		_add_entry("station_clerk_memory", "Due panini per l'attesa", "MEMORIA DELLA STAZIONE", "Marta ricorda che Lidia aveva comprato due panini e aspettava qualcuno «da quella parte». Non ricorda chi sia arrivato: è un ricordo, non un dato del registro.", "station_board", true, "RACCONTATO · MARTA")
	if int(last_visited.get("cinema_reel_stage", 0)) >= 2:
		_add_entry("cinema_reel", "Il fotogramma bruciato", "VECCHIO CINEMA", "Un fotogramma mostra una persona che lascia un pacco sotto la panchina; quello successivo è bruciato.", "cinema_reel", true, "OSSERVATO")
	if int(last_visited.get("river_reflection_stage", 0)) >= 2:
		_add_entry("river_reflection", "Due ombre sul ponte", "LUNGOFIUME", "La lastra allineata al riflesso mostra due sagome; i volti e la direzione non sono leggibili.", "river_reflection", true, "OSSERVATO")
	if int(last_visited.get("cinema_reel_stage", 0)) >= 2 and int(last_visited.get("river_reflection_stage", 0)) >= 2:
		_add_entry("unverified_connection", "Un collegamento non verificato", "CONFRONTO", "Le tacche della lastra ricordano i segni della bobina. Nessun elemento stabilisce che le immagini mostrino le stesse persone o un unico evento.", "river_reflection", true, "NON VERIFICATO")
	var choice := str(last_visited.get("photographer_choice", ""))
	if choice == "shown":
		_add_entry("photographer_choice", "Una fotografia condivisa", "SCELTA", "La fotografa ha notato una somiglianza tra il cestino e quello associato a Lidia. È un riconoscimento personale, non un'identificazione certa.", "shared_photo", true, "RACCONTATO · FOTOGRAFA")
	elif choice == "kept":
		_add_entry("photographer_choice", "Una fotografia custodita", "SCELTA", "Hai scelto di non mostrare la stampa alla fotografa. Il dettaglio resta per ora non condiviso.", "kept_photo", true, "ANNOTATO · SCELTA")
	var ending_choice := str(last_visited.get("archive_ending_choice", ""))
	match ending_choice:
		"shared":
			_add_entry("archive_ending", "Immagini condivise", "CIÒ CHE RESTA", "Hai preparato una selezione circoscritta di immagini autorizzate o non identificative, con provenienza e limiti espliciti.", "archive_ending_shared", true, "ANNOTATO · DESTINAZIONE")
		"returned":
			_add_entry("archive_ending", "Buste senza certezze", "CIÒ CHE RESTA", "Hai preparato buste soltanto per le immagini con un destinatario sostenuto da elementi attendibili; le altre restano anonime e non vengono spedite per supposizione.", "archive_ending_returned", true, "ANNOTATO · DESTINAZIONE")
		"preserved":
			_add_entry("archive_ending", "Un archivio custodito", "CIÒ CHE RESTA", "Hai conservato le fotografie senza imporre loro una storia definitiva.", "archive_ending_preserved", true, "ANNOTATO · DESTINAZIONE")
	if entry_ids.is_empty():
		var empty_label := Label.new()
		empty_label.text = "Nessuna stampa catalogata. Torna al banco della camera oscura e osserva ciò che emerge."
		empty_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		empty_label.custom_minimum_size = Vector2(0, 72)
		empty_label.add_theme_color_override("font_color", Color("#c7b99f"))
		entries_container.add_child(empty_label)
	if last_notes.is_empty():
		notes_label.text = "Nessun appunto, per ora."
	else:
		var lines := PackedStringArray()
		for note in last_notes:
			lines.append("— " + format_archive_note(str(note)))
		notes_label.text = "\n".join(lines)


func _add_entry(entry_id: String, title: String, category: String, description: String, artwork_kind: String, is_complete := true, record_type := "OSSERVATO") -> void:
	entry_ids.append(entry_id)
	entry_completion[entry_id] = is_complete
	entry_artwork_kinds[entry_id] = artwork_kind
	entry_record_types[entry_id] = record_type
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
	var compact_layout := uses_compact_entry_layout(layout_viewport_width)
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
	category_label.text = str(record_type) + " · " + category
	category_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	category_label.add_theme_font_size_override("font_size", 10)
	category_label.add_theme_color_override("font_color", Color("#d6b98b"))
	copy.add_child(category_label)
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


func uses_compact_entry_layout(viewport_width: float) -> bool:
	return viewport_width < COMPACT_ENTRY_BREAKPOINT


func is_entry_complete(entry_id: String) -> bool:
	return bool(entry_completion.get(entry_id, false))


func get_entry_artwork_kind(entry_id: String) -> String:
	return str(entry_artwork_kinds.get(entry_id, ""))


func get_entry_record_type(entry_id: String) -> String:
	return str(entry_record_types.get(entry_id, ""))


func format_archive_note(note: String) -> String:
	var clean_note := note.strip_edges()
	for prefix in ["OSSERVATO ·", "RACCONTATO ·", "ANNOTATO ·", "NON VERIFICATO ·", "APPUNTO ·"]:
		if clean_note.begins_with(prefix):
			return clean_note
	if clean_note.begins_with("Fotografia sviluppata:"):
		return "OSSERVATO · CAMERA OSCURA — " + clean_note.trim_prefix("Fotografia sviluppata:").strip_edges()
	if clean_note.begins_with("Casa:"):
		return "OSSERVATO · CASA — " + clean_note.trim_prefix("Casa:").strip_edges()
	if clean_note.begins_with("Cinema:"):
		return "OSSERVATO · CINEMA — " + clean_note.trim_prefix("Cinema:").strip_edges()
	if clean_note.begins_with("Archivio:"):
		return "ANNOTATO · DESTINAZIONE — " + clean_note.trim_prefix("Archivio:").strip_edges()
	if clean_note.begins_with("Hai mostrato la fotografia"):
		return "RACCONTATO · LA FOTOGRAFA — " + clean_note
	if clean_note.begins_with("Hai scelto di non mostrare"):
		return "ANNOTATO · SCELTA — " + clean_note
	if clean_note.begins_with("Stazione:") or clean_note.begins_with("Lungofiume:"):
		return "APPUNTO · CONFRONTO DA RICONTROLLARE — " + clean_note
	return "APPUNTO · FONTE NON SPECIFICATA — " + clean_note
