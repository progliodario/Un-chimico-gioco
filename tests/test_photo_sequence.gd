extends SceneTree

func _initialize() -> void:
	call_deferred("_run_photo_sequence_test")



func _hud_layout_issue(world: Node, viewport_size: Vector2, safe_insets := Vector4.ZERO) -> String:
	world.call("_layout_hud_for_viewport", viewport_size, safe_insets)
	var top_panel := world.get("hud_top_panel") as PanelContainer
	var archive_button := world.get("hud_notebook_button") as Button
	var hint_panel := world.get("hud_hint_panel") as PanelContainer
	var joystick := world.get("hud_joystick") as Control
	var interact_button := world.get("interact_button") as Button
	var dialogue_panel := world.get("dialogue_panel") as PanelContainer
	var archive_panel := world.get("notebook_panel") as PanelContainer
	var dialogue_choice_container := world.get("dialogue_choice_container") as BoxContainer
	var dialogue_button := world.get("dialogue_button") as Button
	var dialogue_options: Array = [world.get("dialogue_show_photo_button"), world.get("dialogue_keep_photo_button"), world.get("dialogue_archive_button")]
	var dialogue_scroll := world.get("dialogue_scroll") as ScrollContainer
	var dialogue_content := world.get("dialogue_content") as VBoxContainer
	if top_panel == null or archive_button == null or hint_panel == null or joystick == null or interact_button == null or dialogue_panel == null or archive_panel == null or dialogue_choice_container == null or dialogue_button == null:
		return "manca uno dei controlli HUD attesi"

	var width := viewport_size.x
	var height := viewport_size.y
	var safe_rect := Rect2(safe_insets.x, safe_insets.y, width - safe_insets.x - safe_insets.z, height - safe_insets.y - safe_insets.w)
	var title_width := maxf(top_panel.custom_minimum_size.x, top_panel.get_combined_minimum_size().x)
	var title_rect := Rect2(top_panel.position, Vector2(title_width, maxf(44.0, top_panel.get_combined_minimum_size().y)))
	var title_right := title_rect.end.x
	var archive_rect := Rect2(Vector2(width + archive_button.offset_left, archive_button.offset_top), Vector2(archive_button.offset_right - archive_button.offset_left, archive_button.offset_bottom - archive_button.offset_top))
	var archive_left := archive_rect.position.x
	var archive_panel_rect := Rect2(
		Vector2(width * archive_panel.anchor_left + archive_panel.offset_left, height * archive_panel.anchor_top + archive_panel.offset_top),
		Vector2(width * (archive_panel.anchor_right - archive_panel.anchor_left) + archive_panel.offset_right - archive_panel.offset_left, height * (archive_panel.anchor_bottom - archive_panel.anchor_top) + archive_panel.offset_bottom - archive_panel.offset_top)
	)
	if not safe_rect.encloses(archive_panel_rect):
		return "il pannello archivio esce dall'area sicura"
	if title_right > archive_left:
		return "titolo e pulsante archivio si sovrappongono"
	if not safe_rect.encloses(title_rect) or not safe_rect.encloses(archive_rect):
		return "titolo o pulsante archivio esce dall'area sicura"
	if archive_button.custom_minimum_size.x < 88.0 or archive_button.custom_minimum_size.y < 44.0:
		return "il pulsante archivio non raggiunge il bersaglio touch minimo 88×44 px"
	if interact_button.custom_minimum_size.x < 88.0 or interact_button.custom_minimum_size.y < 44.0:
		return "il pulsante azione non raggiunge il bersaglio touch minimo 88×44 px"
	if dialogue_button.custom_minimum_size.x < 88.0 or dialogue_button.custom_minimum_size.y < 44.0:
		return "il pulsante dialogo non raggiunge il bersaglio touch minimo 88×44 px"
	for option_button in dialogue_options:
		if not option_button is Button or option_button.custom_minimum_size.x < 88.0 or option_button.custom_minimum_size.y < 44.0:
			return "una opzione dialogo non raggiunge il bersaglio touch minimo 88×44 px"
	if dialogue_choice_container.vertical != (width - safe_insets.x - safe_insets.z < 390.0):
		return "le scelte dialogo non passano alla colonna sui viewport stretti"

	var hint_rect := Rect2(
		Vector2(width * 0.5 + hint_panel.offset_left, height + hint_panel.offset_top),
		Vector2(hint_panel.offset_right - hint_panel.offset_left, hint_panel.offset_bottom - hint_panel.offset_top)
	)
	var joystick_rect := Rect2(
		Vector2(joystick.offset_left, height + joystick.offset_top),
		Vector2(joystick.offset_right - joystick.offset_left, joystick.offset_bottom - joystick.offset_top)
	)
	var interact_rect := Rect2(
		Vector2(width + interact_button.offset_left, height + interact_button.offset_top),
		Vector2(interact_button.offset_right - interact_button.offset_left, interact_button.offset_bottom - interact_button.offset_top)
	)
	for control_rect in [joystick_rect, interact_rect]:
		if not safe_rect.encloses(control_rect):
			return "un controllo principale esce dall'area sicura"
	if hint_panel.visible:
		if not safe_rect.encloses(hint_rect):
			return "il suggerimento esce dall'area sicura"
		if hint_rect.intersects(joystick_rect) or hint_rect.intersects(interact_rect):
			return "il suggerimento centrale si sovrappone ai controlli touch"
	if viewport_size.y < 208.0 and hint_panel.visible:
		return "il suggerimento deve lasciare spazio ai controlli sui viewport molto bassi"
	if joystick_rect.intersects(interact_rect):
		return "joystick e pulsante azione si sovrappongono"

	var dialogue_rect := Rect2(
		Vector2(width * 0.5 + dialogue_panel.offset_left, height * 0.5 + dialogue_panel.offset_top),
		Vector2(dialogue_panel.offset_right - dialogue_panel.offset_left, dialogue_panel.offset_bottom - dialogue_panel.offset_top)
	)
	if not safe_rect.encloses(dialogue_rect):
		return "il pannello dialogo esce dall'area sicura"
	if dialogue_scroll == null or dialogue_content == null or dialogue_scroll.get_child_count() != 1 or dialogue_scroll.get_child(0) != dialogue_content:
		return "il contenuto del dialogo non è contenuto nello scroll verticale"
	if width < 390.0 and (dialogue_rect.size.y < 144.0 or dialogue_text_label_min_height(world) != 72.0):
		return "il pannello dialogo stretto non conserva un'area minima leggibile e scrollabile"
	return ""


func dialogue_text_label_min_height(world: Node) -> float:
	var label := world.get("dialogue_text_label") as Label
	return label.custom_minimum_size.y if label != null else -1.0


func _run_photo_sequence_test() -> void:
	var watchdog := Timer.new()
	watchdog.wait_time = 45.0
	watchdog.one_shot = true
	watchdog.timeout.connect(func() -> void:
		push_error("La regressione gameplay ha superato il limite di 45 secondi.")
		quit(1)
	)
	root.add_child(watchdog)
	watchdog.start()
	for audio_path in ["res://audio/town_ambience.wav", "res://audio/darkroom_ambience.wav", "res://audio/cinema_projector.wav"]:
		var audio_stream := load(audio_path) as AudioStreamWAV
		if audio_stream == null or audio_stream.data.size() < 10000 or audio_stream.mix_rate != 11025:
			push_error("La risorsa audio ambientale non è caricabile: " + audio_path)
			quit(1)
			return
	var dialogue_catalog = preload("res://scripts/dialogue_catalog.gd")
	var marta_first: Dictionary = dialogue_catalog.get_dialogue("station_clerk", false, 3, {})
	var marta_after_house: Dictionary = dialogue_catalog.get_dialogue("station_clerk", true, 3, {"house_memory": true})
	var marta_after_late_episodes: Dictionary = dialogue_catalog.get_dialogue("station_clerk", true, 3, {"house_memory": true, "cinema_reel_stage": 2, "river_reflection_stage": 2})
	var marta_after_house_testimony: Dictionary = dialogue_catalog.get_dialogue("station_clerk", true, 3, {"house_memory": true, "station_clerk_memory": true, "cinema_reel_stage": 2})
	var photographer_choice: Dictionary = dialogue_catalog.get_dialogue("photographer", true, 3, {})
	var marta_after_river: Dictionary = dialogue_catalog.get_dialogue("station_clerk", true, 3, {"cinema_reel_stage": 2, "river_reflection_stage": 2, "station_clerk_memory": true})
	var photographer_after_river: Dictionary = dialogue_catalog.get_dialogue("photographer", true, 3, {"cinema_reel_stage": 2, "river_reflection_stage": 2, "photographer_choice": "kept"})
	if str(marta_first.get("speaker", "")) != "MARTA" or not str(marta_first.get("lines", [])[1]).contains("18:10"):
		push_error("Il catalogo dialoghi non restituisce il primo incontro di Marta.")
		quit(1)
		return
	if not str(marta_after_house.get("lines", [])[0]).contains("Lidia") or not bool(photographer_choice.get("choice_available", false)):
		push_error("Il catalogo dialoghi non gestisce i contesti e la scelta della fotografa.")
		quit(1)
		return
	if not str(marta_after_late_episodes.get("lines", [])[1]).contains("due panini") or not str(marta_after_house_testimony.get("lines", [])[0]).contains("pacco"):
		push_error("La testimonianza di Marta deve precedere le reazioni agli episodi successivi e non deve ripetersi dopo essere stata registrata.")
		quit(1)
		return
	if not str(marta_after_river.get("lines", [])[0]).contains("fiume") or not str(photographer_after_river.get("lines", [])[0]).contains("riflesso"):
		push_error("Il catalogo dialoghi non reagisce al terzo episodio fotografico.")
		quit(1)
		return
	# The regression deliberately writes recovery fixtures. Clear all three files
	# first so a previous interrupted/local run cannot leak state into this run.
	for save_uri in ["user://world_progress.cfg", "user://world_progress.tmp.cfg", "user://world_progress.bak"]:
		if FileAccess.file_exists(save_uri):
			var remove_error := DirAccess.remove_absolute(ProjectSettings.globalize_path(save_uri))
			if remove_error != OK:
				push_error("Impossibile isolare i fixture di salvataggio (%s): %s." % [save_uri, error_string(remove_error)])
				quit(1)
				return
	var packed_scene: PackedScene = load("res://scenes/main.tscn")
	var world = packed_scene.instantiate()
	root.add_child(world)
	await process_frame
	print("Regression checkpoint: world and character assets initialized.")
	# NPC proximity must respect the current physical space: indoor characters
	# cannot be addressed through exterior walls, while the photographer remains outdoors.
	var interaction_npcs: Array = world.get("npcs")
	var interaction_player: CharacterBody2D = world.get("player")
	var interaction_button := world.get("interact_button") as Button
	world.set("current_room", "")
	interaction_player.global_position = interaction_npcs[0].global_position
	world.call("_update_nearby")
	if interaction_button.text == "PARLA" or bool(world.call("_npc_belongs_to_current_space", interaction_npcs[0])):
		push_error("Il barista risulta interagibile dall'esterno, attraverso la parete del bar.")
		quit(1)
		return
	world.call("_interact")
	if bool(world.get("dialogue_panel").visible):
		push_error("L'interazione esterna avvia un dialogo con il barista dentro il bar.")
		quit(1)
		return
	world.set("current_room", "square")
	world.call("_update_nearby")
	if interaction_button.text != "PARLA" or not world.call("_npc_belongs_to_current_space", interaction_npcs[0]):
		push_error("Il barista non risulta interagibile dall'interno del bar.")
		quit(1)
		return
	# The actual indoor interaction must enforce the same room filter as the HUD.
	# Place an out-of-space NPC at the test player's position to exercise the guard.
	world.set("current_room", "station")
	interaction_player.global_position = interaction_npcs[0].global_position
	world.call("_update_nearby")
	if interaction_button.text == "PARLA" or bool(world.call("_npc_belongs_to_current_space", interaction_npcs[0])):
		push_error("Il barista risulta interagibile mentre il giocatore si trova nella stazione.")
		quit(1)
		return
	world.call("_interact")
	if bool(world.get("dialogue_panel").visible):
		push_error("L'interazione interna avvia un dialogo con un NPC appartenente a un altro luogo.")
		quit(1)
		return
	world.set("current_room", "")
	interaction_player.global_position = interaction_npcs[2].global_position
	world.call("_update_nearby")
	if interaction_button.text == "PARLA" or bool(world.call("_npc_belongs_to_current_space", interaction_npcs[2])):
		push_error("Marta risulta interagibile dall'esterno, attraverso la parete della stazione.")
		quit(1)
		return
	world.set("current_room", "station")
	world.call("_update_nearby")
	if interaction_button.text != "PARLA" or not bool(world.call("_npc_belongs_to_current_space", interaction_npcs[2])):
		push_error("Marta non risulta interagibile dall'interno della stazione.")
		quit(1)
		return
	world.set("current_room", "")
	interaction_player.global_position = interaction_npcs[1].global_position
	world.call("_update_nearby")
	if interaction_button.text != "PARLA" or not bool(world.call("_npc_belongs_to_current_space", interaction_npcs[1])):
		push_error("La fotografa non risulta interagibile nello spazio esterno.")
		quit(1)
		return
	interaction_player.global_position = Vector2(445, 530)
	world.call("_update_nearby")
	# Inject one physical E press through Godot's real event propagation path.
	# Entering the darkroom must not also advance its nearby photo table.
	var visited_before_keyboard_probe: Dictionary = (world.get("visited") as Dictionary).duplicate(true)
	var photo_stage_before_keyboard_probe := int(world.get("photo_stage"))
	interaction_player.global_position = Vector2(445, 530)
	var single_interaction_key := InputEventKey.new()
	single_interaction_key.keycode = KEY_E
	single_interaction_key.physical_keycode = KEY_E
	single_interaction_key.pressed = true
	Input.parse_input_event(single_interaction_key)
	await process_frame
	if str(world.get("current_room")) != "darkroom" or int(world.get("photo_stage")) != photo_stage_before_keyboard_probe:
		push_error("Una singola pressione di E deve entrare nella camera oscura senza avanzare la sequenza fotografica.")
		quit(1)
		return
	var released_interaction_key := InputEventKey.new()
	released_interaction_key.keycode = KEY_E
	released_interaction_key.physical_keycode = KEY_E
	released_interaction_key.pressed = false
	Input.parse_input_event(released_interaction_key)
	await process_frame
	world.set("current_room", "")
	world.set("photo_stage", photo_stage_before_keyboard_probe)
	world.set("visited", visited_before_keyboard_probe)
	interaction_player.global_position = Vector2(445, 530)
	world.call("_save_progress")
	world.call("_update_nearby")
	# Mobile backgrounding and desktop focus loss must suspend both crossfade players.
	var audio_primary_probe := AudioStreamPlayer.new()
	var audio_secondary_probe := AudioStreamPlayer.new()
	audio_primary_probe.stream = load("res://audio/town_ambience.wav") as AudioStream
	audio_secondary_probe.stream = load("res://audio/darkroom_ambience.wav") as AudioStream
	world.add_child(audio_primary_probe)
	world.add_child(audio_secondary_probe)
	audio_primary_probe.play()
	audio_secondary_probe.play()
	await process_frame
	world.set("soundscape_player", audio_primary_probe)
	world.set("soundscape_secondary_player", audio_secondary_probe)
	# An app pause must release a touch even if the joystick never receives
	# the corresponding screen-touch release event.
	var lifecycle_joystick: Control = world.get("hud_joystick")
	var lifecycle_player: CharacterBody2D = world.get("player")
	var lifecycle_touch := InputEventScreenTouch.new()
	lifecycle_touch.index = 12
	lifecycle_touch.position = lifecycle_joystick.size * 0.5 + Vector2(30, 0)
	lifecycle_touch.pressed = true
	lifecycle_joystick.call("_gui_input", lifecycle_touch)
	lifecycle_player.call("set_touch_direction", Vector2.RIGHT)
	if int(lifecycle_joystick.get("active_touch")) != 12 or lifecycle_player.get("touch_direction") == Vector2.ZERO:
		push_error("Il fixture di sospensione non attiva il puntatore e il movimento touch.")
		quit(1)
		return
	world.call("_notification", Node.NOTIFICATION_APPLICATION_PAUSED)
	if int(lifecycle_joystick.get("active_touch")) != -1 or lifecycle_joystick.get("direction") != Vector2.ZERO or lifecycle_player.get("touch_direction") != Vector2.ZERO:
		push_error("La sospensione dell'app non cancella il puntatore e il movimento touch residui.")
		quit(1)
		return
	if not audio_primary_probe.stream_paused or not audio_secondary_probe.stream_paused:
		push_error("La notifica reale di sospensione dell'applicazione non mette in pausa entrambi i soundscape.")
		quit(1)
		return
	var pause_save_probe := ConfigFile.new()
	if pause_save_probe.load("user://world_progress.cfg") != OK or pause_save_probe.get_value("world", "visited", {}).get("player_position") != Vector2(445, 530):
		push_error("La sospensione dell'applicazione non persiste la posizione corrente del protagonista.")
		quit(1)
		return
	world.call("_notification", Node.NOTIFICATION_APPLICATION_RESUMED)
	if audio_primary_probe.stream_paused or audio_secondary_probe.stream_paused:
		push_error("La notifica reale di ripresa dell'applicazione non riattiva entrambi i soundscape.")
		quit(1)
		return
	# Desktop focus loss must also clear the player vector, not only pause audio.
	lifecycle_touch.index = 13
	lifecycle_touch.pressed = true
	lifecycle_joystick.call("_gui_input", lifecycle_touch)
	lifecycle_player.call("set_touch_direction", Vector2.LEFT)
	world.call("_notification", Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	if int(lifecycle_joystick.get("active_touch")) != -1 or lifecycle_joystick.get("direction") != Vector2.ZERO or lifecycle_player.get("touch_direction") != Vector2.ZERO:
		push_error("La perdita del focus non cancella il puntatore e il movimento touch residui.")
		quit(1)
		return
	world.call("_notification", Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	if not audio_primary_probe.stream_paused or not audio_secondary_probe.stream_paused:
		push_error("La perdita del focus non sospende entrambi i soundscape.")
		quit(1)
		return
	world.call("_notification", Node.NOTIFICATION_APPLICATION_FOCUS_IN)
	if audio_primary_probe.stream_paused or audio_secondary_probe.stream_paused:
		push_error("Il ripristino del focus non riattiva entrambi i soundscape.")
		quit(1)
		return
	# After focus returns, a fresh pointer can acquire the joystick and release
	# cleanly; the interrupted finger is never resurrected.
	var resumed_touch := InputEventScreenTouch.new()
	resumed_touch.index = 14
	resumed_touch.position = lifecycle_joystick.size * 0.5 + Vector2(30, 0)
	resumed_touch.pressed = true
	lifecycle_joystick.call("_gui_input", resumed_touch)
	if int(lifecycle_joystick.get("active_touch")) != 14 or (lifecycle_joystick.get("direction") as Vector2).is_zero_approx() or lifecycle_player.get("touch_direction") == Vector2.ZERO:
		push_error("Dopo il ripristino del focus il joystick non accetta un nuovo tocco.")
		quit(1)
		return
	resumed_touch.pressed = false
	lifecycle_joystick.call("_gui_input", resumed_touch)
	if int(lifecycle_joystick.get("active_touch")) != -1 or lifecycle_joystick.get("direction") != Vector2.ZERO or lifecycle_player.get("touch_direction") != Vector2.ZERO:
		push_error("Il joystick non rilascia correttamente il nuovo tocco dopo il ripristino del focus.")
		quit(1)
		return
	# Interrupt a crossfade after the incoming bed has become louder. The
	# transition must reuse the quieter player and leave exactly two live beds.
	world.call("_update_soundscape", true)
	world.set("current_room", "darkroom")
	world.call("_update_soundscape")
	if not audio_primary_probe.playing or not audio_secondary_probe.playing:
		push_error("La transizione verso la camera oscura non avvia il crossfade a due tracce.")
		quit(1)
		return
	audio_primary_probe.volume_db = -34.0
	audio_secondary_probe.volume_db = -12.0
	world.set("current_room", "cinema")
	world.call("_update_soundscape")
	var cinema_stream := load("res://audio/cinema_projector.wav") as AudioStreamWAV
	var primary_stream := audio_primary_probe.stream as AudioStreamWAV
	var secondary_stream := audio_secondary_probe.stream as AudioStreamWAV
	if not audio_primary_probe.playing or not audio_secondary_probe.playing or cinema_stream == null or (primary_stream.data != cinema_stream.data and secondary_stream.data != cinema_stream.data):
		push_error("Un crossfade interrotto non sostituisce la traccia più silenziosa con l'ambiente del cinema.")
		quit(1)
		return
	world.call("_update_soundscape", true)
	world.set("soundscape_player", null)
	world.set("soundscape_secondary_player", null)
	audio_primary_probe.queue_free()
	audio_secondary_probe.queue_free()
	# Keep low-priority ambient redraws below render frequency and proximity polling
	# below input/render frequency, without slowing the player controller.
	var world_constants: Dictionary = world.get_script().get_script_constant_map()
	var prop_script: Script = load("res://scripts/world_prop.gd") as Script
	var river_script: Script = load("res://scripts/river_water_art.gd") as Script
	var beam_script: Script = load("res://scripts/cinema_beam_art.gd") as Script
	var accessory_script: Script = load("res://scripts/npc_accessory_art.gd") as Script
	var npc_script: Script = load("res://scripts/npc.gd") as Script
	var lamp_script: Script = load("res://scripts/town_lamp_glow_art.gd") as Script
	var darkroom_script: Script = load("res://scripts/darkroom_art.gd") as Script
	var prop_constants: Dictionary = prop_script.get_script_constant_map() if prop_script != null else {}
	var river_constants: Dictionary = river_script.get_script_constant_map() if river_script != null else {}
	var beam_constants: Dictionary = beam_script.get_script_constant_map() if beam_script != null else {}
	var accessory_constants: Dictionary = accessory_script.get_script_constant_map() if accessory_script != null else {}
	var npc_constants: Dictionary = npc_script.get_script_constant_map() if npc_script != null else {}
	var lamp_constants: Dictionary = lamp_script.get_script_constant_map() if lamp_script != null else {}
	var darkroom_constants: Dictionary = darkroom_script.get_script_constant_map() if darkroom_script != null else {}
	if not is_equal_approx(float(world_constants.get("HUD_UPDATE_INTERVAL", 0.0)), 0.1) or float(prop_constants.get("AMBIENT_REDRAW_INTERVAL", 0.0)) > 0.034 or float(river_constants.get("AMBIENT_REDRAW_INTERVAL", 0.0)) > 0.034 or float(beam_constants.get("AMBIENT_REDRAW_INTERVAL", 0.0)) > 0.034 or float(accessory_constants.get("AMBIENT_REDRAW_INTERVAL", 0.0)) > 0.034 or float(npc_constants.get("AMBIENT_UPDATE_INTERVAL", 0.0)) > 0.034 or float(lamp_constants.get("AMBIENT_REDRAW_INTERVAL", 0.0)) > 0.034 or float(darkroom_constants.get("AMBIENT_REDRAW_INTERVAL", 0.0)) > 0.034:
		push_error("Il polling HUD o il redraw ambientale non rispettano i limiti di frequenza previsti.")
		quit(1)
		return

	# A transient zero-sized touch control can occur before the first layout pass.
	# It must release movement cleanly rather than divide by a zero radius.
	var joystick_script = load("res://scripts/virtual_joystick.gd")
	var joystick_probe = joystick_script.new()
	joystick_probe.size = Vector2.ZERO
	joystick_probe.call("_update_direction", Vector2(12, 12))
	var zero_size_direction: Vector2 = joystick_probe.get("direction")
	if zero_size_direction != Vector2.ZERO or not is_finite(zero_size_direction.x) or not is_finite(zero_size_direction.y):
		push_error("Il joystick non gestisce in sicurezza un controllo temporaneamente privo di dimensioni.")
		quit(1)
		return
	joystick_probe.size = Vector2(144, 144)
	joystick_probe.call("_update_direction", Vector2(144, 72))
	var normal_size_direction: Vector2 = joystick_probe.get("direction")
	if not is_finite(normal_size_direction.x) or not is_finite(normal_size_direction.y) or not is_equal_approx(normal_size_direction.length(), 1.0):
		push_error("Il joystick non ripristina un vettore normalizzato dopo il layout.")
		quit(1)
		return
	# A second finger must not steal or release the active joystick pointer.
	var touch_press := InputEventScreenTouch.new()
	touch_press.index = 4
	touch_press.position = Vector2(144, 72)
	touch_press.pressed = true
	joystick_probe.call("_gui_input", touch_press)
	if int(joystick_probe.get("active_touch")) != 4 or (joystick_probe.get("direction") as Vector2).x < 0.99:
		push_error("Il joystick non acquisisce correttamente il primo dito.")
		quit(1)
		return
	var other_press := InputEventScreenTouch.new()
	other_press.index = 7
	other_press.position = Vector2(72, 144)
	other_press.pressed = true
	joystick_probe.call("_gui_input", other_press)
	var other_release := InputEventScreenTouch.new()
	other_release.index = 7
	other_release.position = Vector2(72, 144)
	other_release.pressed = false
	joystick_probe.call("_gui_input", other_release)
	if int(joystick_probe.get("active_touch")) != 4 or (joystick_probe.get("direction") as Vector2).x < 0.99:
		push_error("Un secondo dito può sottrarre o rilasciare il joystick al dito proprietario.")
		quit(1)
		return
	var probe_owner_release := InputEventScreenTouch.new()
	probe_owner_release.index = 4
	probe_owner_release.position = Vector2(144, 72)
	probe_owner_release.pressed = false
	joystick_probe.call("_gui_input", probe_owner_release)
	if int(joystick_probe.get("active_touch")) != -1 or joystick_probe.get("direction") != Vector2.ZERO:
		push_error("Il rilascio del dito proprietario non azzera il joystick.")
		quit(1)
		return
	# A mouse press must not steal an active touch pointer; focus loss clears both.
	touch_press.pressed = true
	joystick_probe.call("_gui_input", touch_press)
	var mouse_press := InputEventMouseButton.new()
	mouse_press.button_index = MOUSE_BUTTON_LEFT
	mouse_press.pressed = true
	mouse_press.position = Vector2(72, 144)
	joystick_probe.call("_gui_input", mouse_press)
	if int(joystick_probe.get("active_touch")) != 4 or bool(joystick_probe.get("mouse_active")):
		push_error("L'input mouse può sottrarre la proprietà al dito attivo.")
		quit(1)
		return
	joystick_probe.call("_notification", Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	if int(joystick_probe.get("active_touch")) != -1 or bool(joystick_probe.get("mouse_active")) or joystick_probe.get("direction") != Vector2.ZERO:
		push_error("La perdita del focus non rilascia tutti gli input del joystick.")
		quit(1)
		return
	joystick_probe.free()
	print("Regression checkpoint: joystick sizing, pointer ownership, secondary-touch isolation and focus reset validated.")

	if not bool(world.get("y_sort_enabled")):
		push_error("Il mondo non applica il sorting verticale.")
		quit(1)
		return
	# Validate UI geometry across compact Android, landscape and desktop viewports.
	var hud_viewports: Array[Vector2] = [
		Vector2(360, 640),
		Vector2(360, 220),
		Vector2(360, 180),
		Vector2(389, 640),
		Vector2(389, 220),
		Vector2(390, 640),
		Vector2(519, 320),
		Vector2(520, 320),
		Vector2(640, 360),
		Vector2(720, 360),
		Vector2(752, 423),
		Vector2(759, 427),
		Vector2(760, 428),
		Vector2(854, 480),
		Vector2(800, 600),
		Vector2(1280, 720),
		Vector2(1920, 1080)
	]
	for hud_viewport in hud_viewports:
		var layout_issue := _hud_layout_issue(world, hud_viewport)
		if not layout_issue.is_empty():
			push_error("Layout HUD non valido a %s: %s." % [str(hud_viewport), layout_issue])
			quit(1)
			return
	print("Regression checkpoint: HUD geometry validated across %d target viewports." % hud_viewports.size())
	var safe_area_cases: Array[Dictionary] = [
		{"viewport":Vector2(519, 320), "insets":Vector4(24, 8, 36, 12)},
		{"viewport":Vector2(640, 360), "insets":Vector4(32, 12, 24, 18)},
		{"viewport":Vector2(360, 640), "insets":Vector4(18, 30, 18, 24)},
		{"viewport":Vector2(400, 720), "insets":Vector4(28, 12, 28, 12)},
		{"viewport":Vector2(360, 640), "insets":Vector4(60, 30, 60, 24)},
		{"viewport":Vector2(854, 480), "insets":Vector4(0, 24, 0, 10)}
	]
	for safe_case in safe_area_cases:
		var safe_viewport: Vector2 = safe_case["viewport"]
		var safe_insets: Vector4 = safe_case["insets"]
		var safe_issue := _hud_layout_issue(world, safe_viewport, safe_insets)
		if not safe_issue.is_empty():
			push_error("Layout HUD non valido con safe area %s su %s: %s." % [str(safe_insets), str(safe_viewport), safe_issue])
			quit(1)
			return
	print("Regression checkpoint: HUD geometry validated across %d viewports and %d simulated safe-area profiles." % [hud_viewports.size(), safe_area_cases.size()])

	# Validate display-space safe rectangles are converted to viewport-space insets.
	var portrait_insets: Vector4 = world.call("_safe_area_to_viewport_insets", Rect2i(100, 100, 1080, 2260), Vector2i(100, 50), Vector2i(1080, 2400), Vector2(360, 800))
	if not is_equal_approx(portrait_insets.x, 0.0) or not is_equal_approx(portrait_insets.y, 16.666667) or not is_equal_approx(portrait_insets.z, 0.0) or not is_equal_approx(portrait_insets.w, 30.0):
		push_error("La conversion della safe area portrait da coordinate display a viewport non è corretta: %s." % str(portrait_insets))
		quit(1)
		return
	var landscape_insets: Vector4 = world.call("_safe_area_to_viewport_insets", Rect2i(180, 50, 2240, 1020), Vector2i(100, 50), Vector2i(2400, 1080), Vector2(800, 360))
	if not is_equal_approx(landscape_insets.x, 26.666667) or not is_equal_approx(landscape_insets.y, 0.0) or not is_equal_approx(landscape_insets.z, 26.666667) or not is_equal_approx(landscape_insets.w, 20.0):
		push_error("La conversione della safe area landscape con notch laterale non è corretta: %s." % str(landscape_insets))
		quit(1)
		return
	var invalid_insets: Vector4 = world.call("_safe_area_to_viewport_insets", Rect2i(0, 0, 10, 10), Vector2i.ZERO, Vector2i.ZERO, Vector2(360, 640))
	if invalid_insets != Vector4.ZERO:
		push_error("La conversione safe area deve ignorare finestre con dimensioni non valide.")
		quit(1)
		return
	print("Regression checkpoint: display-to-viewport safe-area conversion validated for portrait, landscape and invalid-window cases.")
	# The archive shares its card and note content in one scroll surface. Its
	# minimum height must contract on short landscape screens rather than force
	# the archive header or close button outside the anchored panel.
	var archive_panel_probe := world.get("notebook_panel") as PanelContainer
	var archive_scroll_probe := archive_panel_probe.find_child("ArchiveScroll", true, false) as ScrollContainer if archive_panel_probe != null else null
	if archive_scroll_probe == null:
		push_error("L’archivio non espone il contenitore di scorrimento atteso.")
		quit(1)
		return
	var archive_close_button_probe := archive_panel_probe.find_child("ArchiveCloseButton", true, false) as Button
	if archive_close_button_probe == null or archive_close_button_probe.custom_minimum_size.x < 88.0 or archive_close_button_probe.custom_minimum_size.y < 44.0:
		push_error("Il pulsante di chiusura dell’archivio non mantiene un bersaglio touch minimo di 88×44 px.")
		quit(1)
		return
	for archive_viewport in [Vector2(519, 320), Vector2(640, 360), Vector2(854, 480), Vector2(360, 640), Vector2(1280, 720)]:
		archive_panel_probe.call("_layout_archive_for_viewport", archive_viewport)
		var expected_scroll_height := clampf(maxf(archive_viewport.y, 180.0) * 0.38, 72.0, 190.0)
		if not is_equal_approx(archive_scroll_probe.custom_minimum_size.y, expected_scroll_height) or archive_scroll_probe.custom_minimum_size.y > archive_viewport.y * 0.4:
			push_error("L’altezza minima dello scroll archivio non si adatta al viewport %s." % str(archive_viewport))
			quit(1)
			return
	archive_panel_probe.call("_layout_archive_for_viewport", archive_panel_probe.get_viewport_rect().size)
	world.call("_layout_hud_for_viewport", Vector2(853, 480))
	var landscape_hint := world.get("hud_hint_panel") as PanelContainer
	var landscape_joystick := world.get("hud_joystick") as Control
	if landscape_hint.offset_bottom != -14.0 or landscape_joystick.offset_right != 156.0:
		push_error("Il layout HUD landscape non ripristina le dimensioni previste dopo il viewport compatto.")
		quit(1)
		return
	if not world.has_method("_draw_square_paving"):
		push_error("La piazza non inizializza il proprio passaggio di pavimentazione.")
		quit(1)
		return
	var plaza_texture := load("res://art/plaza_paving.svg") as Texture2D
	if plaza_texture == null or plaza_texture.get_width() != 880 or plaza_texture.get_height() != 310:
		push_error("La texture illustrata della pavimentazione della piazza non è caricabile o ha proporzioni inattese.")
		quit(1)
		return
	var bar_facade_texture := load("res://art/bar_facade_plaster.svg") as Texture2D
	if bar_facade_texture == null or bar_facade_texture.get_width() != 360 or bar_facade_texture.get_height() != 230:
		push_error("La texture illustrata dell'intonaco del bar non è caricabile o ha proporzioni inattese.")
		quit(1)
		return
	var bar_roof_texture := load("res://art/bar_roof_tiles.svg") as Texture2D
	if bar_roof_texture == null or bar_roof_texture.get_width() != 384 or bar_roof_texture.get_height() != 48:
		push_error("La texture illustrata delle tegole del bar non è caricabile o ha proporzioni inattese.")
		quit(1)
		return
	var bar_door_texture := load("res://art/bar_door_wood.svg") as Texture2D
	if bar_door_texture == null or bar_door_texture.get_width() != 108 or bar_door_texture.get_height() != 164:
		push_error("La texture illustrata del legno della porta del bar non è caricabile o ha proporzioni inattese.")
		quit(1)
		return
	var bar_threshold_texture := load("res://art/bar_threshold_stone.svg") as Texture2D
	if bar_threshold_texture == null or bar_threshold_texture.get_width() != 140 or bar_threshold_texture.get_height() != 14:
		push_error("La texture illustrata della soglia in pietra del bar non è caricabile o ha proporzioni inattese.")
		quit(1)
		return
	var bar_lintel_texture := load("res://art/bar_lintel_stone.svg") as Texture2D
	if bar_lintel_texture == null or bar_lintel_texture.get_width() != 140 or bar_lintel_texture.get_height() != 20:
		push_error("La texture dell'architrave in pietra del bar non è caricabile o ha proporzioni inattese.")
		quit(1)
		return
	var bar_lintel_image := bar_lintel_texture.get_image()
	if bar_lintel_image == null or bar_lintel_image.is_empty() or bar_lintel_image.get_pixel(70, 10).a < 0.9:
		push_error("La texture dell'architrave in pietra del bar è vuota o non contiene materiale al centro.")
		quit(1)
		return
	if not world.has_method("_building_door_lintel_rect"):
		push_error("La geometria dell'architrave non è disponibile per il controllo.")
		quit(1)
		return
	var bar_lintel_rect: Rect2 = world.call("_building_door_lintel_rect", Rect2(1090, 480, 360, 230))
	if bar_lintel_rect.position != Vector2(1235, 618) or bar_lintel_rect.size != Vector2(70, 10):
		push_error("L'architrave del bar non è allineato al vano porta esistente.")
		quit(1)
		return
	if not is_equal_approx(bar_lintel_rect.size.x / bar_lintel_rect.size.y, float(bar_lintel_texture.get_width()) / float(bar_lintel_texture.get_height())):
		push_error("La texture dell'architrave verrebbe deformata.")
		quit(1)
		return
	if not world.has_method("_building_door_threshold_rect"):
		push_error("La geometria della soglia non è disponibile per il controllo.")
		quit(1)
		return
	var bar_threshold_rect: Rect2 = world.call("_building_door_threshold_rect", Rect2(1090, 480, 360, 230))
	if bar_threshold_rect.position != Vector2(1235, 710) or bar_threshold_rect.size != Vector2(70, 7):
		push_error("La soglia del bar non è allineata al vano porta esistente.")
		quit(1)
		return
	if not is_equal_approx(bar_threshold_rect.size.x / bar_threshold_rect.size.y, float(bar_threshold_texture.get_width()) / float(bar_threshold_texture.get_height())):
		push_error("La texture della soglia verrebbe deformata.")
		quit(1)
		return
	var bar_threshold_image := bar_threshold_texture.get_image()
	if bar_threshold_image == null or bar_threshold_image.is_empty() or bar_threshold_image.get_pixel(70, 7).a < 0.9:
		push_error("La texture della soglia in pietra del bar è vuota o non contiene il materiale al centro.")
		quit(1)
		return
	var bar_window_texture := load("res://art/bar_window_glass.svg") as Texture2D
	if bar_window_texture == null or bar_window_texture.get_width() != 48 or bar_window_texture.get_height() != 62:
		push_error("La texture illustrata del vetro delle finestre del bar non è caricabile o ha proporzioni inattese.")
		quit(1)
		return
	if not world.has_method("_building_window_rect"):
		push_error("La geometria delle finestre non è disponibile per verificare il materiale illustrato.")
		quit(1)
		return
	var bar_window_rect: Rect2 = world.call("_building_window_rect", Rect2(1090, 480, 360, 230), 0.0)
	if bar_window_rect.position != Vector2(1124, 568) or bar_window_rect.size != Vector2(48, 62):
		push_error("La prima finestra del bar non mantiene la geometria prevista per il vetro illustrato.")
		quit(1)
		return
	if not is_equal_approx(bar_window_rect.size.x / bar_window_rect.size.y, float(bar_window_texture.get_width()) / float(bar_window_texture.get_height())):
		push_error("La texture del vetro delle finestre del bar verrebbe deformata.")
		quit(1)
		return
	var bar_window_image := bar_window_texture.get_image()
	if bar_window_image == null or bar_window_image.is_empty() or bar_window_image.get_pixel(24, 31).a < 0.9:
		push_error("La texture del vetro delle finestre del bar è vuota o non contiene il materiale al centro.")
		quit(1)
		return
	var bar_door_image := bar_door_texture.get_image()
	if bar_door_image == null or bar_door_image.is_empty() or bar_door_image.get_pixel(54, 82).a < 0.9:
		push_error("La texture del legno della porta del bar è vuota o non contiene il materiale al centro.")
		quit(1)
		return
	if not world.has_method("_building_door_rect"):
		push_error("La geometria della porta non è esposta al controllo di coerenza con la texture.")
		quit(1)
		return
	var bar_door_rect: Rect2 = world.call("_building_door_rect", Rect2(1090, 480, 360, 230))
	if bar_door_rect.position != Vector2(1243, 628) or bar_door_rect.size != Vector2(54, 82):
		push_error("La porta del bar non mantiene l'apertura prevista per il materiale illustrato.")
		quit(1)
		return
	if not is_equal_approx(bar_door_rect.size.x / bar_door_rect.size.y, float(bar_door_texture.get_width()) / float(bar_door_texture.get_height())):
		push_error("La texture del legno verrebbe deformata nell'apertura della porta del bar.")
		quit(1)
		return
	var plaza_points: PackedVector2Array = world.call("_square_paving_points")
	if plaza_points.size() != 4 or plaza_points[0] != Vector2(940, 720) or plaza_points[2] != Vector2(1780, 1030):
		push_error("La superficie della piazza non mantiene il perimetro previsto.")
		quit(1)
		return
	var prop_count := 0
	for child in world.get_children():
		if child.is_in_group("world_props"):
			prop_count += 1
	var prop_kinds: Dictionary = {}
	for child in world.get_children():
		if child.is_in_group("world_props"):
			var kind := str(child.get("prop_kind"))
			prop_kinds[kind] = int(prop_kinds.get(kind, 0)) + 1
	if prop_count != 42:
		push_error("Numero di props Y-sortable inatteso: %d." % prop_count)
		quit(1)
		return
	for required_kind in ["planter", "bicycle", "noticeboard", "mailbox", "crate", "trash_bin", "awning", "flowerbed", "fence", "clothesline", "street_sign"]:
		if int(prop_kinds.get(required_kind, 0)) <= 0:
			push_error("Manca il nuovo prop ambientale: " + required_kind)
			quit(1)
			return
	var awning_prop: Node2D
	for child in world.get_children():
		if child.is_in_group("world_props") and str(child.get("prop_kind")) == "awning":
			awning_prop = child
			break
	if awning_prop == null:
		push_error("La piazza non contiene una tenda da sole animabile.")
		quit(1)
		return
	var animated_prop_phases: Array[float] = []
	for child in world.get_children():
		if child.is_in_group("world_props") and str(child.get("prop_kind")) in ["tree", "flowerbed", "clothesline", "awning"]:
			animated_prop_phases.append(float(child.get("sway_phase")))
	if animated_prop_phases.size() < 4:
		push_error("Non sono presenti abbastanza props ambientali animati per una verifica delle fasi.")
		quit(1)
		return
	for phase_index in range(1, animated_prop_phases.size()):
		if is_equal_approx(animated_prop_phases[0], animated_prop_phases[phase_index]):
			push_error("Le animazioni ambientali partono tutte sincronizzate invece di avere fasi spaziali distinte.")
			quit(1)
			return
	var initial_awning_phase := float(awning_prop.get("sway_phase"))
	awning_prop.call("_process", 0.5)
	var awning_phase_delta := fposmod(float(awning_prop.get("sway_phase")) - initial_awning_phase, TAU)
	if awning_phase_delta <= 0.0:
		push_error("Il movimento leggero delle tende da sole non avanza.")
		quit(1)
		return

	var player: CharacterBody2D = world.get("player")
	if player == null or (player.collision_mask & 1) == 0:
		push_error("Il protagonista non collide con il layer del mondo e degli NPC.")
		quit(1)
		return
	var player_collision: CollisionShape2D
	for player_child in player.get_children():
		if player_child is CollisionShape2D:
			player_collision = player_child
			break
	var player_capsule := player_collision.shape as CapsuleShape2D if player_collision != null else null
	if player_capsule == null or not is_equal_approx(player_capsule.radius, 11.0) or player_capsule.height < 22.0:
		push_error("La capsula del protagonista non mantiene una forma e un raggio validi.")
		quit(1)
		return
	await physics_frame
	var collision_test_npcs: Array = world.get("npcs")
	var barista_body: Node2D = collision_test_npcs[0]
	player.global_position = barista_body.global_position + Vector2(-40, 0)
	await physics_frame
	if not player.test_move(player.global_transform, Vector2(40, 0)):
		push_error("Il movimento di prova attraversa la collisione fisica del barista.")
		quit(1)
		return
	player.global_position = Vector2(55, 1100)
	await physics_frame
	if not player.test_move(player.global_transform, Vector2(-80, 0)):
		push_error("Il movimento di prova attraversa il limite fisico occidentale del mondo.")
		quit(1)
		return
	player.position = Vector2(445, 530)
	await physics_frame
	# Both stone bridges must cross the river; the water and banks must block
	# equivalent shortcuts immediately beside the bridge decks.
	for bridge_y in [1351.0, 1761.0]:
		player.global_position = Vector2(1030, bridge_y)
		await physics_frame
		if player.test_move(player.global_transform, Vector2(900, 0)):
			push_error("Il ponte a y=%s non consente l'attraversamento fisico del fiume da ovest." % str(bridge_y))
			quit(1)
			return
		player.global_position = Vector2(1930, bridge_y)
		await physics_frame
		if player.test_move(player.global_transform, Vector2(-900, 0)):
			push_error("Il ponte a y=%s non consente l'attraversamento fisico del fiume da est." % str(bridge_y))
			quit(1)
			return
	for blocked_y in [1400.0, 1810.0]:
		player.global_position = Vector2(1030, blocked_y)
		await physics_frame
		if not player.test_move(player.global_transform, Vector2(900, 0)):
			push_error("L'acqua o l'argine a y=%s non blocca un attraversamento fuori dai ponti da ovest." % str(blocked_y))
			quit(1)
			return
		player.global_position = Vector2(1930, blocked_y)
		await physics_frame
		if not player.test_move(player.global_transform, Vector2(-900, 0)):
			push_error("L'acqua o l'argine a y=%s non blocca un attraversamento fuori dai ponti da est." % str(blocked_y))
			quit(1)
			return
	player.global_position = Vector2(445, 530)
	await physics_frame
	# Every accessible building must expose a physically traversable doorway.
	# The same probe also checks that the adjacent wall jamb still blocks movement.
	var doorway_cases := [
		{"id": "darkroom", "center": 445.0, "inside_y": 390.0, "outside_y": 510.0, "entry_delta": -120.0},
		{"id": "square", "center": 1270.0, "inside_y": 640.0, "outside_y": 790.0, "entry_delta": -140.0},
		{"id": "station", "center": 2530.0, "inside_y": 370.0, "outside_y": 480.0, "entry_delta": -120.0},
		{"id": "house", "center": 675.0, "inside_y": 1680.0, "outside_y": 1750.0, "entry_delta": -120.0},
		{"id": "cinema", "center": 2595.0, "inside_y": 1510.0, "outside_y": 1590.0, "entry_delta": -80.0}
	]
	for doorway in doorway_cases:
		var doorway_center := float(doorway["center"])
		var doorway_y := float(doorway["inside_y"])
		player.global_position = Vector2(doorway_center, doorway_y + 20.0)
		await physics_frame
		if player.test_move(player.global_transform, Vector2(0, 60)):
			push_error("Il vano porta di %s è bloccato da una collisione del muro." % str(doorway["id"]))
			quit(1)
			return
		player.global_position = Vector2(doorway_center + 30.0, doorway_y + 20.0)
		await physics_frame
		if not player.test_move(player.global_transform, Vector2(0, 60)):
			push_error("Lo stipite del vano %s non blocca il passaggio fuori asse." % str(doorway["id"]))
			quit(1)
			return
		world.set("current_room", str(doorway["id"]))
		player.global_position = Vector2(doorway_center, doorway_y + 58.0)
		if not bool(world.call("_is_near_room_exit")):
			push_error("La soglia di uscita di %s non viene riconosciuta." % str(doorway["id"]))
			quit(1)
			return
		player.global_position = Vector2(doorway_center + 39.0, doorway_y + 58.0)
		if bool(world.call("_is_near_room_exit")):
			push_error("L'uscita di %s si attiva fuori dalla larghezza utile del vano." % str(doorway["id"]))
			quit(1)
			return
		var outside_y := float(doorway["outside_y"])
		var entry_delta := float(doorway["entry_delta"])
		player.global_position = Vector2(doorway_center, outside_y + 20.0)
		await physics_frame
		if player.test_move(player.global_transform, Vector2(0, entry_delta)):
			push_error("L'ingresso fisico centrale di %s è bloccato." % str(doorway["id"]))
			quit(1)
			return
		player.global_position = Vector2(doorway_center + 45.0, outside_y + 20.0)
		await physics_frame
		if not player.test_move(player.global_transform, Vector2(0, entry_delta)):
			push_error("Lo stipite di %s non blocca l'ingresso fuori asse." % str(doorway["id"]))
			quit(1)
			return
	world.set("current_room", "")
	player.global_position = Vector2(445, 530)
	await physics_frame
	player.velocity = Vector2(180, 0)
	player.call("set_touch_direction", Vector2.RIGHT)
	player.call("set_input_locked", true)
	if player.velocity != Vector2.ZERO or player.get("touch_direction") != Vector2.ZERO:
		push_error("Il blocco del dialogo non azzera immediatamente velocità e input touch residui.")
		quit(1)
		return
	player.call("set_touch_direction", Vector2.LEFT)
	if player.get("touch_direction") != Vector2.ZERO:
		push_error("Il joystick può accumulare movimento mentre il dialogo blocca il protagonista.")
		quit(1)
		return
	player.call("set_input_locked", false)
	player.call("set_touch_direction", Vector2.ZERO)
	var player_art := player.get_node_or_null("CharacterSprite") as AnimatedSprite2D
	if player_art == null or player_art.sprite_frames.get_frame_count("walk_down") != 4:
		push_error("Il protagonista non carica lo spritesheet direzionale.")
		quit(1)
		return
	var player_shadow := player.get_node_or_null("CharacterShadow") as Polygon2D
	if player_shadow == null or player_shadow.polygon.size() != 12 or player_shadow.get_index() >= player_art.get_index():
		push_error("L'ombra del protagonista manca, è incompleta o viene disegnata sopra lo sprite.")
		quit(1)
		return
	var river_water_art := world.get_node_or_null("RiverWaterArt")
	if river_water_art == null:
		push_error("L'animazione ambientale del fiume non viene inizializzata.")
		quit(1)
		return
	var initial_wave_phase := float(river_water_art.get("wave_phase"))
	river_water_art.call("_process", 0.5)
	if float(river_water_art.get("wave_phase")) <= initial_wave_phase:
		push_error("Il moto delle increspature del fiume non avanza.")
		quit(1)
		return
	var river_plate_art := world.get_node_or_null("RiverPlateArt")
	if river_plate_art == null or int(river_plate_art.get("plate_stage")) != 0:
		push_error("La lastra del lungofiume non viene inizializzata come elemento ambientale.")
		quit(1)
		return
	var cinema_beam_art := world.get_node_or_null("CinemaProjectorBeamArt")
	if cinema_beam_art == null:
		push_error("Il fascio animato del proiettore non viene inizializzato nel cinema.")
		quit(1)
		return
	var initial_beam_phase := float(cinema_beam_art.get("beam_phase"))
	cinema_beam_art.call("_process", 0.5)
	if float(cinema_beam_art.get("beam_phase")) <= initial_beam_phase:
		push_error("La fase del fascio luminoso del cinema non avanza.")
		quit(1)
		return
	var cinema_screen_art := world.get_node_or_null("CinemaProjectionScreenArt")
	if cinema_screen_art == null or int(cinema_screen_art.get("reel_stage")) != 0:
		push_error("Lo schermo del cinema non riflette lo stato iniziale della bobina.")
		quit(1)
		return
	var station_timetable_art := world.get_node_or_null("StationTimetableArt")
	if station_timetable_art == null or bool(station_timetable_art.get("clue_found")):
		push_error("Il tabellone della stazione non parte dallo stato ufficiale.")
		quit(1)
		return
	var house_receipt_art := world.get_node_or_null("HouseReceiptArt")
	if house_receipt_art == null or bool(house_receipt_art.get("memory_revealed")):
		push_error("La ricevuta della casa non parte nello stato sigillato.")
		quit(1)
		return
	station_timetable_art.call("set_clue_found", true)
	if not bool(station_timetable_art.get("clue_found")):
		push_error("Il tabellone non registra la scoperta del segno inciso.")
		quit(1)
		return
	station_timetable_art.call("set_clue_found", false)
	house_receipt_art.call("set_memory_revealed", true)
	if not bool(house_receipt_art.get("memory_revealed")):
		push_error("La ricevuta non passa allo stato rivelato.")
		quit(1)
		return
	house_receipt_art.call("set_memory_revealed", false)
	var initial_screen_phase := float(cinema_screen_art.get("screen_phase"))
	cinema_screen_art.call("_process", 0.5)
	if float(cinema_screen_art.get("screen_phase")) <= initial_screen_phase:
		push_error("La pulsazione dello schermo del cinema non avanza.")
		quit(1)
		return
	var world_npcs: Array = world.get("npcs")
	var barista_art := world_npcs[0].get_node_or_null("CharacterSprite") as Sprite2D
	var photographer_art := world_npcs[1].get_node_or_null("CharacterSprite") as Sprite2D
	var station_clerk_art := world_npcs[2].get_node_or_null("CharacterSprite") as Sprite2D
	if world_npcs.size() != 3 or barista_art == null or photographer_art == null or station_clerk_art == null or barista_art.texture != photographer_art.texture or photographer_art.texture != station_clerk_art.texture or barista_art.region_rect.position.x == photographer_art.region_rect.position.x or station_clerk_art.region_rect.position.x == photographer_art.region_rect.position.x:
		push_error("Barista e fotografa non caricano sprite distinti dal foglio NPC.")
		quit(1)
		return
	for npc in world_npcs:
		var npc_shadow := npc.get_node_or_null("CharacterShadow") as Polygon2D
		var npc_sprite := npc.get_node_or_null("CharacterSprite") as Sprite2D
		if npc_shadow == null or npc_sprite == null or npc_shadow.polygon.size() != 12 or npc_shadow.get_index() >= npc_sprite.get_index():
			push_error("Un NPC non ha un'ombra ellittica correttamente ordinata sotto lo sprite.")
			quit(1)
			return

	var expected_npc_ids := ["barista", "photographer", "station_clerk"]
	for index in range(world_npcs.size()):
		var identity_art := world_npcs[index].get_node_or_null("CharacterSprite/IdentityAccessories") as Node2D
		if identity_art == null or str(identity_art.get("character_id")) != str(expected_npc_ids[index]):
			push_error("Un personaggio non riceve i propri dettagli illustrati distintivi.")
			quit(1)
			return
		var accessory_phase := float(identity_art.get("detail_phase"))
		identity_art.call("_process", 0.4)
		if float(identity_art.get("detail_phase")) <= accessory_phase:
			push_error("La fase dei dettagli dei personaggi non avanza.")
			quit(1)
			return
	var town_glow_count := 0
	for index in range(4):
		var lamp_glow := world.get_node_or_null("TownLampGlow_%d" % index)
		if lamp_glow == null:
			push_error("Manca un alone animato per uno dei lampioni principali.")
			quit(1)
			return
		var glow_phase := float(lamp_glow.get("light_phase"))
		lamp_glow.call("_process", 0.5)
		if float(lamp_glow.get("light_phase")) <= glow_phase:
			push_error("La pulsazione dei lampioni non avanza.")
			quit(1)
			return
		town_glow_count += 1
	if town_glow_count != 4:
		push_error("Il numero di punti luce del paese non coincide con i lampioni previsti.")
		quit(1)
		return
	player.call("set_touch_direction", Vector2.RIGHT)
	if player.get("touch_direction") != Vector2.RIGHT:
		push_error("Il joystick non trasferisce la direzione al controller.")
		quit(1)
		return
	player.call("_update_pose", Vector2.RIGHT, 0.1)
	if player.get("facing") != Vector2.RIGHT or not bool(player.get("is_walking")) or player_art.animation != "walk_right":
		push_error("Il controller non orienta il protagonista e non attiva la camminata verso destra.")
		quit(1)
		return
	var walking_phase: float = player.get("step_phase")
	if walking_phase <= 0.0:
		push_error("Il ciclo di camminata non avanza.")
		quit(1)
		return
	player.call("set_touch_direction", Vector2.ZERO)
	player.call("_update_pose", Vector2.ZERO, 0.1)
	if bool(player.get("is_walking")) or float(player.get("step_phase")) != 0.0:
		push_error("Il controller non torna allo stato idle al rilascio del joystick.")
		quit(1)
		return
	player.call("_update_pose", Vector2.UP, 0.1)
	if player.get("facing") != Vector2.UP:
		push_error("Il controller non aggiorna la posa verso l'alto.")
		quit(1)
		return
	player.call("_update_pose", Vector2.LEFT, 0.1)
	if player.get("facing") != Vector2.LEFT:
		push_error("Il controller non aggiorna la posa verso sinistra.")
		quit(1)
		return
	player.call("_update_pose", Vector2.DOWN, 0.1)
	if player.get("facing") != Vector2.DOWN:
		push_error("Il controller non aggiorna la posa verso il basso.")
		quit(1)
		return
	player.call("_update_pose", Vector2(1.0, 1.0), 0.1)
	if player.get("facing") != Vector2.DOWN:
		push_error("La diagonale non usa una direzione cardinale stabile.")
		quit(1)
		return
	player.call("_update_pose", Vector2.ZERO, 0.1)
	var initial_idle_y := player_art.position.y
	player.call("_update_pose", Vector2.ZERO, 0.25)
	if is_equal_approx(float(player_art.position.y), initial_idle_y):
		push_error("Il protagonista non presenta il minimo movimento respiratorio in idle.")
		quit(1)
		return
	player.call("_update_pose", Vector2.RIGHT, 0.12)
	if player_art.position.y >= -41.0 or player_shadow.scale.x <= 0.0:
		push_error("Il movimento del protagonista non aggiorna la posa e l'ombra di contatto.")
		quit(1)
		return
	player.call("_update_pose", Vector2.ZERO, 0.1)
	var idle_test_npcs: Array = world.get("npcs")
	if idle_test_npcs.size() != 3:
		push_error("Il cast principale non contiene i tre personaggi previsti.")
		quit(1)
		return
	for npc in idle_test_npcs:
		var npc_body: StaticBody2D
		for npc_child in npc.get_children():
			if npc_child is StaticBody2D:
				npc_body = npc_child
				break
		var npc_collision: CollisionShape2D
		if npc_body != null:
			for body_child in npc_body.get_children():
				if body_child is CollisionShape2D:
					npc_collision = body_child
					break
		var npc_circle := npc_collision.shape as CircleShape2D if npc_collision != null else null
		if npc_body == null or npc_collision == null or npc_circle == null or not is_equal_approx(npc_circle.radius, 12.0) or (npc_body.collision_layer & 1) == 0:
			push_error("Un NPC non espone una collisione circolare valida sul layer del mondo.")
			quit(1)
			return
		var npc_sprite := npc.get_node_or_null("CharacterSprite") as Sprite2D
		var npc_shadow := npc.get_node_or_null("CharacterShadow") as Polygon2D
		var initial_npc_y := npc_sprite.position.y if npc_sprite != null else 0.0
		var initial_npc_x := npc_sprite.position.x if npc_sprite != null else 0.0
		var initial_npc_rotation := npc_sprite.rotation if npc_sprite != null else 0.0
		npc.call("_process", 0.35)
		if npc_sprite == null or npc_shadow == null or is_equal_approx(npc_sprite.position.y, initial_npc_y) or is_equal_approx(npc_sprite.position.x, initial_npc_x) or is_equal_approx(npc_sprite.rotation, initial_npc_rotation):
			push_error("Un personaggio non aggiorna respirazione, spostamento o gesto idle.")
			quit(1)
			return
	var npc_idle_phases: Array[float] = []
	for npc in idle_test_npcs:
		npc_idle_phases.append(float(npc.get("idle_phase")))
	# Independent phase seeds are the stable invariant. Comparing a single
	# sampled sprite position is flaky because distinct sine waves can coincide.
	if absf(npc_idle_phases[0] - npc_idle_phases[1]) < 0.1 or absf(npc_idle_phases[1] - npc_idle_phases[2]) < 0.1 or absf(npc_idle_phases[0] - npc_idle_phases[2]) < 0.1:
		push_error("I tre NPC non hanno fasi iniziali indipendenti per le micro-animazioni.")
		quit(1)
		return

	var joystick := Control.new()
	joystick.set_script(preload("res://scripts/virtual_joystick.gd"))
	joystick.size = Vector2(158, 168)
	root.add_child(joystick)
	await process_frame
	var first_touch := InputEventScreenTouch.new()
	first_touch.index = 3
	first_touch.pressed = true
	first_touch.position = Vector2(79, 84)
	joystick.call("_gui_input", first_touch)
	var second_drag := InputEventScreenDrag.new()
	second_drag.index = 4
	second_drag.position = Vector2(140, 84)
	joystick.call("_gui_input", second_drag)
	if joystick.get("direction") != Vector2.ZERO:
		push_error("Il joystick ha accettato il trascinamento di un dito non proprietario.")
		quit(1)
		return
	var owner_drag := InputEventScreenDrag.new()
	owner_drag.index = 3
	owner_drag.position = Vector2(140, 84)
	joystick.call("_gui_input", owner_drag)
	var joystick_direction: Vector2 = joystick.get("direction")
	if joystick_direction.x < 0.95 or absf(joystick_direction.y) > 0.05:
		push_error("Il joystick non aggiorna correttamente la direzione del dito attivo.")
		quit(1)
		return
	var joystick_owner_release := InputEventScreenTouch.new()
	joystick_owner_release.index = 3
	joystick_owner_release.pressed = false
	joystick_owner_release.position = Vector2(140, 84)
	joystick.call("_gui_input", joystick_owner_release)
	if joystick.get("direction") != Vector2.ZERO or int(joystick.get("active_touch")) != -1:
		push_error("Il joystick non si azzera al rilascio del dito proprietario.")
		quit(1)
		return
	var interrupted_touch := InputEventScreenTouch.new()
	interrupted_touch.index = 6
	interrupted_touch.pressed = true
	interrupted_touch.position = Vector2(79, 84)
	joystick.call("_gui_input", interrupted_touch)
	var interrupted_drag := InputEventScreenDrag.new()
	interrupted_drag.index = 6
	interrupted_drag.position = Vector2(20, 84)
	joystick.call("_gui_input", interrupted_drag)
	if joystick.get("direction") == Vector2.ZERO:
		push_error("Il test non ha attivato il joystick prima dell'interruzione.")
		quit(1)
		return
	joystick.call("_notification", Control.NOTIFICATION_WM_WINDOW_FOCUS_OUT)
	if joystick.get("direction") != Vector2.ZERO or int(joystick.get("active_touch")) != -1:
		push_error("Il joystick non si azzera quando la finestra perde il focus.")
		quit(1)
		return
	interrupted_touch.index = 7
	joystick.call("_gui_input", interrupted_touch)
	interrupted_drag.index = 7
	joystick.call("_gui_input", interrupted_drag)
	joystick.call("_notification", Control.NOTIFICATION_APPLICATION_FOCUS_OUT)
	if joystick.get("direction") != Vector2.ZERO or int(joystick.get("active_touch")) != -1:
		push_error("Il joystick non si azzera quando l'applicazione perde il focus.")
		quit(1)
		return
	joystick.queue_free()

	if int(world.get("photo_stage")) != 0:
		push_error("La sequenza fotografica non parte dallo stato iniziale.")
		quit(1)
		return
	var darkroom_art: Node2D = world.get("darkroom_art")
	if darkroom_art == null or int(darkroom_art.get("photo_stage")) != 0:
		push_error("L'interno illustrato della camera oscura non viene inizializzato.")
		quit(1)
		return
	var initial_darkroom_ambience := float(darkroom_art.get("ambience_phase"))
	darkroom_art.call("_process", 0.5)
	if float(darkroom_art.get("ambience_phase")) <= initial_darkroom_ambience:
		push_error("La luce di sicurezza e i riflessi dei bagni non aggiornano la loro fase ambientale.")
		quit(1)
		return

	var keyboard_journal := InputEventKey.new()
	keyboard_journal.physical_keycode = KEY_J
	keyboard_journal.pressed = true
	world.call("_unhandled_input", keyboard_journal)
	var journal_panel: PanelContainer = world.get("notebook_panel")
	if not journal_panel.visible:
		push_error("L'archivio fotografico non si apre.")
		quit(1)
		return
	if not bool(player.get("input_locked")):
		push_error("Aprire l'archivio non sospende il movimento del protagonista.")
		quit(1)
		return
	if bool(world.get("hud_hint_panel").visible) or bool(world.get("hud_joystick").visible) or bool(world.get("interact_button").visible):
		push_error("I controlli di esplorazione restano visibili sopra l'archivio aperto.")
		quit(1)
		return
	world.call("_interact")
	if str(world.get("current_room")) != "" or bool(world.get("dialogue_panel").visible):
		push_error("Un'interazione di gioco resta attiva mentre l'archivio è aperto.")
		quit(1)
		return
	keyboard_journal = InputEventKey.new()
	keyboard_journal.physical_keycode = KEY_J
	keyboard_journal.pressed = true
	world.call("_unhandled_input", keyboard_journal)
	if journal_panel.visible or bool(player.get("input_locked")):
		push_error("Il tasto J non chiude l'archivio e non ripristina il movimento del protagonista.")
		quit(1)
		return
	if not bool(world.get("hud_hint_panel").visible) or not bool(world.get("hud_joystick").visible) or not bool(world.get("interact_button").visible):
		push_error("Chiudere l'archivio non ripristina i controlli di esplorazione.")
		quit(1)
		return
	world.call("_toggle_notebook")
	if not journal_panel.visible or not bool(player.get("input_locked")):
		push_error("Riaprire l'archivio non ripristina il blocco del movimento.")
		quit(1)
		return
	var keyboard_cancel := InputEventKey.new()
	keyboard_cancel.physical_keycode = KEY_ESCAPE
	keyboard_cancel.pressed = true
	world.call("_unhandled_input", keyboard_cancel)
	if journal_panel.visible or bool(player.get("input_locked")):
		push_error("ESC non chiude l'archivio e non ripristina il movimento.")
		quit(1)
		return
	world.call("_toggle_notebook")
	if not journal_panel.visible or not bool(player.get("input_locked")):
		push_error("Riaprire l'archivio dopo ESC non ripristina il blocco del movimento.")
		quit(1)
		return
	var archive_close_button: Button
	for candidate in journal_panel.find_children("*", "Button", true, false):
		if candidate is Button and (candidate as Button).text == "CHIUDI":
			archive_close_button = candidate as Button
			break
	if archive_close_button == null:
		push_error("Il pulsante CHIUDI dell'archivio non è disponibile.")
		quit(1)
		return
	archive_close_button.pressed.emit()
	if journal_panel.visible or bool(player.get("input_locked")) or not bool(world.get("hud_joystick").visible):
		push_error("Il pulsante CHIUDI non ripristina il gioco e i controlli.")
		quit(1)
		return
	world.call("_toggle_notebook")
	world.call("_notification", Node.NOTIFICATION_WM_GO_BACK_REQUEST)
	if journal_panel.visible or bool(player.get("input_locked")) or not bool(world.get("hud_joystick").visible):
		push_error("Il comando Indietro di Android non chiude l'archivio e non ripristina il gioco.")
		quit(1)
		return
	world.call("_toggle_notebook")
	var archive_scroll := journal_panel.find_child("ArchiveScroll", true, false) as ScrollContainer
	var archive_scroll_content := journal_panel.find_child("ArchiveScrollContent", true, false) as VBoxContainer
	var archive_notes_label := journal_panel.find_child("ArchiveNotes", true, false) as Label
	if archive_scroll == null or archive_scroll_content == null or archive_notes_label == null or archive_scroll.get_child_count() != 1 or archive_notes_label.get_parent() != archive_scroll_content:
		push_error("Le note dell'archivio non condividono l'area scorrevole con le schede su viewport compatti.")
		quit(1)
		return
	var initial_archive_entries: Array = journal_panel.call("get_entry_ids")
	if not initial_archive_entries.is_empty():
		push_error("L'archivio mostra fotografie non ancora scoperte.")
		quit(1)
		return

	for expected_stage in range(1, 4):
		world.call("_advance_photo_process")
		if int(world.get("photo_stage")) != expected_stage:
			push_error("Avanzamento fotografico errato: atteso %d." % expected_stage)
			quit(1)
			return

	var saved_notes: Array = world.get("notes")
	var journal: Label = world.get("notebook_label")
	if not journal.text.contains("corriera"):
		push_error("L'indizio non è visibile nel taccuino.")
		quit(1)
		return
	if saved_notes.size() != 1 or not str(saved_notes[0]).contains("corriera"):
		push_error("L'indizio narrativo non è stato registrato una sola volta.")
		quit(1)
		return
	if DisplayServer.get_name() != "headless":
		if darkroom_art.get("photo_stage") != 3:
			push_error("La stampa illustrata non segue l'avanzamento della sequenza fotografica.")
			quit(1)
			return
	var photo_archive_entries: Array = journal_panel.call("get_entry_ids")
	if not photo_archive_entries.has("photo_18_10"):
		push_error("La fotografia sviluppata non compare nell'archivio illustrato.")
		quit(1)
		return
	if str(journal_panel.call("get_entry_record_type", "photo_18_10")) != "OSSERVATO":
		push_error("La stampa non è classificata come fatto osservato.")
		quit(1)
		return
	if not str(saved_notes[0]).begins_with("OSSERVATO · CAMERA OSCURA"):
		push_error("L'appunto fotografico non dichiara la propria natura osservativa.")
		quit(1)
		return
	var archive_entries_container := journal_panel.find_child("ArchiveEntries", true, false) as VBoxContainer
	if archive_entries_container == null or archive_entries_container.get_child_count() != 1:
		push_error("Il contenitore delle schede archivio non è disponibile per il test responsive.")
		quit(1)
		return
	var archive_notes_before_resize := archive_notes_label.text
	# Force a long archive surface so the resize regression can observe a real
	# scroll position instead of passing trivially with a one-screen fixture.
	archive_notes_label.custom_minimum_size.y = 1400.0
	await process_frame
	var archive_scroll_bar := archive_scroll.get_v_scroll_bar()
	var archive_scroll_max := maxf(archive_scroll_bar.max_value - archive_scroll_bar.page, 0.0)
	if archive_scroll_max <= 100.0:
		push_error("Il fixture dell'archivio non produce un contenuto sufficientemente lungo per verificare il ripristino dello scroll.")
		quit(1)
		return
	archive_scroll.scroll_vertical = int(round(archive_scroll_max * 0.6))
	var scroll_ratio_before_resize := float(archive_scroll.scroll_vertical) / archive_scroll_max
	journal_panel.call("_on_viewport_size_changed", 480.0)
	await process_frame
	await process_frame
	var compact_scroll_bar := archive_scroll.get_v_scroll_bar()
	var compact_scroll_max := maxf(compact_scroll_bar.max_value - compact_scroll_bar.page, 0.0)
	var compact_scroll_ratio := float(archive_scroll.scroll_vertical) / compact_scroll_max if compact_scroll_max > 0.0 else 0.0
	if absf(compact_scroll_ratio - scroll_ratio_before_resize) > 0.08:
		push_error("Il passaggio al layout compatto perde la posizione relativa di lettura nell'archivio.")
		quit(1)
		return
	var compact_archive_card := archive_entries_container.get_child(0) as PanelContainer
	if compact_archive_card == null or compact_archive_card.get_child_count() == 0 or not compact_archive_card.get_child(0) is VBoxContainer:
		push_error("L'archivio non ricompone le schede in verticale quando il viewport entra nel breakpoint compatto.")
		quit(1)
		return
	if not journal_panel.call("get_entry_ids").has("photo_18_10") or archive_notes_label.text != archive_notes_before_resize:
		push_error("Il riadattamento compatto perde la scheda o le note dell'archivio.")
		quit(1)
		return
	journal_panel.call("_on_viewport_size_changed", 1280.0)
	await process_frame
	await process_frame
	var expanded_scroll_bar := archive_scroll.get_v_scroll_bar()
	var expanded_scroll_max := maxf(expanded_scroll_bar.max_value - expanded_scroll_bar.page, 0.0)
	var expanded_scroll_ratio := float(archive_scroll.scroll_vertical) / expanded_scroll_max if expanded_scroll_max > 0.0 else 0.0
	if absf(expanded_scroll_ratio - scroll_ratio_before_resize) > 0.08:
		push_error("Il ritorno al layout largo perde la posizione relativa di lettura nell'archivio.")
		quit(1)
		return
	var expanded_archive_card := archive_entries_container.get_child(0) as PanelContainer
	if expanded_archive_card == null or expanded_archive_card.get_child_count() == 0 or not expanded_archive_card.get_child(0) is HBoxContainer:
		push_error("L'archivio non ripristina le schede affiancate quando il viewport torna largo.")
		quit(1)
		return
	if archive_notes_label.text != archive_notes_before_resize:
		push_error("Il ritorno al layout largo modifica o perde le note dell'archivio.")
		quit(1)
		return
	archive_notes_label.custom_minimum_size.y = 0.0
	world.call("_toggle_notebook")
	if journal_panel.visible or bool(player.get("input_locked")):
		push_error("La chiusura dell'archivio prima di proseguire non ripristina il movimento.")
		quit(1)
		return

	world.call("_advance_photo_process")
	var notes_after_repeat: Array = world.get("notes")
	if notes_after_repeat.size() != 1:
		push_error("La ripetizione dell'osservazione ha duplicato l'indizio.")
		quit(1)
		return

	world.set("current_room", "station")
	player.position = Vector2(2530, 330)
	world.call("_interact")
	var linked_notes: Array = world.get("notes")
	if linked_notes.size() != 2 or not str(linked_notes[1]).contains("18:10"):
		push_error("La fotografia non sblocca il riscontro narrativo in stazione.")
		quit(1)
		return
	var visited_state: Dictionary = world.get("visited")
	if not bool(visited_state.get("station_clue", false)):
		push_error("Il riscontro della stazione non viene registrato come scoperto.")
		quit(1)
		return
	if not bool(station_timetable_art.get("clue_found")):
		push_error("La grafica del tabellone non segue la scoperta della traccia.")
		quit(1)
		return
	var station_archive_entries: Array = journal_panel.call("get_entry_ids")
	if not station_archive_entries.has("station_board"):
		push_error("Il riscontro della stazione non compare nell'archivio.")
		quit(1)
		return
	if str(journal_panel.call("get_entry_record_type", "station_board")) != "OSSERVATO":
		push_error("Il tabellone e la scritta visibile non sono classificati come osservazione.")
		quit(1)
		return
	if not str(linked_notes[1]).begins_with("OSSERVATO · STAZIONE"):
		push_error("L'appunto della stazione non mantiene la distinzione tra dato visibile e ricordo.")
		quit(1)
		return

	world.set("current_room", "house")
	player.position = Vector2(675, 1615)
	world.call("_interact")
	var complete_notes: Array = world.get("notes")
	if complete_notes.size() != 3 or not str(complete_notes[2]).contains("Lidia"):
		push_error("La scoperta nella casa non collega correttamente la ricevuta a Lidia.")
		quit(1)
		return
	if not bool(house_receipt_art.get("memory_revealed")):
		push_error("La ricevuta illustrata non si apre dopo la scoperta nella casa.")
		quit(1)
		return
	var house_archive_entries: Array = journal_panel.call("get_entry_ids")
	if not house_archive_entries.has("house_envelope"):
		push_error("La busta della casa non compare nell'archivio.")
		quit(1)
		return
	if str(journal_panel.call("get_entry_record_type", "house_envelope")) != "OSSERVATO":
		push_error("La ricevuta e il messaggio non sono classificati come materiale osservato.")
		quit(1)
		return

	world.set("current_room", "station")
	player.position = Vector2(2640, 420)
	world.call("_update_nearby")
	if str(world.get("interact_button").text) != "PARLA":
		push_error("Marta non è interagibile all'interno della stazione.")
		quit(1)
		return
	world.call("_interact")
	if not bool(world.get("dialogue_panel").visible) or str(world.get("dialogue_npc_id")) != "station_clerk":
		push_error("L'interazione interna non avvia il dialogo di Marta.")
		quit(1)
		return
	var marta_first_lines: Array = world.get("dialogue_lines")
	if marta_first_lines.size() < 2 or not str(marta_first_lines[1]).contains("18:10"):
		push_error("Il primo dialogo di Marta non contestualizza la corsa serale.")
		quit(1)
		return
	for _line in range(marta_first_lines.size()):
		world.call("_advance_dialogue")
	if bool((world.get("visited") as Dictionary).get("station_clerk_memory", false)):
		push_error("Il primo incontro generico con Marta viene registrato erroneamente come testimonianza della casa.")
		quit(1)
		return
	world.call("_interact")
	var marta_second_lines: Array = world.get("dialogue_lines")
	if marta_second_lines.size() < 2 or not str(marta_second_lines[0]).contains("Lidia") or not str(marta_second_lines[1]).contains("due panini"):
		push_error("Il secondo incontro di Marta non reagisce alla scoperta nella casa.")
		quit(1)
		return
	for _line in range(marta_second_lines.size()):
		world.call("_advance_dialogue")
	var marta_state: Dictionary = world.get("visited")
	if not bool(marta_state.get("station_clerk_memory", false)):
		push_error("Il ricordo di Marta non viene registrato come conseguenza narrativa.")
		quit(1)
		return
	var marta_save := ConfigFile.new()
	if marta_save.load("user://world_progress.cfg") != OK:
		push_error("Il dialogo di Marta non viene salvato.")
		quit(1)
		return
	if not bool(marta_save.get_value("world", "talked_to", {}).get("station_clerk", false)) or not bool(marta_save.get_value("world", "visited", {}).get("station_clerk_memory", false)):
		push_error("Il nuovo personaggio o il suo ricordo non sopravvivono al salvataggio.")
		quit(1)
		return
	var marta_archive_entries: Array = journal_panel.call("get_entry_ids")
	if not marta_archive_entries.has("station_clerk_memory"):
		push_error("Il ricordo di Marta non compare nell'archivio fotografico.")
		quit(1)
		return
	if str(journal_panel.call("get_entry_record_type", "station_clerk_memory")) != "RACCONTATO · MARTA":
		push_error("Il ricordo di Marta non è attribuito esplicitamente alla sua testimonianza.")
		quit(1)
		return
	var marta_memory_text_found := false
	for archive_label in journal_panel.find_children("*", "Label", true, false):
		if str(archive_label.text).contains("Lidia aveva comprato due panini") and str(archive_label.text).contains("da quella parte"):
			marta_memory_text_found = true
	if not marta_memory_text_found:
		push_error("La scheda di Marta omette il suo ricordo dell'attesa o lo trasforma in un dato del registro.")
		quit(1)
		return
	print("Regression checkpoint: Marta's contextual conversations and archive entry passed.")

	# Exercise the complete enter/exit state transition for every interior.
	var room_transition_cases := [
		{"id": "darkroom", "outside": Vector2(445, 510), "inside": Vector2(445, 390)},
		{"id": "square", "outside": Vector2(1270, 790), "inside": Vector2(1270, 640)},
		{"id": "station", "outside": Vector2(2530, 480), "inside": Vector2(2530, 370)},
		{"id": "house", "outside": Vector2(675, 1750), "inside": Vector2(675, 1680)},
		{"id": "cinema", "outside": Vector2(2595, 1590), "inside": Vector2(2595, 1510)}
	]
	for room_case in room_transition_cases:
		var room_id := str(room_case["id"])
		var outside_position: Vector2 = room_case["outside"]
		var inside_position: Vector2 = room_case["inside"]
		world.set("current_room", "")
		player.position = outside_position
		world.call("_interact")
		if str(world.get("current_room")) != room_id or player.position != inside_position:
			push_error("L'ingresso nel locale %s non imposta stanza e posizione previste." % room_id)
			quit(1)
			return
		await physics_frame
		if player.test_move(player.global_transform, Vector2(0, 120)):
			push_error("Il vano porta di %s blocca fisicamente il passaggio dall'interno all'esterno." % room_id)
			quit(1)
			return
		player.position = inside_position + Vector2(65, 0)
		await physics_frame
		if not player.test_move(player.global_transform, Vector2(0, 120)):
			push_error("La parete laterale del vano di %s non blocca il passaggio fuori dall'apertura dall'interno." % room_id)
			quit(1)
			return
		player.position = outside_position + Vector2(65, 48)
		await physics_frame
		if not player.test_move(player.global_transform, Vector2(0, -120)):
			push_error("La parete laterale del vano di %s non blocca il passaggio fuori dall'apertura dall'esterno." % room_id)
			quit(1)
			return
		player.position = outside_position + Vector2(0, 48)
		await physics_frame
		if player.test_move(player.global_transform, Vector2(0, -120)):
			push_error("Il vano porta di %s blocca fisicamente il passaggio dall'esterno all'interno." % room_id)
			quit(1)
			return
		player.position = inside_position + Vector2(30, 58)
		world.call("_update_nearby")
		var exit_button := world.get("interact_button") as Button
		if exit_button == null or not exit_button.disabled:
			push_error("Il comando ESCI si attiva fuori dal corridoio fisicamente attraversabile di %s." % room_id)
			quit(1)
			return
		player.position = inside_position + Vector2(0, 58)
		world.call("_update_nearby")
		if str(world.get("current_room")) != room_id:
			push_error("Il protagonista esce automaticamente da %s prima di usare il comando ESCI." % room_id)
			quit(1)
			return
		if exit_button == null or exit_button.disabled or exit_button.text != "ESCI":
			push_error("Il pulsante ESCI non è disponibile alla soglia del locale %s." % room_id)
			quit(1)
			return
		world.call("_interact")
		if str(world.get("current_room")) != "" or player.position != outside_position + Vector2(0, 48):
			push_error("Il comando ESCI non ripristina lo spazio esterno dal locale %s." % room_id)
			quit(1)
			return
		world.call("_save_progress")
	var transition_save := ConfigFile.new()
	if transition_save.load("user://world_progress.cfg") != OK or str(transition_save.get_value("world", "current_room", "invalid")) != "":
		push_error("La transizione d'uscita non viene persistita come stato esterno.")
		quit(1)
		return
	# A restart inside an interior must restore both the room and player position.
	var resume_room := "cinema"
	var resume_position := Vector2(2595, 1510)
	world.set("current_room", resume_room)
	player.position = resume_position
	world.call("_save_progress")
	var resume_check := ConfigFile.new()
	if resume_check.load("user://world_progress.cfg") != OK or str(resume_check.get_value("world", "current_room", "")) != resume_room or resume_check.get_value("world", "visited", {}).get("player_position") != resume_position:
		push_error("Il fixture di salvataggio non contiene la stanza e la posizione interne attese.")
		quit(1)
		return
	# Prevent the original instance's periodic autosave from racing the fresh
	# instance while both are alive during this restart simulation.
	world.set_process(false)
	# Keep the original player from physically overlapping the replacement
	# instance at the same saved coordinates during the restart simulation.
	player.set_physics_process(false)
	player.collision_layer = 0
	player.collision_mask = 0
	var resumed_world = packed_scene.instantiate()
	root.add_child(resumed_world)
	await process_frame
	var resumed_player := resumed_world.get("player") as CharacterBody2D
	var resumed_room_id := str(resumed_world.get("current_room"))
	var resumed_position := resumed_player.position if resumed_player != null else Vector2.INF
	if resumed_room_id != resume_room or resumed_player == null or resumed_position.distance_to(resume_position) > 2.0:
		push_error("Un nuovo avvio non ripristina stanza e posizione: room=%s, position=%s, expected=%s." % [resumed_room_id, str(resumed_position), str(resume_position)])
		quit(1)
		return
	resumed_world.queue_free()
	await process_frame
	# A malformed but syntactically valid save must not restore an interior
	# room with a player position outside that building.
	world.set("current_room", resume_room)
	player.position = Vector2(100, 100)
	world.call("_save_progress")
	var invalid_resume_world = packed_scene.instantiate()
	root.add_child(invalid_resume_world)
	await process_frame
	var invalid_resume_player := invalid_resume_world.get("player") as CharacterBody2D
	var expected_room_spawn := Vector2(2595, 1510)
	var invalid_room_id := str(invalid_resume_world.get("current_room"))
	var invalid_position := invalid_resume_player.position if invalid_resume_player != null else Vector2.INF
	if invalid_room_id != resume_room or invalid_resume_player == null or invalid_position.distance_to(expected_room_spawn) > 2.0:
		push_error("Ripristino interno non sicuro: room=%s, position=%s, expected_room=%s, expected_position=%s." % [invalid_room_id, str(invalid_position), resume_room, str(expected_room_spawn)])
		quit(1)
		return
	await physics_frame
	if invalid_resume_player.test_move(invalid_resume_player.global_transform, Vector2(0, 20)):
		push_error("Il corridoio centrale del cinema è ostruito davanti alla posizione di ripresa.")
		quit(1)
		return
	invalid_resume_world.queue_free()
	await process_frame
	# An unknown room identifier paired with an interior coordinate must not
	# strand the player inside a building with no active room state.
	world.set("current_room", "removed_room_id")
	player.position = Vector2(2595, 1510)
	world.call("_save_progress")
	var unknown_room_world = packed_scene.instantiate()
	root.add_child(unknown_room_world)
	await process_frame
	var unknown_room_player := unknown_room_world.get("player") as CharacterBody2D
	if str(unknown_room_world.get("current_room")) != "" or unknown_room_player == null or unknown_room_player.position.distance_to(Vector2(445, 530)) > 2.0:
		push_error("Un identificativo stanza sconosciuto non viene recuperato verso una posizione esterna sicura.")
		quit(1)
		return
	unknown_room_world.queue_free()
	await process_frame
	player.collision_layer = 1
	player.collision_mask = 1
	player.set_physics_process(true)
	# If the room id is valid but the position key is absent, use that room's
	# designated entry point instead of the global outdoor default.
	var missing_position_save := ConfigFile.new()
	missing_position_save.set_value("world", "schema_version", 1)
	missing_position_save.set_value("world", "visited", {})
	missing_position_save.set_value("world", "current_room", "cinema")
	missing_position_save.set_value("world", "talked_to", {})
	missing_position_save.set_value("world", "notes", [])
	missing_position_save.set_value("world", "photo_stage", 0)
	if missing_position_save.save("user://world_progress.cfg") != OK:
		push_error("Impossibile creare il fixture senza posizione interna.")
		quit(1)
		return
	var missing_position_world = packed_scene.instantiate()
	root.add_child(missing_position_world)
	# The assertion concerns the load fallback, not movement after the new
	# instance enters the physics loop. Freeze its controller before a frame.
	var missing_position_player := missing_position_world.get("player") as CharacterBody2D
	if missing_position_player != null:
		missing_position_player.set_physics_process(false)
	await process_frame
	if str(missing_position_world.get("current_room")) != "cinema" or missing_position_player == null or missing_position_player.position.distance_to(Vector2(2595, 1510)) > 2.0:
		var restored_position := Vector2(-1, -1) if missing_position_player == null else missing_position_player.position
		push_error("Fallback posizione stanza errato: room=%s player=%s expected=(2595, 1510)." % [str(missing_position_world.get("current_room")), str(restored_position)])
		quit(1)
		return
	missing_position_world.queue_free()
	await process_frame
	world.set_process(true)
	world.set("current_room", "")
	player.position = Vector2(445, 530)
	world.call("_save_progress")
	print("Regression checkpoint: five interior transitions, bidirectional physical doorway passage, adjacent wall blocking, valid/invalid/unknown room recovery and missing-position fallback passed.")

	var progress := ConfigFile.new()
	if progress.load("user://world_progress.cfg") != OK:
		push_error("Il progresso non è stato salvato.")
		quit(1)
		return
	if int(progress.get_value("world", "photo_stage", -1)) != 3:
		push_error("Lo stato della fotografia non è persistito.")
		quit(1)
		return
	var persisted_notes: Array = progress.get_value("world", "notes", [])
	if persisted_notes.size() != 4 or not str(persisted_notes[2]).contains("Lidia"):
		push_error("Le tre note della catena narrativa non sono state salvate.")
		quit(1)
		return
	var persisted_visited: Dictionary = progress.get_value("world", "visited", {})
	if not bool(persisted_visited.get("house_memory", false)):
		push_error("Lo stato della scoperta nella casa non è persistito.")
		quit(1)
		return

	var modal_joystick: Control = world.get("hud_joystick")
	var modal_touch := InputEventScreenTouch.new()
	modal_touch.index = 4
	modal_touch.position = Vector2(144, 72)
	modal_touch.pressed = true
	modal_joystick.call("_gui_input", modal_touch)
	if int(modal_joystick.get("active_touch")) != 4 or (modal_joystick.get("direction") as Vector2).length() < 0.9:
		push_error("Il joystick non acquisisce il dito di prova prima del dialogo.")
		quit(1)
		return
	var dialogue_scroll: ScrollContainer = world.get("dialogue_scroll")
	var dialogue_content: VBoxContainer = world.get("dialogue_content")
	dialogue_content.custom_minimum_size.y = 900.0
	await process_frame
	if dialogue_scroll.get_v_scroll_bar().max_value <= 0.0:
		push_error("Il fixture non produce un contenuto dialogo scrollabile per la regressione.")
		quit(1)
		return
	dialogue_scroll.scroll_vertical = int(dialogue_scroll.get_v_scroll_bar().max_value)
	world.call("_start_npc_dialogue", "barista")
	if dialogue_scroll.scroll_vertical != 0:
		push_error("Un nuovo dialogo eredita la posizione di scorrimento della conversazione precedente.")
		quit(1)
		return
	dialogue_scroll.scroll_vertical = int(dialogue_scroll.get_v_scroll_bar().max_value)
	world.call("_advance_dialogue")
	if dialogue_scroll.scroll_vertical != 0:
		push_error("Il cambio di battuta conserva la posizione di scorrimento precedente.")
		quit(1)
		return
	world.call("_start_npc_dialogue", "barista")
	if int(world.get("dialogue_index")) != 0 or dialogue_scroll.scroll_vertical != 0:
		push_error("Il riavvio del dialogo di prova non ripristina la prima battuta.")
		quit(1)
		return
	dialogue_content.custom_minimum_size.y = 0.0
	await process_frame
	var dialogue_panel: PanelContainer = world.get("dialogue_panel")
	if int(modal_joystick.get("active_touch")) != -1 or modal_joystick.get("direction") != Vector2.ZERO or player.get("touch_direction") != Vector2.ZERO:
		push_error("L'apertura del dialogo non cancella la proprietà del dito e la direzione touch residua.")
		quit(1)
		return
	if bool(world.get("hud_hint_panel").visible) or bool(world.get("hud_joystick").visible) or bool(world.get("interact_button").visible):
		push_error("I controlli di esplorazione restano visibili durante il dialogo modale.")
		quit(1)
		return
	var keyboard_interact := InputEventKey.new()
	keyboard_interact.physical_keycode = KEY_E
	keyboard_interact.pressed = true
	world.call("_unhandled_input", keyboard_interact)
	if int(world.get("dialogue_index")) != 1:
		push_error("Il tasto E non avanza il dialogo tramite l'azione interazione.")
		quit(1)
		return
	keyboard_interact.echo = true
	world.call("_unhandled_input", keyboard_interact)
	if int(world.get("dialogue_index")) != 1:
		push_error("La ripetizione automatica del tasto E avanza il dialogo senza un nuovo tocco.")
		quit(1)
		return
	var keyboard_space := InputEventKey.new()
	keyboard_space.physical_keycode = KEY_SPACE
	keyboard_space.pressed = true
	world.call("_unhandled_input", keyboard_space)
	if int(world.get("dialogue_index")) != 2:
		push_error("La barra spaziatrice non attiva l'interazione contestuale.")
		quit(1)
		return
	world.call("_toggle_notebook")
	if bool(world.get("notebook_panel").visible) or not bool(player.get("input_locked")):
		push_error("L'archivio può sovrapporsi a un dialogo o rimuovere il blocco del protagonista.")
		quit(1)
		return
	var notes_before_back: Array = (world.get("notes") as Array).duplicate()
	world.call("_notification", Node.NOTIFICATION_WM_GO_BACK_REQUEST)
	if dialogue_panel.visible or bool(player.get("input_locked")) or bool(world.get("talked_to").get("barista", false)) or world.get("notes") != notes_before_back:
		push_error("Il comando Indietro non chiude il dialogo senza registrare una conversazione incompleta.")
		quit(1)
		return
	if not bool(world.get("hud_joystick").visible) or not bool(world.get("interact_button").visible):
		push_error("Il comando Indietro non ripristina i controlli dopo aver chiuso il dialogo.")
		quit(1)
		return
	world.call("_start_npc_dialogue", "barista")
	if not dialogue_panel.visible or int(world.get("dialogue_index")) != 0 or not bool(player.get("input_locked")):
		push_error("Il dialogo non può essere riaperto dall'inizio dopo l'uso del comando Indietro.")
		quit(1)
		return
	var escape_dismiss := InputEventKey.new()
	escape_dismiss.keycode = KEY_ESCAPE
	escape_dismiss.physical_keycode = KEY_ESCAPE
	escape_dismiss.pressed = true
	world.call("_unhandled_input", escape_dismiss)
	if dialogue_panel.visible or bool(player.get("input_locked")) or bool(world.get("talked_to").get("barista", false)) or world.get("notes") != notes_before_back:
		push_error("Escape non chiude il dialogo preservando lo stato della conversazione incompleta.")
		quit(1)
		return
	world.call("_start_npc_dialogue", "barista")
	if not dialogue_panel.visible or int(world.get("dialogue_index")) != 0 or not bool(player.get("input_locked")):
		push_error("Il dialogo non può essere riaperto dall'inizio dopo Escape.")
		quit(1)
		return
	if not dialogue_panel.visible:
		push_error("Il dialogo del barista non apre il pannello conversazione.")
		quit(1)
		return
	if not bool(player.get("input_locked")):
		push_error("Il movimento del protagonista non viene sospeso durante il dialogo.")
		quit(1)
		return
	var barista_lines: Array = world.get("dialogue_lines")
	if barista_lines.size() < 2:
		push_error("Il dialogo del barista non contiene una sequenza di battute.")
		quit(1)
		return
	for _line in range(barista_lines.size()):
		world.call("_advance_dialogue")
	var dialogue_talked: Dictionary = world.get("talked_to")
	if dialogue_panel.visible or not bool(dialogue_talked.get("barista", false)):
		push_error("Il dialogo del barista non termina o non registra l'incontro.")
		quit(1)
		return
	if bool(player.get("input_locked")):
		push_error("Il movimento del protagonista resta bloccato dopo il dialogo.")
		quit(1)
		return
	if not bool(world.get("hud_hint_panel").visible) or not bool(world.get("hud_joystick").visible) or not bool(world.get("interact_button").visible):
		push_error("La chiusura del dialogo non ripristina i controlli di esplorazione.")
		quit(1)
		return
	# A new pointer must be accepted after the modal panel closes, even if the
	# previous finger's release was swallowed while the joystick was hidden.
	var fresh_modal_touch := InputEventScreenTouch.new()
	fresh_modal_touch.index = 9
	fresh_modal_touch.position = Vector2(144, 72)
	fresh_modal_touch.pressed = true
	modal_joystick.call("_gui_input", fresh_modal_touch)
	if int(modal_joystick.get("active_touch")) != 9 or (modal_joystick.get("direction") as Vector2).length() < 0.9:
		push_error("Il joystick non accetta un nuovo dito dopo la chiusura del dialogo.")
		quit(1)
		return
	fresh_modal_touch.pressed = false
	modal_joystick.call("_gui_input", fresh_modal_touch)
	var notes_after_barista: Array = world.get("notes")
	if notes_after_barista.size() != 5 or not str(notes_after_barista[4]).contains("18:10"):
		push_error("La conversazione del barista non aggiunge il suo appunto conclusivo.")
		quit(1)
		return
	if not str(notes_after_barista[4]).begins_with("RACCONTATO · IL BARISTA"):
		push_error("La battuta archiviata del barista perde l'attribuzione della fonte.")
		quit(1)
		return

	world.call("_start_npc_dialogue", "photographer")
	var photographer_lines: Array = world.get("dialogue_lines")
	if photographer_lines.size() < 2:
		push_error("La fotografa non propone il dialogo contestuale alla fotografia sviluppata.")
		quit(1)
		return
	for _line in range(photographer_lines.size()):
		world.call("_advance_dialogue")
	dialogue_talked = world.get("talked_to")
	if dialogue_panel.visible or not bool(dialogue_talked.get("photographer", false)):
		push_error("Il dialogo della fotografa non termina o non registra l'incontro.")
		quit(1)
		return
	world.call("_start_npc_dialogue", "photographer")
	var choice_lines: Array = world.get("dialogue_lines")
	if not bool(world.get("dialogue_choice_available")) or choice_lines.size() != 2:
		push_error("La seconda conversazione della fotografa non presenta la scelta dopo la fotografia.")
		quit(1)
		return
	world.call("_advance_dialogue")
	world.call("_advance_dialogue")
	var choice_container: BoxContainer = world.get("dialogue_choice_container")
	if not choice_container.visible:
		push_error("Le due opzioni narrative non diventano visibili al termine del dialogo.")
		quit(1)
		return
	await process_frame
	var choice_rect := choice_container.get_global_rect()
	var dialogue_view_rect := dialogue_scroll.get_global_rect()
	if not dialogue_view_rect.encloses(choice_rect):
		push_error("Le scelte narrative non vengono portate nell'area visibile del dialogo scrollabile.")
		quit(1)
		return
	var invalid_photographer_choice := InputEventKey.new()
	invalid_photographer_choice.physical_keycode = KEY_3
	invalid_photographer_choice.pressed = true
	world.call("_unhandled_input", invalid_photographer_choice)
	if (world.get("visited") as Dictionary).has("photographer_choice"):
		push_error("Il tasto 3 seleziona un'opzione non disponibile nel dialogo della fotografa.")
		quit(1)
		return
	var notes_before_photographer_back: Array = (world.get("notes") as Array).duplicate()
	var escape_photographer := InputEventKey.new()
	escape_photographer.keycode = KEY_ESCAPE
	escape_photographer.physical_keycode = KEY_ESCAPE
	escape_photographer.pressed = true
	world.call("_unhandled_input", escape_photographer)
	if dialogue_panel.visible or choice_container.visible or (world.get("visited") as Dictionary).has("photographer_choice") or world.get("notes") != notes_before_photographer_back:
		push_error("Escape risolve o registra impropriamente una scelta della fotografa non ancora effettuata.")
		quit(1)
		return
	world.call("_start_npc_dialogue", "photographer")
	for _line in range(2):
		world.call("_advance_dialogue")
	if not dialogue_panel.visible or not bool(world.get("dialogue_choice_available")) or not choice_container.visible:
		push_error("La scelta della fotografa non può essere ripresa dopo aver chiuso il dialogo.")
		quit(1)
		return
	var legacy_shown_note := "Hai mostrato la fotografia alla fotografa. Ha riconosciuto il cestino di vimini della bicicletta di Lidia."
	var notes_before_shown_choice: Array = (world.get("notes") as Array).duplicate()
	notes_before_shown_choice.append(legacy_shown_note)
	world.set("notes", notes_before_shown_choice)
	var expected_notes_after_shown_choice := notes_before_shown_choice.size()
	var keyboard_choice_one := InputEventKey.new()
	keyboard_choice_one.physical_keycode = KEY_1
	keyboard_choice_one.pressed = true
	world.call("_unhandled_input", keyboard_choice_one)
	var choice_state: Dictionary = world.get("visited")
	if str(choice_state.get("photographer_choice", "")) != "shown":
		push_error("La scelta di mostrare la fotografia non viene registrata.")
		quit(1)
		return
	var notes_after_choice: Array = world.get("notes")
	if notes_after_choice.size() != expected_notes_after_shown_choice:
		push_error("La migrazione dell'appunto storico sulla fotografia crea una duplicazione.")
		quit(1)
		return
	var choice_note_found := false
	for note in notes_after_choice:
		if str(note).contains("Hai mostrato la fotografia"):
			choice_note_found = true
	if not choice_note_found:
		push_error("La scelta narrativa non produce un appunto consultabile.")
		quit(1)
		return
	var choice_archive_entries: Array = journal_panel.call("get_entry_ids")
	if not choice_archive_entries.has("photographer_choice"):
		push_error("La decisione sulla fotografia non compare nell'archivio.")
		quit(1)
		return
	if str(journal_panel.call("get_entry_record_type", "photographer_choice")) != "RACCONTATO · FOTOGRAFA":
		push_error("Il riconoscimento della fotografa è presentato come fatto invece che come testimonianza.")
		quit(1)
		return
	world.call("_advance_dialogue")
	if choice_container.visible or dialogue_panel.visible:
		push_error("Il dialogo non si chiude dopo la scelta narrativa.")
		quit(1)
		return
	world.set("current_room", "station")
	player.position = Vector2(2530, 330)
	world.call("_interact")
	if not str(world.get("current_hint")).contains("Lidia"):
		push_error("La scelta di mostrare la fotografia non modifica il successivo riscontro in stazione.")
		quit(1)
		return
	var choice_save := ConfigFile.new()
	if choice_save.load("user://world_progress.cfg") != OK:
		push_error("La scelta narrativa non viene salvata.")
		quit(1)
		return
	var saved_choice_state: Dictionary = choice_save.get_value("world", "visited", {})
	if str(saved_choice_state.get("photographer_choice", "")) != "shown":
		push_error("La scelta narrativa non sopravvive al salvataggio.")
		quit(1)
		return
	var visited_after_show: Dictionary = world.get("visited")
	visited_after_show.erase("photographer_choice")
	world.set("visited", visited_after_show)
	world.call("_start_npc_dialogue", "photographer")
	world.call("_advance_dialogue")
	world.call("_advance_dialogue")
	if not choice_container.visible:
		push_error("La scelta alternativa della fotografa non viene proposta.")
		quit(1)
		return
	var legacy_kept_note := "Hai scelto di non mostrare la fotografia alla fotografa. Per ora hai tenuto per te ciò che hai trovato."
	var notes_before_kept_choice: Array = (world.get("notes") as Array).duplicate()
	notes_before_kept_choice.append(legacy_kept_note)
	world.set("notes", notes_before_kept_choice)
	var expected_notes_after_kept_choice := notes_before_kept_choice.size()
	var keyboard_choice_two := InputEventKey.new()
	keyboard_choice_two.physical_keycode = KEY_2
	keyboard_choice_two.pressed = true
	world.call("_unhandled_input", keyboard_choice_two)
	var kept_choice_state: Dictionary = world.get("visited")
	if str(kept_choice_state.get("photographer_choice", "")) != "kept":
		push_error("La scelta di tenere la fotografia non viene registrata.")
		quit(1)
		return
	var notes_after_keep: Array = world.get("notes")
	if notes_after_keep.size() != expected_notes_after_kept_choice:
		push_error("La migrazione dell'appunto storico sulla scelta privata crea una duplicazione.")
		quit(1)
		return
	var keep_note_found := false
	for note in notes_after_keep:
		if str(note).contains("Hai scelto di non mostrare la fotografia"):
			keep_note_found = true
	if not keep_note_found:
		push_error("La scelta di tenere la fotografia non produce un appunto.")
		quit(1)
		return
	world.call("_advance_dialogue")
	world.call("_interact")
	if not str(world.get("current_hint")).contains("tenere per te"):
		push_error("La scelta di tenere la fotografia non cambia il successivo riscontro in stazione.")
		quit(1)
		return
	var kept_choice_save := ConfigFile.new()
	if kept_choice_save.load("user://world_progress.cfg") != OK:
		push_error("La scelta alternativa non viene salvata.")
		quit(1)
		return
	var persisted_kept_choice: Dictionary = kept_choice_save.get_value("world", "visited", {})
	if str(persisted_kept_choice.get("photographer_choice", "")) != "kept":
		push_error("La scelta alternativa non sopravvive al salvataggio.")
		quit(1)
		return
	var versioned_save := ConfigFile.new()
	if versioned_save.load("user://world_progress.cfg") != OK or int(versioned_save.get_value("world", "schema_version", -1)) != 1:
		push_error("Il salvataggio non contiene uno schema v1 leggibile.")
		quit(1)
		return
	var backup := ConfigFile.new()
	backup.set_value("world", "schema_version", 1)
	backup.set_value("world", "visited", {"player_position": Vector2(700, 800), "backup_marker": true})
	backup.set_value("world", "current_room", "")
	backup.set_value("world", "talked_to", {"barista": true})
	backup.set_value("world", "notes", ["backup recovery marker"])
	backup.set_value("world", "photo_stage", 2)
	if backup.save("user://world_progress.bak") != OK:
		push_error("Impossibile preparare il fixture della copia di sicurezza.")
		quit(1)
		return
	var corrupt_file := FileAccess.open("user://world_progress.cfg", FileAccess.WRITE)
	if corrupt_file == null:
		push_error("Impossibile preparare il fixture del salvataggio corrotto.")
		quit(1)
		return
	corrupt_file.store_string("[invalid")
	corrupt_file.close()
	world.call("_load_progress")
	var recovered_visited: Dictionary = world.get("visited")
	var recovered_notes: Array = world.get("notes")
	if not bool(recovered_visited.get("backup_marker", false)) or recovered_notes != ["backup recovery marker"]:
		push_error("Il caricamento non recupera il backup quando il file principale è corrotto.")
		quit(1)
		return
	if int(world.get("photo_stage")) != 2 or not bool(world.get("talked_to").get("barista", false)):
		push_error("Il recupero del backup perde dati di progressione.")
		quit(1)
		return
	world.call("_save_progress")
	var preserved_backup := ConfigFile.new()
	if preserved_backup.load("user://world_progress.bak") != OK or not bool(preserved_backup.get_value("world", "visited", {}).get("backup_marker", false)):
		push_error("Un autosalvataggio dopo il recupero ha sovrascritto la copia di sicurezza valida.")
		quit(1)
		return
	# The river plate must remain unavailable until the cinema reel is projected.
	world.set("current_room", "")
	player.position = Vector2(2010, 1660)
	world.call("_update_nearby")
	if str(world.get("interact_button").text) != "OSSERVA" or not str(world.get("hint_label").text).contains("lastra"):
		push_error("Il terzo episodio è accessibile prima della bobina del cinema o non spiega il punto di interesse.")
		quit(1)
		return
	world.call("_interact")
	if world.get("visited").has("river_reflection_stage"):
		push_error("La visita anticipata al lungofiume sblocca erroneamente la lastra.")
		quit(1)
		return

	world.set("current_room", "cinema")
	player.position = Vector2(2620, 1450)
	world.call("_update_nearby")
	if str(world.get("interact_button").text) != "ALLINEA":
		push_error("Il proiettore del cinema non espone l'azione di allineamento.")
		quit(1)
		return
	world.call("_interact")
	if int(world.get("visited").get("cinema_reel_stage", -1)) != 1 or str(world.get("interact_button").text) != "PROIETTA":
		push_error("L'allineamento della pellicola non prepara la proiezione.")
		quit(1)
		return
	if int(cinema_screen_art.get("reel_stage")) != 1:
		push_error("Lo schermo non mostra i riferimenti dopo l'allineamento.")
		quit(1)
		return
	var initial_transition_flash := float(cinema_screen_art.get("transition_flash"))
	if initial_transition_flash <= 0.0:
		push_error("Il cambio di fotogramma non attiva la breve transizione luminosa.")
		quit(1)
		return
	cinema_screen_art.call("_process", 0.1)
	if float(cinema_screen_art.get("transition_flash")) >= initial_transition_flash:
		push_error("La transizione luminosa dello schermo non si esaurisce nel tempo.")
		quit(1)
		return
	world.call("_interact")
	var cinema_state: Dictionary = world.get("visited")
	if int(cinema_state.get("cinema_reel_stage", -1)) != 2:
		push_error("La proiezione del cinema non completa il secondo episodio fotografico.")
		quit(1)
		return
	if int(cinema_screen_art.get("reel_stage")) != 2:
		push_error("Lo schermo non visualizza il fotogramma dopo la proiezione.")
		quit(1)
		return
	if float(cinema_screen_art.get("transition_flash")) <= 0.0:
		push_error("Il passaggio al fotogramma proiettato non produce una transizione.")
		quit(1)
		return
	var cinema_archive_entries: Array = journal_panel.call("get_entry_ids")
	if not cinema_archive_entries.has("cinema_reel"):
		push_error("Il fotogramma bruciato non viene aggiunto all'archivio.")
		quit(1)
		return
	var cinema_note_found := false
	for note in world.get("notes"):
		if str(note).contains("fotogramma successivo è bruciato"):
			cinema_note_found = true
	if not cinema_note_found:
		push_error("La proiezione non produce un appunto consultabile.")
		quit(1)
		return
	var cinema_dialogue_state: Dictionary = world.get("visited")
	cinema_dialogue_state["house_memory"] = true
	cinema_dialogue_state.erase("station_clerk_memory")
	cinema_dialogue_state["photographer_choice"] = "kept"
	world.set("visited", cinema_dialogue_state)
	var cinema_talked_state: Dictionary = world.get("talked_to")
	cinema_talked_state["station_clerk"] = true
	cinema_talked_state["photographer"] = true
	world.set("talked_to", cinema_talked_state)
	world.call("_start_npc_dialogue", "station_clerk")
	var marta_house_testimony_after_cinema: Array = world.get("dialogue_lines")
	if marta_house_testimony_after_cinema.size() < 2 or not str(marta_house_testimony_after_cinema[1]).contains("due panini"):
		push_error("Marta deve raccontare il ricordo della casa prima della reazione alla bobina, anche se il giocatore ha scoperto gli episodi in ordine diverso.")
		quit(1)
		return
	for _line in range(marta_house_testimony_after_cinema.size()):
		world.call("_advance_dialogue")
	if not bool((world.get("visited") as Dictionary).get("station_clerk_memory", false)):
		push_error("Il ricordo di Marta viene registrato senza aver completato la testimonianza dedicata.")
		quit(1)
		return
	world.call("_start_npc_dialogue", "station_clerk")
	var marta_after_cinema: Array = world.get("dialogue_lines")
	if marta_after_cinema.is_empty() or not str(marta_after_cinema[0]).contains("registro"):
		push_error("Dopo la testimonianza della casa Marta non reagisce al nuovo riscontro della bobina.")
		quit(1)
		return
	for _line in range(marta_after_cinema.size()):
		world.call("_advance_dialogue")
	world.call("_start_npc_dialogue", "photographer")
	var photographer_after_cinema: Array = world.get("dialogue_lines")
	if photographer_after_cinema.is_empty() or not str(photographer_after_cinema[0]).contains("fotogramma bruciato"):
		push_error("La fotografa non reagisce al secondo episodio fotografico.")
		quit(1)
		return
	for _line in range(photographer_after_cinema.size()):
		world.call("_advance_dialogue")
	world.call("_save_progress")
	var cinema_save := ConfigFile.new()
	if cinema_save.load("user://world_progress.cfg") != OK or int(cinema_save.get_value("world", "visited", {}).get("cinema_reel_stage", 0)) != 2:
		push_error("La progressione del cinema non sopravvive al salvataggio.")
		quit(1)
		return
	# Third photographic episode: the river reflection remains suggestive, not conclusive.
	world.set("current_room", "")
	player.position = Vector2(2010, 1660)
	world.call("_update_nearby")
	if str(world.get("interact_button").text) != "ALLINEA" or not str(world.get("hint_label").text).contains("tacche"):
		push_error("Il lungofiume non sblocca il puzzle o non mostra un suggerimento contestuale.")
		quit(1)
		return
	world.call("_interact")
	if int(world.get("visited").get("river_reflection_stage", 0)) != 1 or str(world.get("interact_button").text) != "CONFRONTA" or not str(world.get("hint_label").text).contains("riflesso"):
		push_error("La scoperta della lastra sul fiume non prepara il confronto o il suggerimento non cambia.")
		quit(1)
		return
	world.call("_interact")
	var river_state: Dictionary = world.get("visited")
	if int(river_state.get("river_reflection_stage", 0)) != 2:
		push_error("L'allineamento della lastra sul fiume non completa il terzo episodio.")
		quit(1)
		return
	if int(river_plate_art.get("plate_stage")) != 2:
		push_error("La grafica della lastra non segue lo stato del terzo episodio.")
	if not str(world.get("hint_label").text).contains("due ombre"):
		push_error("Il suggerimento non descrive il risultato ambiguo del riflesso.")
		quit(1)
		return
		quit(1)
		return
	var river_archive_entries: Array = journal_panel.call("get_entry_ids")
	if not river_archive_entries.has("river_reflection"):
		push_error("Le due ombre sul ponte non vengono aggiunte all'archivio.")
		quit(1)
		return
	if not river_archive_entries.has("unverified_connection") or str(journal_panel.call("get_entry_record_type", "unverified_connection")) != "NON VERIFICATO":
		push_error("Il collegamento tra bobina e riflesso non è esplicitamente marcato come non verificato.")
		quit(1)
		return
	if str(journal_panel.call("get_entry_record_type", "river_reflection")) != "OSSERVATO":
		push_error("Le due sagome del riflesso non sono distinte dalle interpretazioni.")
		quit(1)
		return
	var river_note_found := false
	for note in world.get("notes"):
		if str(note).contains("due ombre sul ponte"):
			river_note_found = true
	if not river_note_found:
		push_error("Il confronto sul fiume non produce un appunto consultabile.")
		quit(1)
		return
	# A nearby character takes interaction priority over the overlapping river hotspot.
	player.position = Vector2(2070, 1590)
	world.call("_update_nearby")
	if str(world.get("interact_button").text) != "PARLA" or str(world.get("hint_label").text) != str(world.get("current_hint")):
		push_error("Il suggerimento del lungofiume prevale erroneamente sul dialogo della fotografa.")
		quit(1)
		return
	player.position = Vector2(2010, 1660)
	world.call("_update_nearby")
	var river_note_count := (world.get("notes") as Array).size()
	world.call("_interact")
	if (world.get("notes") as Array).size() != river_note_count:
		push_error("Riguardare il riflesso duplica l'appunto del terzo episodio.")
		quit(1)
		return
	world.call("_start_npc_dialogue", "station_clerk")
	var marta_river_lines: Array = world.get("dialogue_lines")
	if marta_river_lines.is_empty() or not str(marta_river_lines[0]).contains("fiume"):
		push_error("Marta non reagisce al terzo episodio fotografico.")
		quit(1)
		return
	for _line in range(marta_river_lines.size()):
		world.call("_advance_dialogue")
	world.call("_start_npc_dialogue", "photographer")
	var photographer_river_lines: Array = world.get("dialogue_lines")
	if photographer_river_lines.is_empty() or not str(photographer_river_lines[0]).contains("riflesso"):
		push_error("La fotografa non reagisce al terzo episodio fotografico.")
		quit(1)
		return
	for _line in range(photographer_river_lines.size()):
		world.call("_advance_dialogue")
	world.call("_save_progress")
	var river_save := ConfigFile.new()
	if river_save.load("user://world_progress.cfg") != OK or int(river_save.get_value("world", "visited", {}).get("river_reflection_stage", 0)) != 2:
		push_error("La progressione del terzo episodio non sopravvive al salvataggio.")
		quit(1)
		return

	# Android may suspend the process before the five-second autosave interval.
	player.position = Vector2(812, 904)
	world.call("_notification", Node.NOTIFICATION_APPLICATION_PAUSED)
	var pause_save := ConfigFile.new()
	if pause_save.load("user://world_progress.cfg") != OK or pause_save.get_value("world", "visited", {}).get("player_position") != Vector2(812, 904):
		push_error("La sospensione dell'app non salva la posizione più recente.")
		quit(1)
		return
	# Desktop focus loss and a mobile app switch must flush the same state.
	player.position = Vector2(920, 1010)
	world.call("_notification", Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	var focus_save := ConfigFile.new()
	if focus_save.load("user://world_progress.cfg") != OK or focus_save.get_value("world", "visited", {}).get("player_position") != Vector2(920, 1010):
		push_error("La perdita del focus non salva la posizione più recente.")
		quit(1)
		return
	player.position = Vector2(1020, 1120)
	world.call("_notification", Node.NOTIFICATION_WM_CLOSE_REQUEST)
	var close_save := ConfigFile.new()
	if close_save.load("user://world_progress.cfg") != OK or close_save.get_value("world", "visited", {}).get("player_position") != Vector2(1020, 1120):
		push_error("La richiesta di chiusura non salva la posizione più recente.")
		quit(1)
		return
	player.position = Vector2(1120, 1220)
	world.call("_notification", Node.NOTIFICATION_WM_GO_BACK_REQUEST)
	var back_save := ConfigFile.new()
	if back_save.load("user://world_progress.cfg") != OK or back_save.get_value("world", "visited", {}).get("player_position") != Vector2(1120, 1220):
		push_error("La richiesta Android di ritorno non salva la posizione più recente.")
		quit(1)
		return
	# The fourth movement becomes available only after all three photo episodes and the prior sharing choice.
	var ending_visited: Dictionary = world.get("visited")
	world.set("photo_stage", 3)
	ending_visited["station_clue"] = true
	ending_visited.erase("house_memory")
	ending_visited["cinema_reel_stage"] = 2
	ending_visited["river_reflection_stage"] = 2
	ending_visited["photographer_choice"] = "kept"
	world.set("visited", ending_visited)
	if bool(world.call("_can_close_archive")):
		push_error("Il quarto movimento si sblocca senza il ricordo della casa.")
		quit(1)
		return
	ending_visited["house_memory"] = true
	world.set("visited", ending_visited)
	world.set("current_room", "darkroom")
	player.position = Vector2(445, 335)
	world.call("_update_nearby")
	if not bool(world.call("_can_close_archive")) or world.get("interact_button").text != "ARCHIVIA":
		push_error("Il quarto movimento non si sblocca al banco dopo aver completato gli episodi.")
		quit(1)
		return
	world.call("_interact")
	var ending_lines: Array = world.get("dialogue_lines")
	if bool(world.get("hud_hint_panel").visible) or bool(world.get("hud_joystick").visible) or bool(world.get("interact_button").visible):
		push_error("I controlli di esplorazione restano visibili durante la scelta conclusiva.")
		quit(1)
		return
	if not bool(world.get("dialogue_panel").visible) or str(world.get("dialogue_speaker_label").text) != "CIÒ CHE RESTA" or ending_lines.size() != 3:
		push_error("La scena conclusiva non presenta il quarto movimento narrativo.")
		quit(1)
		return
	for _line in range(3):
		world.call("_advance_dialogue")
	var ending_choices: BoxContainer = world.get("dialogue_choice_container")
	if not bool(ending_choices.visible) or ending_choices.get_child_count() != 3:
		push_error("Il finale non presenta le tre decisioni previste per l'archivio.")
		quit(1)
		return
	world.call("_on_dialogue_choice", 0)
	if str((world.get("visited") as Dictionary).get("archive_ending_choice", "")) != "shared":
		push_error("La scelta di condividere le immagini non viene registrata.")
		quit(1)
		return
	world.call("_advance_dialogue")
	var archive_panel = world.get("notebook_panel")
	if not bool(archive_panel.call("uses_compact_entry_layout", 360.0)) or not bool(archive_panel.call("uses_compact_entry_layout", 519.0)) or bool(archive_panel.call("uses_compact_entry_layout", 520.0)) or bool(archive_panel.call("uses_compact_entry_layout", 521.0)) or bool(archive_panel.call("uses_compact_entry_layout", 853.0)):
		push_error("Il breakpoint dell'archivio non mantiene il layout verticale sotto 520 px e orizzontale da 520 px.")
		quit(1)
		return
	if not archive_panel.call("get_entry_ids").has("archive_ending"):
		push_error("La scelta conclusiva non compare nell'archivio illustrato.")
		quit(1)
		return
	if archive_panel.has_method("get_progress_count") or not archive_panel.find_children("*", "ProgressBar", true, false).is_empty():
		push_error("L'archivio espone ancora un indicatore globale di completamento.")
		quit(1)
		return
	for archive_label in archive_panel.find_children("*", "Label", true, false):
		var label_text := str(archive_label.text).to_upper()
		if label_text.contains("TRACCIA COMPLETATA") or label_text.contains("TRACCIA IN CORSO") or label_text.contains("TRACCE RICOMPOSTE"):
			push_error("L'archivio presenta ancora etichette da checklist invece di schede narrative.")
			quit(1)
			return
	var partial_archive_state := {
		"station_clue": true,
		"house_memory": true,
		"cinema_reel_stage": 1,
		"river_reflection_stage": 2
	}
	archive_panel.call("refresh", 2, partial_archive_state, [])
	var partial_photo_description_found := false
	for archive_label in archive_panel.find_children("*", "Label", true, false):
		if str(archive_label.text).contains("figura tagliata dal bordo"):
			partial_photo_description_found = true
	if not partial_photo_description_found:
		push_error("La scheda della stampa in sviluppo omette la figura già visibile nel rivelatore.")
		quit(1)
		return
	if bool(archive_panel.call("is_entry_complete", "photo_18_10")):
		push_error("L'archivio marca come completata una stampa non ancora fissata.")
		quit(1)
		return
	if not bool(archive_panel.call("is_entry_complete", "station_board")):
		push_error("L'archivio non marca come completato l'indizio della stazione raccolto.")
		quit(1)
		return
	archive_panel.call("refresh", int(world.get("photo_stage")), world.get("visited"), world.get("notes"))
	if not bool(archive_panel.call("is_entry_complete", "photo_18_10")):
		push_error("L'archivio non marca come completata la stampa fissata.")
		quit(1)
		return
	for choice_case in [{"index": 1, "value": "returned"}, {"index": 2, "value": "preserved"}]:
		var state_for_choice: Dictionary = world.get("visited")
		state_for_choice.erase("archive_ending_choice")
		world.set("visited", state_for_choice)
		world.call("_start_archive_ending")
		for _line in range(3):
			world.call("_advance_dialogue")
		if not bool(ending_choices.visible):
			push_error("Le opzioni del finale non si aprono prima della scelta: " + str(choice_case["value"]))
			quit(1)
			return
		if int(choice_case["index"]) == 1:
			var notes_before_ending_back: Array = (world.get("notes") as Array).duplicate()
			world.call("_notification", Node.NOTIFICATION_WM_GO_BACK_REQUEST)
			if dialogue_panel.visible or bool(ending_choices.visible) or (world.get("visited") as Dictionary).has("archive_ending_choice") or world.get("notes") != notes_before_ending_back:
				push_error("Indietro risolve o registra impropriamente la scelta finale ancora pendente.")
				quit(1)
				return
			world.call("_start_archive_ending")
			for _line in range(3):
				world.call("_advance_dialogue")
			if not dialogue_panel.visible or not bool(ending_choices.visible):
				push_error("La scelta finale non può essere ripresa dopo aver chiuso il dialogo.")
				quit(1)
				return
		var keyboard_final_choice := InputEventKey.new()
		keyboard_final_choice.physical_keycode = KEY_2 if int(choice_case["index"]) == 1 else KEY_3
		keyboard_final_choice.pressed = true
		world.call("_unhandled_input", keyboard_final_choice)
		if str((world.get("visited") as Dictionary).get("archive_ending_choice", "")) != str(choice_case["value"]):
			push_error("Una delle tre scelte dell'archivio non viene registrata: " + str(choice_case["value"]))
			quit(1)
			return
		var ending_epilogue_text := str(world.get("dialogue_text_label").text).to_lower()
		if str(choice_case["value"]) == "shared" and (not ending_epilogue_text.contains("autorizzate") or not ending_epilogue_text.contains("non identificative")):
			push_error("L'epilogo della condivisione non delimita la selezione ai materiali autorizzati o non identificativi.")
			quit(1)
			return
		if str(choice_case["value"]) == "returned" and (not ending_epilogue_text.contains("destinatario sostenuto da elementi attendibili") or not ending_epilogue_text.contains("restano in custodia")):
			push_error("L'epilogo della restituzione non distingue i destinatari attendibili dai materiali ancora in custodia.")
			quit(1)
			return
		var choice_art := world.get_node_or_null("DarkroomInteriorArt")
		if choice_art == null or str(choice_art.get("archive_choice")) != str(choice_case["value"]):
			push_error("La scelta finale non aggiorna la traccia fisica corretta sul banco: " + str(choice_case["value"]))
			quit(1)
			return
		world.call("_advance_dialogue")
	var ending_save := ConfigFile.new()
	if ending_save.load("user://world_progress.cfg") != OK or str(ending_save.get_value("world", "visited", {}).get("archive_ending_choice", "")) != "preserved":
		push_error("La scelta del quarto movimento non sopravvive al salvataggio.")
		quit(1)
		return
	var darkroom_ending_art := world.get_node_or_null("DarkroomInteriorArt")
	if darkroom_ending_art == null or str(darkroom_ending_art.get("archive_choice")) != "preserved":
		push_error("La scelta conclusiva non aggiorna l'elemento fisico della camera oscura.")
		quit(1)
		return
	world.call("_start_archive_ending")
	if bool(world.get("dialogue_panel").visible):
		push_error("Il finale può essere riaperto e modificato dopo la decisione conclusiva.")
		quit(1)
		return
	var ending_reaction_cases := [
		{"choice": "shared", "words": ["bacheca", "bacheca", "bacheca"]},
		{"choice": "returned", "words": ["buste", "buste", "busta"]},
		{"choice": "preserved", "words": ["scatole", "custodire", "custodirle"]}
	]
	for reaction_case in ending_reaction_cases:
		var reaction_state := {"archive_ending_choice": str(reaction_case["choice"]), "cinema_reel_stage": 2, "river_reflection_stage": 2}
		var barista_ending: Dictionary = dialogue_catalog.get_dialogue("barista", true, 3, reaction_state)
		var marta_ending: Dictionary = dialogue_catalog.get_dialogue("station_clerk", true, 3, reaction_state)
		var photographer_ending: Dictionary = dialogue_catalog.get_dialogue("photographer", true, 3, reaction_state)
		var reaction_dialogues := [barista_ending, marta_ending, photographer_ending]
		for reaction_index in range(reaction_dialogues.size()):
			var reaction_lines: Array = reaction_dialogues[reaction_index].get("lines", [])
			if reaction_lines.is_empty() or not str(reaction_lines[0]).to_lower().contains(str(reaction_case["words"][reaction_index])):
				push_error("Un personaggio non reagisce alla scelta finale: " + str(reaction_case["choice"]))
				quit(1)
				return
		if str(reaction_case["choice"]) == "returned":
			var barista_returned_text := " ".join(barista_ending.get("lines", [])).to_lower()
			var marta_returned_text := " ".join(marta_ending.get("lines", [])).to_lower()
			var photographer_returned_text := " ".join(photographer_ending.get("lines", [])).to_lower()
			if not barista_returned_text.contains("preparate solo") or not barista_returned_text.contains("destinatario attendibile") or not barista_returned_text.contains("restano qui") or barista_returned_text.contains("sono partite") or barista_returned_text.contains("sono state consegnate"):
				push_error("Il barista non distingue le buste preparate per destinatari attendibili dai materiali che restano in custodia.")
				quit(1)
				return
			if not marta_returned_text.contains("preparato le buste") or marta_returned_text.contains("restituito"):
				push_error("Marta presenta come completata una restituzione che il protagonista ha soltanto preparato.")
				quit(1)
				return
			if not photographer_returned_text.contains("preparato le buste") or photographer_returned_text.contains("restituito"):
				push_error("La fotografa presenta come completata una restituzione che il protagonista ha soltanto preparato.")
				quit(1)
				return
	var shared_reactions: Array = [
		dialogue_catalog.get_dialogue("barista", true, 3, {"archive_ending_choice": "shared"}),
		dialogue_catalog.get_dialogue("station_clerk", true, 3, {"archive_ending_choice": "shared"}),
		dialogue_catalog.get_dialogue("photographer", true, 3, {"archive_ending_choice": "shared"})
	]
	for shared_reaction in shared_reactions:
		var shared_text := " ".join(shared_reaction.get("lines", [])).to_lower()
		if not shared_text.contains("autorizzat") or not shared_text.contains("non identificativ"):
			push_error("La scelta di condivisione non chiarisce i limiti di consenso e identificazione.")
			quit(1)
			return

	if str(journal_panel.call("format_archive_note", "Cinema: la bobina mostra un pacco.")) != "OSSERVATO · CINEMA — la bobina mostra un pacco.":
		push_error("La migrazione delle vecchie note del cinema non conserva la provenienza osservativa.")
		quit(1)
		return
	if not str(journal_panel.call("format_archive_note", "Lungofiume: potrebbero essere le persone della bobina.")).begins_with("APPUNTO · CONFRONTO DA RICONTROLLARE"):
		push_error("Una vecchia nota ambigua viene promossa erroneamente a fatto osservato.")
		quit(1)
		return
	if not str(journal_panel.call("format_archive_note", "Una frase senza fonte.")).begins_with("APPUNTO · FONTE NON SPECIFICATA"):
		push_error("Una nota legacy priva di attribuzione viene presentata come fatto.")
		quit(1)
		return
	if not str(journal_panel.call("format_archive_note", "Hai mostrato la fotografia alla fotografa. Ha riconosciuto il cestino di vimini della bicicletta di Lidia.")).begins_with("RACCONTATO · LA FOTOGRAFA"):
		push_error("Una vecchia nota di riconoscimento non viene migrata come testimonianza.")
		quit(1)
		return
	if not str(journal_panel.call("format_archive_note", "Hai scelto di non mostrare la fotografia alla fotografa. Per ora hai tenuto per te ciò che hai trovato.")).begins_with("ANNOTATO · SCELTA"):
		push_error("Una vecchia nota di scelta non viene migrata come annotazione.")
		quit(1)
		return

	# The archive must preserve the three outcomes as distinct visual records,
	# not merely change the heading while reusing one generic thumbnail.
	var ending_artwork_cases := [
		{"choice": "shared", "artwork": "archive_ending_shared"},
		{"choice": "returned", "artwork": "archive_ending_returned"},
		{"choice": "preserved", "artwork": "archive_ending_preserved"}
	]
	for artwork_case in ending_artwork_cases:
		journal_panel.call("refresh", 3, {"archive_ending_choice": str(artwork_case["choice"])}, [])
		if str(journal_panel.call("get_entry_artwork_kind", "archive_ending")) != str(artwork_case["artwork"]):
			push_error("La scheda d'archivio non distingue visivamente l'esito: " + str(artwork_case["choice"]))
			quit(1)
			return
		if str(journal_panel.call("get_entry_record_type", "archive_ending")) != "ANNOTATO · DESTINAZIONE":
			push_error("La scelta conclusiva non è presentata come annotazione di destinazione.")
			quit(1)
			return
		if str(artwork_case["choice"]) == "returned":
			var returned_record_is_preparation := false
			for archive_label in journal_panel.find_children("*", "Label", true, false):
				var returned_text := str(archive_label.text)
				if returned_text.contains("Hai preparato buste") and returned_text.contains("non vengono spedite per supposizione") and not returned_text.contains("Hai restituito"):
					returned_record_is_preparation = true
			if not returned_record_is_preparation:
				push_error("La scelta di restituzione afferma un invio non avvenuto invece di registrare le buste preparate.")
				quit(1)
				return
	journal_panel.call("refresh", int(world.get("photo_stage")), world.get("visited"), world.get("notes"))

	# Malformed narrative fields must not unlock scenes or choices.
	var invalid_progress_save := ConfigFile.new()
	invalid_progress_save.set_value("world", "schema_version", 1)
	invalid_progress_save.set_value("world", "visited", {
		"cinema_reel_stage": 99,
		"river_reflection_stage": -1,
		"photographer_choice": "invented",
		"archive_ending_choice": "invented",
		"station_clue": "true",
		"house_memory": 1,
		"player_position": Vector2(445, 530)
	})
	invalid_progress_save.set_value("world", "current_room", 42)
	invalid_progress_save.set_value("world", "talked_to", {"barista": "false", "photographer": true})
	invalid_progress_save.set_value("world", "notes", [123, " Nota valida ", {"unexpected": true}])
	invalid_progress_save.set_value("world", "photo_stage", 99)
	if invalid_progress_save.save("user://world_progress.cfg") != OK:
		push_error("Impossibile creare il fixture di progressione non valida.")
		quit(1)
		return
	world.set("progress_save_blocked", false)
	world.call("_load_progress")
	var sanitized_progress: Dictionary = world.get("visited")
	var sanitized_talked: Dictionary = world.get("talked_to")
	var sanitized_notes: Array = world.get("notes")
	if int(world.get("photo_stage")) != 0 or sanitized_progress.has("cinema_reel_stage") or sanitized_progress.has("river_reflection_stage") or sanitized_progress.has("photographer_choice") or sanitized_progress.has("archive_ending_choice") or sanitized_progress.has("station_clue") or sanitized_progress.has("house_memory") or str(world.get("current_room")) != "" or sanitized_talked.has("barista") or not bool(sanitized_talked.get("photographer", false)) or sanitized_notes != ["Nota valida"]:
		push_error("Valori di progressione, stanza o dialoghi non validi non vengono scartati durante il caricamento.")
		quit(1)
		return

	# Notebook limits must be enforced even when a save contains oversized entries.
	var bounded_notes: Array = []
	for note_index in range(105):
		bounded_notes.append("n".repeat(2100) if note_index == 0 else "Nota %d" % note_index)
	var oversized_notes_save := ConfigFile.new()
	oversized_notes_save.set_value("world", "schema_version", 1)
	oversized_notes_save.set_value("world", "visited", {})
	oversized_notes_save.set_value("world", "current_room", "")
	oversized_notes_save.set_value("world", "talked_to", {})
	oversized_notes_save.set_value("world", "notes", bounded_notes)
	oversized_notes_save.set_value("world", "photo_stage", 0)
	if oversized_notes_save.save("user://world_progress.cfg") != OK:
		push_error("Impossibile creare il fixture con appunti sovradimensionati.")
		quit(1)
		return
	world.set("progress_save_blocked", false)
	world.call("_load_progress")
	var bounded_loaded_notes: Array = world.get("notes")
	if bounded_loaded_notes.size() != 100 or str(bounded_loaded_notes[0]).length() != 2000:
		push_error("I limiti di quantità o lunghezza degli appunti non vengono applicati.")
		quit(1)
		return

	# A save produced by a newer game version must remain untouched.
	var future_schema := ConfigFile.new()
	future_schema.set_value("world", "schema_version", 99)
	future_schema.set_value("world", "future_marker", "keep-this-data")
	if future_schema.save("user://world_progress.cfg") != OK:
		push_error("Impossibile creare il fixture di schema futuro.")
		quit(1)
		return
	world.set("progress_save_blocked", false)
	world.call("_load_progress")
	if not bool(world.get("progress_save_blocked")):
		push_error("Uno schema di salvataggio futuro non blocca le scritture.")
		quit(1)
		return
	world.call("_save_progress")
	var future_schema_check := ConfigFile.new()
	if future_schema_check.load("user://world_progress.cfg") != OK or int(future_schema_check.get_value("world", "schema_version", -1)) != 99 or str(future_schema_check.get_value("world", "future_marker", "")) != "keep-this-data":
		push_error("Il salvataggio di una versione futura è stato sovrascritto.")
		quit(1)
		return
	# A malformed schema type must be rejected just like an unsupported future version.
	var malformed_schema := ConfigFile.new()
	malformed_schema.set_value("world", "schema_version", "1")
	malformed_schema.set_value("world", "schema_marker", "keep-malformed-schema")
	if malformed_schema.save("user://world_progress.cfg") != OK:
		push_error("Impossibile creare il fixture con schema non numerico.")
		quit(1)
		return
	world.set("progress_save_blocked", false)
	world.call("_load_progress")
	if not bool(world.get("progress_save_blocked")):
		push_error("Uno schema con tipo errato non blocca le scritture.")
		quit(1)
		return
	world.call("_save_progress")
	var malformed_schema_check := ConfigFile.new()
	if malformed_schema_check.load("user://world_progress.cfg") != OK or str(malformed_schema_check.get_value("world", "schema_marker", "")) != "keep-malformed-schema":
		push_error("Il salvataggio con schema malformato è stato sovrascritto.")
		quit(1)
		return

	# A corrupt primary save without a valid backup must also be preserved.
	var backup_path := ProjectSettings.globalize_path("user://world_progress.bak")
	if FileAccess.file_exists("user://world_progress.bak"):
		DirAccess.remove_absolute(backup_path)
	var unbacked_corrupt := FileAccess.open("user://world_progress.cfg", FileAccess.WRITE)
	if unbacked_corrupt == null:
		push_error("Impossibile creare il fixture corrotto senza backup.")
		quit(1)
		return
	unbacked_corrupt.store_string("[unrecoverable-corruption")
	unbacked_corrupt.close()
	world.set("progress_save_blocked", false)
	world.call("_load_progress")
	if not bool(world.get("progress_save_blocked")):
		push_error("Un salvataggio corrotto senza backup non blocca le scritture.")
		quit(1)
		return
	world.call("_save_progress")
	if FileAccess.get_file_as_string("user://world_progress.cfg") != "[unrecoverable-corruption":
		push_error("Il salvataggio corrotto senza backup è stato sovrascritto.")
		quit(1)
		return

	# Ambient illustration nodes should update their phase every frame but redraw at a bounded 30 Hz.
	for art_script_path in ["res://scripts/cinema_screen_art.gd", "res://scripts/house_receipt_art.gd", "res://scripts/station_timetable_art.gd"]:
		var art_node = load(art_script_path).new()
		art_node.call("_process", 0.01)
		var first_redraw_elapsed := float(art_node.get("redraw_elapsed"))
		if first_redraw_elapsed < 0.009 or first_redraw_elapsed > 0.011:
			push_error("Il timer di redraw ambientale non accumula il delta: " + art_script_path)
			art_node.free()
			quit(1)
			return
		art_node.call("_process", 0.03)
		var throttled_redraw_elapsed := float(art_node.get("redraw_elapsed"))
		if throttled_redraw_elapsed < 0.0 or throttled_redraw_elapsed >= 0.01:
			push_error("Il redraw ambientale non è limitato a circa 30 Hz: " + art_script_path)
			art_node.free()
			quit(1)
			return
		art_node.free()

	watchdog.stop()
	print("Gameplay regression passed: controls, Y-sort, photography, illustrated archive, dialogue catalog, Marta, physical doors, cinema reel puzzle, fourth movement choices, versioned saves, safe backup recovery, future-schema and malformed-schema preservation, invalid progression, dialogue and bounded notebook sanitization, corrupt-save protection and lifecycle saves.")
	quit(0)
