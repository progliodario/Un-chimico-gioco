extends Node2D

const WORLD_SIZE := Vector2(3200, 2200)
const SAVE_PATH := "user://world_progress.cfg"
const SAVE_TEMP_PATH := "user://world_progress.tmp.cfg"
const SAVE_BACKUP_PATH := "user://world_progress.bak"
const SAVE_SCHEMA_VERSION := 1
const HUD_UPDATE_INTERVAL := 0.1
const PLAZA_PAVING_TEXTURE: Texture2D = preload("res://art/plaza_paving.svg")
const BAR_FACADE_TEXTURE: Texture2D = preload("res://art/bar_facade_plaster.svg")
const BAR_ROOF_TEXTURE: Texture2D = preload("res://art/bar_roof_tiles.svg")
const BAR_DOOR_TEXTURE: Texture2D = preload("res://art/bar_door_wood.svg")
const BAR_WINDOW_TEXTURE: Texture2D = preload("res://art/bar_window_glass.svg")
const BAR_THRESHOLD_TEXTURE: Texture2D = preload("res://art/bar_threshold_stone.svg")
const BAR_LINTEL_TEXTURE: Texture2D = preload("res://art/bar_lintel_stone.svg")
const DIALOGUE_CATALOG = preload("res://scripts/dialogue_catalog.gd")
const HOTSPOTS := [
	{"id":"darkroom","name":"Camera oscura","position":Vector2(445, 510),"hint":"Una luce rossa filtra dalla porta. Qui comincia il lavoro sulle fotografie.","radius":76},
	{"id":"square","name":"Piazza del paese","position":Vector2(1320, 790),"hint":"Il bar è aperto. La piazza sembra il posto giusto per chiedere notizie.","radius":100},
	{"id":"station","name":"Vecchia stazione","position":Vector2(2530, 480),"hint":"Il tabellone degli orari è fermo da anni, ma la sala d'attesa è ancora illuminata.","radius":90},
	{"id":"house","name":"Casa dimenticata","position":Vector2(675, 1750),"hint":"La finestra al piano terra è socchiusa. Qualcuno potrebbe essere passato di recente.","radius":90},
	{"id":"river","name":"Lungofiume","position":Vector2(2010, 1660),"hint":"L'acqua porta con sé foglie e piccoli oggetti. Una persona siede vicino al ponte.","radius":100},
	{"id":"cinema","name":"Vecchio cinema","position":Vector2(2595, 1590),"hint":"La locandina è scolorita, ma dalla cabina arriva un rumore regolare.","radius":95}
]

var player: CharacterBody2D
var location_label: Label
var hint_label: Label
var interact_button: Button
var notebook_panel: PanelContainer
var notebook_label: Label
var dialogue_panel: PanelContainer
var dialogue_scroll: ScrollContainer
var dialogue_content: VBoxContainer
var dialogue_speaker_label: Label
var dialogue_text_label: Label
var dialogue_button: Button
var dialogue_choice_container: BoxContainer
var dialogue_show_photo_button: Button
var dialogue_keep_photo_button: Button
var dialogue_archive_button: Button
var dialogue_lines: Array[String] = []
var dialogue_index := 0
var dialogue_npc_id := ""
var dialogue_choice_available := false
var dialogue_choice_resolved := false
var current_hint := "Esplora liberamente il paese. Avvicinati ai luoghi e premi OSSERVA."
var visited: Dictionary = {}
var notes: Array[String] = []
var photo_stage := 0
var talked_to: Dictionary = {}
var npcs: Array[Node2D] = []
var current_room := ""
var autosave_elapsed := 0.0
var hud_update_elapsed := 0.0
var progress_save_blocked := false
var progress_recovered_from_backup := false
var darkroom_art: Node2D
var soundscape_player: AudioStreamPlayer
var soundscape_secondary_player: AudioStreamPlayer
var soundscape_tween: Tween
var active_soundscape := ""
var hud_top_panel: PanelContainer
var hud_hint_panel: PanelContainer
var hud_hint_available_for_viewport := true
var hud_notebook_button: Button
var hud_joystick: Control

const ROOM_ENTRIES := {
	"darkroom": {"outside":Vector2(445,510),"inside":Vector2(445,390),"name":"Camera oscura"},
	"square": {"outside":Vector2(1270,790),"inside":Vector2(1270,640),"name":"Bar della piazza"},
	"station": {"outside":Vector2(2530,480),"inside":Vector2(2530,370),"name":"Sala d'attesa"},
	"house": {"outside":Vector2(675,1750),"inside":Vector2(675,1680),"name":"Casa dimenticata"},
	"cinema": {"outside":Vector2(2595,1590),"inside":Vector2(2595,1510),"name":"Vecchio cinema"}
}

const ROOM_INTERIOR_BOUNDS := {
	"darkroom": Rect2(285, 255, 320, 193),
	"square": Rect2(1125, 515, 290, 183),
	"station": Rect2(2385, 255, 290, 173),
	"house": Rect2(515, 1475, 320, 253),
	"cinema": Rect2(2425, 1335, 340, 233)
}

func _ready() -> void:
	y_sort_enabled = true
	_load_progress()
	_build_collisions()
	_build_player()
	_build_npcs()
	_build_props()
	_build_town_lamp_glows()
	_build_river_water_art()
	_build_darkroom_art()
	_build_river_plate_art()
	_build_cinema_screen_art()
	_build_cinema_beam_art()
	_build_station_timetable_art()
	_build_house_receipt_art()
	_build_hud()
	_build_soundscape()
	queue_redraw()
	_update_nearby()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and (event as InputEventKey).echo:
		return
	if is_instance_valid(dialogue_panel) and dialogue_panel.visible and event.is_action_pressed("archive_close"):
		_dismiss_dialogue()
		get_viewport().set_input_as_handled()
		return
	if is_instance_valid(notebook_panel) and notebook_panel.visible and event.is_action_pressed("archive_close"):
		_toggle_notebook()
		get_viewport().set_input_as_handled()
		return
	if is_instance_valid(dialogue_panel) and dialogue_panel.visible and dialogue_choice_container.visible:
		if event.is_action_pressed("dialogue_choice_1"):
			_on_dialogue_choice(0)
			get_viewport().set_input_as_handled()
			return
		if event.is_action_pressed("dialogue_choice_2"):
			_on_dialogue_choice(1)
			get_viewport().set_input_as_handled()
			return
		if event.is_action_pressed("dialogue_choice_3") and dialogue_archive_button.visible:
			_on_dialogue_choice(2)
			get_viewport().set_input_as_handled()
			return
	if event.is_action_pressed("journal"):
		_toggle_notebook()
		get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("interact"):
		_interact()
		get_viewport().set_input_as_handled()


func _notification(what: int) -> void:
	match what:
		NOTIFICATION_APPLICATION_PAUSED, NOTIFICATION_APPLICATION_FOCUS_OUT:
			_save_progress()
			_cancel_exploration_input()
			_set_soundscape_paused(true)
		NOTIFICATION_APPLICATION_RESUMED, NOTIFICATION_APPLICATION_FOCUS_IN:
			_set_soundscape_paused(false)
		NOTIFICATION_WM_GO_BACK_REQUEST:
			if is_instance_valid(dialogue_panel) and dialogue_panel.visible:
				_dismiss_dialogue()
			elif is_instance_valid(notebook_panel) and notebook_panel.visible:
				_toggle_notebook()
			else:
				_save_progress()
		NOTIFICATION_WM_CLOSE_REQUEST:
			_save_progress()


func _dismiss_dialogue() -> void:
	if not is_instance_valid(dialogue_panel) or not dialogue_panel.visible:
		return
	# Back/Escape dismisses the modal without resolving a pending choice or
	# recording an unfinished conversation as completed. The player can reopen
	# the conversation later and read it from the beginning.
	dialogue_panel.visible = false
	dialogue_choice_container.visible = false
	dialogue_button.visible = true
	dialogue_choice_available = false
	dialogue_choice_resolved = false
	dialogue_lines.clear()
	dialogue_index = 0
	dialogue_npc_id = ""
	if is_instance_valid(player):
		player.call("set_input_locked", false)
	_save_progress()
	_update_nearby()


func _cancel_exploration_input() -> void:
	# A pause/focus transition can interrupt a held touch before its release
	# reaches the joystick. Clear both the pointer owner and the player's
	# movement vector; do not leave a stale direction for the next frame.
	if is_instance_valid(hud_joystick):
		hud_joystick.call("cancel_input")
	if is_instance_valid(player):
		player.call("set_touch_direction", Vector2.ZERO)


func _set_soundscape_paused(paused: bool) -> void:
	if is_instance_valid(soundscape_player):
		soundscape_player.stream_paused = paused
	if is_instance_valid(soundscape_secondary_player):
		soundscape_secondary_player.stream_paused = paused


func _build_player() -> void:
	player = CharacterBody2D.new()
	player.set_script(preload("res://scripts/player.gd"))
	player.position = Vector2(445, 530)
	if visited.has("player_position"):
		player.position = visited["player_position"]
	add_child(player)
	var camera := player.get_node_or_null("Camera2D")
	if camera:
		camera.limit_left = 0
		camera.limit_top = 0
		camera.limit_right = int(WORLD_SIZE.x)
		camera.limit_bottom = int(WORLD_SIZE.y)

func _build_npcs() -> void:
	var barista := Node2D.new()
	barista.set_script(preload("res://scripts/npc.gd"))
	barista.set("character_id", "barista")
	barista.set("character_name", "Il barista")
	barista.set("coat_color", Color("#53635b"))
	barista.position = Vector2(1370, 640)
	add_child(barista)
	_add_npc_collision(barista)
	npcs.append(barista)

	var photographer := Node2D.new()
	photographer.set_script(preload("res://scripts/npc.gd"))
	photographer.set("character_id", "photographer")
	photographer.set("character_name", "La fotografa")
	photographer.set("coat_color", Color("#725b59"))
	photographer.position = Vector2(2070, 1590)
	add_child(photographer)
	_add_npc_collision(photographer)
	npcs.append(photographer)

	var station_clerk := Node2D.new()
	station_clerk.set_script(preload("res://scripts/npc.gd"))
	station_clerk.set("character_id", "station_clerk")
	station_clerk.set("character_name", "Marta")
	station_clerk.set("coat_color", Color("#66716c"))
	station_clerk.position = Vector2(2640, 420)
	add_child(station_clerk)
	_add_npc_collision(station_clerk)
	npcs.append(station_clerk)

func _add_npc_collision(npc: Node2D) -> void:
	var body := StaticBody2D.new()
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 12.0
	shape.shape = circle
	body.add_child(shape)
	npc.add_child(body)

func _build_props() -> void:
	var trees := [
		Vector2(130,980),Vector2(300,1120),Vector2(930,300),Vector2(900,1000),
		Vector2(1030,1760),Vector2(2100,350),Vector2(2240,1180),Vector2(2920,1080),
		Vector2(2950,1840),Vector2(400,1900),Vector2(820,1950),Vector2(2100,1940),
		Vector2(1500,350),Vector2(1850,480),Vector2(2800,800),Vector2(300,350)
	]
	for tree_position in trees:
		_add_world_prop("tree", tree_position)
	for bench_position in [Vector2(970,850), Vector2(1590,690), Vector2(1250,930)]:
		_add_world_prop("bench", bench_position)
	for lamp_position in [Vector2(1020,590), Vector2(1650,850), Vector2(2200,1480), Vector2(2030,500)]:
		_add_world_prop("lamp", lamp_position)

	# Everyday objects make each district readable without introducing new systems.
	for planter_position in [Vector2(1110,735), Vector2(1510,735), Vector2(1085,930), Vector2(1515,930)]:
		_add_world_prop("planter", planter_position)
	_add_world_prop("bicycle", Vector2(1450,875))
	_add_world_prop("noticeboard", Vector2(1160,665))
	_add_world_prop("mailbox", Vector2(430,1745))
	for crate_position in [Vector2(2315,505), Vector2(2350,505)]:
		_add_world_prop("crate", crate_position)
	for bin_position in [Vector2(1570,900), Vector2(2835,1570)]:
		_add_world_prop("trash_bin", bin_position)
	for awning_position in [Vector2(1140,475), Vector2(1370,475)]:
		_add_world_prop("awning", awning_position)
	for flowerbed_position in [Vector2(970,740), Vector2(1690,900)]:
		_add_world_prop("flowerbed", flowerbed_position)
	for fence_position in [Vector2(450,1810), Vector2(790,1810)]:
		_add_world_prop("fence", fence_position)
	_add_world_prop("clothesline", Vector2(900,1705))
	_add_world_prop("street_sign", Vector2(1880,770))


func _add_world_prop(kind: String, world_position: Vector2) -> void:
	var prop := Node2D.new()
	prop.set_script(preload("res://scripts/world_prop.gd"))
	prop.set("prop_kind", kind)
	prop.add_to_group("world_props")
	prop.position = world_position
	add_child(prop)


func _build_town_lamp_glows() -> void:
	var lamp_positions := [
		Vector2(1020, 590),
		Vector2(1650, 850),
		Vector2(2200, 1480),
		Vector2(2030, 500)
	]
	for index in range(lamp_positions.size()):
		var glow := Node2D.new()
		glow.name = "TownLampGlow_%d" % index
		glow.set_script(preload("res://scripts/town_lamp_glow_art.gd"))
		glow.position = lamp_positions[index]
		add_child(glow)


func _build_soundscape() -> void:
	if DisplayServer.get_name() == "headless":
		return
	soundscape_player = AudioStreamPlayer.new()
	soundscape_player.name = "SoundscapePrimary"
	soundscape_player.volume_db = -20.0
	add_child(soundscape_player)
	soundscape_secondary_player = AudioStreamPlayer.new()
	soundscape_secondary_player.name = "SoundscapeSecondary"
	soundscape_secondary_player.volume_db = -42.0
	add_child(soundscape_secondary_player)
	_update_soundscape(true)


func _update_soundscape(force: bool = false) -> void:
	if not is_instance_valid(soundscape_player) or not is_instance_valid(soundscape_secondary_player):
		return
	var next_soundscape := "town"
	if current_room == "darkroom":
		next_soundscape = "darkroom"
	elif current_room == "cinema":
		next_soundscape = "cinema"
	if not force and next_soundscape == active_soundscape:
		return
	var sound_paths := {
		"town": "res://audio/town_ambience.wav",
		"darkroom": "res://audio/darkroom_ambience.wav",
		"cinema": "res://audio/cinema_projector.wav"
	}
	var stream := load(str(sound_paths[next_soundscape])) as AudioStreamWAV
	if stream == null or stream.data.is_empty():
		push_warning("Soundscape non disponibile: %s." % next_soundscape)
		return
	stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	stream.loop_begin = 0
	stream.loop_end = stream.data.size() / 2
	if force:
		if is_instance_valid(soundscape_tween):
			soundscape_tween.kill()
		soundscape_player.stop()
		soundscape_secondary_player.stop()
		soundscape_player.stream = stream
		soundscape_player.volume_db = -20.0
		soundscape_player.play()
		active_soundscape = next_soundscape
		return

	# If another transition begins mid-fade, keep the louder bed and replace
	# the quieter player. This avoids stacking loops or leaving stale audio.
	var source_player := soundscape_player
	var target_player := soundscape_secondary_player
	if target_player.playing and target_player.volume_db > source_player.volume_db:
		var swap_player := source_player
		source_player = target_player
		target_player = swap_player
	if is_instance_valid(soundscape_tween):
		soundscape_tween.kill()
	target_player.stop()
	target_player.stream = stream
	target_player.volume_db = -42.0
	target_player.play()
	var transition := create_tween()
	transition.set_parallel(true)
	transition.tween_property(target_player, "volume_db", -20.0, 1.6)
	transition.tween_property(source_player, "volume_db", -42.0, 1.6)
	transition.finished.connect(func() -> void:
		if is_instance_valid(source_player):
			source_player.stop()
	)
	soundscape_tween = transition
	soundscape_player = target_player
	soundscape_secondary_player = source_player
	active_soundscape = next_soundscape


func _build_river_water_art() -> void:
	var water := Node2D.new()
	water.name = "RiverWaterArt"
	water.set_script(preload("res://scripts/river_water_art.gd"))
	add_child(water)


func _build_river_plate_art() -> void:
	var plate := Node2D.new()
	plate.name = "RiverPlateArt"
	plate.set_script(preload("res://scripts/river_plate_art.gd"))
	plate.position = Vector2(2010, 1660)
	plate.set("plate_stage", int(visited.get("river_reflection_stage", 0)))
	add_child(plate)


func _build_cinema_screen_art() -> void:
	var screen := Node2D.new()
	screen.name = "CinemaProjectionScreenArt"
	screen.set_script(preload("res://scripts/cinema_screen_art.gd"))
	screen.position = Vector2(2740, 1422)
	screen.call("set_reel_stage", int(visited.get("cinema_reel_stage", 0)))
	add_child(screen)


func _build_cinema_beam_art() -> void:
	var beam := Node2D.new()
	beam.name = "CinemaProjectorBeamArt"
	beam.set_script(preload("res://scripts/cinema_beam_art.gd"))
	beam.position = Vector2(2620, 1422)
	add_child(beam)


func _build_station_timetable_art() -> void:
	var timetable := Node2D.new()
	timetable.name = "StationTimetableArt"
	timetable.set_script(preload("res://scripts/station_timetable_art.gd"))
	timetable.position = Vector2(2530, 300)
	timetable.call("set_clue_found", bool(visited.get("station_clue", false)))
	add_child(timetable)


func _build_house_receipt_art() -> void:
	var receipt := Node2D.new()
	receipt.name = "HouseReceiptArt"
	receipt.set_script(preload("res://scripts/house_receipt_art.gd"))
	receipt.position = Vector2(675, 1580)
	receipt.call("set_memory_revealed", bool(visited.get("house_memory", false)))
	add_child(receipt)


func _build_darkroom_art() -> void:
	# The node also carries persistent presentation state in headless tests; drawing itself stays disabled there.
	darkroom_art = Node2D.new()
	darkroom_art.name = "DarkroomInteriorArt"
	darkroom_art.set_script(preload("res://scripts/darkroom_art.gd"))
	darkroom_art.position = Vector2(274, 244)
	darkroom_art.set("photo_stage", photo_stage)
	darkroom_art.set("archive_choice", str(visited.get("archive_ending_choice", "")))
	add_child(darkroom_art)


func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)

	hud_top_panel = PanelContainer.new()
	hud_top_panel.name = "TopHudPanel"
	hud_top_panel.position = Vector2(18, 18)
	hud_top_panel.custom_minimum_size = Vector2(260, 48)
	hud_top_panel.add_theme_stylebox_override("panel", _panel_style())
	layer.add_child(hud_top_panel)
	location_label = Label.new()
	location_label.text = "LA LUCE LATENTE  •  IL PAESE"
	location_label.add_theme_font_size_override("font_size", 17)
	location_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	location_label.add_theme_color_override("font_color", Color("#eee3d0"))
	hud_top_panel.add_child(location_label)

	hud_notebook_button = Button.new()
	hud_notebook_button.name = "ArchiveButton"
	hud_notebook_button.text = "ARCHIVIO"
	hud_notebook_button.custom_minimum_size = Vector2(88, 44)
	hud_notebook_button.anchor_left = 1.0
	hud_notebook_button.anchor_right = 1.0
	hud_notebook_button.offset_left = -170
	hud_notebook_button.offset_top = 18
	hud_notebook_button.offset_right = -18
	hud_notebook_button.offset_bottom = 62
	hud_notebook_button.pressed.connect(_toggle_notebook)
	layer.add_child(hud_notebook_button)

	hud_hint_panel = PanelContainer.new()
	hud_hint_panel.name = "HintHudPanel"
	hud_hint_panel.anchor_left = 0.5
	hud_hint_panel.anchor_top = 1.0
	hud_hint_panel.anchor_right = 0.5
	hud_hint_panel.anchor_bottom = 1.0
	hud_hint_panel.offset_left = -220
	hud_hint_panel.offset_top = -88
	hud_hint_panel.offset_right = 220
	hud_hint_panel.offset_bottom = -14
	hud_hint_panel.add_theme_stylebox_override("panel", _panel_style())
	layer.add_child(hud_hint_panel)
	hint_label = Label.new()
	hint_label.text = current_hint
	hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint_label.add_theme_font_size_override("font_size", 14)
	hint_label.add_theme_color_override("font_color", Color("#eee3d0"))
	hud_hint_panel.add_child(hint_label)

	notebook_panel = PanelContainer.new()
	notebook_panel.set_script(preload("res://scripts/photo_archive.gd"))
	notebook_panel.anchor_left = 0.08
	notebook_panel.anchor_top = 0.12
	notebook_panel.anchor_right = 0.92
	notebook_panel.anchor_bottom = 0.88
	notebook_panel.visible = false
	layer.add_child(notebook_panel)
	notebook_panel.close_requested.connect(_toggle_notebook)
	notebook_label = notebook_panel.get("notes_label")
	_refresh_notebook()

	hud_joystick = Control.new()
	hud_joystick.name = "VirtualJoystick"
	hud_joystick.set_script(preload("res://scripts/virtual_joystick.gd"))
	hud_joystick.anchor_left = 0.0
	hud_joystick.anchor_top = 1.0
	hud_joystick.anchor_right = 0.0
	hud_joystick.anchor_bottom = 1.0
	hud_joystick.offset_left = 16
	hud_joystick.offset_top = -184
	hud_joystick.offset_right = 174
	hud_joystick.offset_bottom = -16
	hud_joystick.connect("direction_changed", Callable(player, "set_touch_direction"))
	layer.add_child(hud_joystick)

	interact_button = Button.new()
	interact_button.text = "OSSERVA"
	interact_button.custom_minimum_size = Vector2(88, 44)
	interact_button.anchor_left = 1.0
	interact_button.anchor_top = 1.0
	interact_button.anchor_right = 1.0
	interact_button.anchor_bottom = 1.0
	interact_button.offset_left = -162
	interact_button.offset_top = -112
	interact_button.offset_right = -18
	interact_button.offset_bottom = -22
	interact_button.add_theme_font_size_override("font_size", 17)
	interact_button.pressed.connect(_interact)
	layer.add_child(interact_button)

	dialogue_panel = PanelContainer.new()
	dialogue_panel.anchor_left = 0.5
	dialogue_panel.anchor_top = 0.5
	dialogue_panel.anchor_right = 0.5
	dialogue_panel.anchor_bottom = 0.5
	dialogue_panel.offset_left = -230
	dialogue_panel.offset_top = -105
	dialogue_panel.offset_right = 230
	dialogue_panel.offset_bottom = 105
	dialogue_panel.visible = false
	dialogue_panel.add_theme_stylebox_override("panel", _panel_style())
	layer.add_child(dialogue_panel)
	dialogue_scroll = ScrollContainer.new()
	dialogue_scroll.name = "DialogueScroll"
	dialogue_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dialogue_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	dialogue_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	dialogue_scroll.follow_focus = true
	dialogue_panel.add_child(dialogue_scroll)
	dialogue_content = VBoxContainer.new()
	dialogue_content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dialogue_content.add_theme_constant_override("separation", 10)
	dialogue_scroll.add_child(dialogue_content)
	dialogue_speaker_label = Label.new()
	dialogue_speaker_label.add_theme_font_size_override("font_size", 18)
	dialogue_speaker_label.add_theme_color_override("font_color", Color("#e5cda7"))
	dialogue_content.add_child(dialogue_speaker_label)
	dialogue_text_label = Label.new()
	dialogue_text_label.custom_minimum_size = Vector2(420, 92)
	dialogue_text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_text_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	dialogue_text_label.add_theme_font_size_override("font_size", 16)
	dialogue_text_label.add_theme_color_override("font_color", Color("#eee3d0"))
	dialogue_content.add_child(dialogue_text_label)
	dialogue_choice_container = BoxContainer.new()
	dialogue_choice_container.vertical = false
	dialogue_choice_container.add_theme_constant_override("separation", 10)
	dialogue_choice_container.visible = false
	dialogue_content.add_child(dialogue_choice_container)
	dialogue_show_photo_button = Button.new()
	dialogue_show_photo_button.text = "MOSTRA LA FOTO"
	dialogue_show_photo_button.custom_minimum_size = Vector2(88, 44)
	dialogue_show_photo_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dialogue_show_photo_button.pressed.connect(_on_dialogue_choice.bind(0))
	dialogue_choice_container.add_child(dialogue_show_photo_button)
	dialogue_keep_photo_button = Button.new()
	dialogue_keep_photo_button.text = "TIENILA PER TE"
	dialogue_keep_photo_button.custom_minimum_size = Vector2(88, 44)
	dialogue_keep_photo_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dialogue_keep_photo_button.pressed.connect(_on_dialogue_choice.bind(1))
	dialogue_choice_container.add_child(dialogue_keep_photo_button)
	dialogue_archive_button = Button.new()
	dialogue_archive_button.text = "CUSTODISCI"
	dialogue_archive_button.custom_minimum_size = Vector2(88, 44)
	dialogue_archive_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dialogue_archive_button.visible = false
	dialogue_archive_button.pressed.connect(_on_dialogue_choice.bind(2))
	dialogue_choice_container.add_child(dialogue_archive_button)
	dialogue_button = Button.new()
	dialogue_button.text = "AVANTI"
	dialogue_button.custom_minimum_size = Vector2(88, 44)
	dialogue_button.size_flags_horizontal = Control.SIZE_SHRINK_END
	dialogue_button.pressed.connect(_advance_dialogue)
	dialogue_content.add_child(dialogue_button)
	get_viewport().size_changed.connect(_on_hud_viewport_resized)
	_layout_hud_for_viewport(get_viewport().get_visible_rect().size, _get_hud_safe_insets(get_viewport().get_visible_rect().size))


func _on_hud_viewport_resized() -> void:
	_layout_hud_for_viewport(get_viewport().get_visible_rect().size, _get_hud_safe_insets(get_viewport().get_visible_rect().size))


func _get_hud_safe_insets(viewport_size: Vector2) -> Vector4:
	if OS.get_name() != "Android" and OS.get_name() != "iOS":
		return Vector4.ZERO
	var safe_area: Rect2i = DisplayServer.get_display_safe_area()
	var window_position: Vector2i = DisplayServer.window_get_position()
	var window_size: Vector2i = DisplayServer.window_get_size()
	return _safe_area_to_viewport_insets(safe_area, window_position, window_size, viewport_size)


func _safe_area_to_viewport_insets(safe_area: Rect2i, window_position: Vector2i, window_size: Vector2i, viewport_size: Vector2) -> Vector4:
	if window_size.x <= 0 or window_size.y <= 0 or viewport_size.x <= 0.0 or viewport_size.y <= 0.0:
		return Vector4.ZERO
	var window_right := window_position.x + window_size.x
	var window_bottom := window_position.y + window_size.y
	var safe_left := maxi(safe_area.position.x, window_position.x)
	var safe_top := maxi(safe_area.position.y, window_position.y)
	var safe_right := mini(safe_area.end.x, window_right)
	var safe_bottom := mini(safe_area.end.y, window_bottom)
	if safe_right <= safe_left or safe_bottom <= safe_top:
		return Vector4.ZERO
	var scale := viewport_size / Vector2(window_size)
	return Vector4(
		maxf(0.0, float(safe_left - window_position.x) * scale.x),
		maxf(0.0, float(safe_top - window_position.y) * scale.y),
		maxf(0.0, float(window_right - safe_right) * scale.x),
		maxf(0.0, float(window_bottom - safe_bottom) * scale.y)
	)


func _layout_hud_for_viewport(viewport_size: Vector2, safe_insets := Vector4.ZERO) -> void:
	var width := maxf(viewport_size.x, 280.0)
	var height := maxf(viewport_size.y, 180.0)
	var inset_left := clampf(safe_insets.x, 0.0, width * 0.24)
	var inset_top := clampf(safe_insets.y, 0.0, height * 0.24)
	var inset_right := clampf(safe_insets.z, 0.0, width * 0.24)
	var inset_bottom := clampf(safe_insets.w, 0.0, height * 0.24)
	var available_width := maxf(220.0, width - inset_left - inset_right)
	var available_height := maxf(180.0, height - inset_top - inset_bottom)
	var compact := available_width < 760.0
	var touch_control_size := maxf(88.0, minf(144.0, minf((available_width - 60.0) * 0.46, available_height * 0.38)))
	hud_hint_available_for_viewport = available_height >= 208.0
	var narrow := available_width < 390.0
	var safe_center := Vector2(inset_left + available_width * 0.5, inset_top + available_height * 0.5)

	# Keep the title and archive action inside the physical display's safe rectangle.
	hud_top_panel.position = Vector2(inset_left + 12.0, inset_top + 12.0)
	hud_top_panel.custom_minimum_size = Vector2(clampf(available_width - (144.0 if narrow else 184.0), 88.0 if narrow else 168.0, 260.0), 44.0)
	location_label.add_theme_font_size_override("font_size", 13 if compact else 17)
	var archive_right_offset := -(inset_right + 12.0)
	var archive_width := 112.0 if narrow else (136.0 if compact else 158.0)
	hud_notebook_button.offset_left = archive_right_offset - archive_width
	hud_notebook_button.offset_top = inset_top + 12.0
	hud_notebook_button.offset_right = archive_right_offset
	hud_notebook_button.offset_bottom = inset_top + 56.0
	hud_notebook_button.add_theme_font_size_override("font_size", 13 if compact else 15)

	var hint_width := minf(440.0, available_width - 28.0)
	var hint_center_offset := (inset_left - inset_right) * 0.5
	hud_hint_panel.offset_left = hint_center_offset - hint_width * 0.5
	hud_hint_panel.offset_right = hint_center_offset + hint_width * 0.5
	if compact:
		# On compact viewports, place the hint in the narrow gap above the
		# touch controls. It is hidden on very short screens with no safe gap.
		hud_hint_panel.offset_top = -(inset_bottom + touch_control_size + 68.0)
		hud_hint_panel.offset_bottom = -(inset_bottom + touch_control_size + 20.0)
	else:
		hud_hint_panel.offset_top = -(inset_bottom + 88.0)
		hud_hint_panel.offset_bottom = -(inset_bottom + 14.0)
	hud_hint_panel.visible = hud_hint_available_for_viewport
	hint_label.add_theme_font_size_override("font_size", 12 if compact else 14)

	hud_joystick.offset_left = inset_left + 12.0
	hud_joystick.offset_top = -(inset_bottom + touch_control_size + 12.0)
	hud_joystick.offset_right = inset_left + 12.0 + touch_control_size
	hud_joystick.offset_bottom = -(inset_bottom + 12.0)
	interact_button.offset_left = -(inset_right + touch_control_size + 12.0)
	interact_button.offset_top = -(inset_bottom + 108.0)
	interact_button.offset_right = -(inset_right + 12.0)
	interact_button.offset_bottom = -(inset_bottom + 20.0)
	interact_button.add_theme_font_size_override("font_size", 11 if narrow else (14 if compact else 17))

	# The archive uses proportional anchors; inset them by the same safe-area margins.
	notebook_panel.anchor_left = inset_left / width + 0.04
	notebook_panel.anchor_top = inset_top / height + 0.04
	notebook_panel.anchor_right = 1.0 - inset_right / width - 0.04
	notebook_panel.anchor_bottom = 1.0 - inset_bottom / height - 0.04

	var dialogue_width := minf(460.0, available_width - 24.0)
	var dialogue_center_offset_x := safe_center.x - width * 0.5
	var dialogue_center_offset_y := safe_center.y - height * 0.5
	dialogue_panel.offset_left = dialogue_center_offset_x - dialogue_width * 0.5
	dialogue_panel.offset_right = dialogue_center_offset_x + dialogue_width * 0.5
	# A short landscape viewport cannot display the full dialogue and stacked
	# choices at once. Keep the modal inside the safe rectangle and let its
	# content scroll instead of allowing the panel to extend off-screen.
	var dialogue_half_height := minf(140.0, maxf(82.0, (available_height - 16.0) * 0.5)) if narrow else (minf(96.0, maxf(82.0, (available_height - 16.0) * 0.5)) if compact else 105.0)
	dialogue_panel.offset_top = dialogue_center_offset_y - dialogue_half_height
	dialogue_panel.offset_bottom = dialogue_center_offset_y + dialogue_half_height
	dialogue_content.add_theme_constant_override("separation", 6 if narrow else 10)
	dialogue_choice_container.vertical = narrow
	dialogue_choice_container.add_theme_constant_override("separation", 6 if narrow else 10)
	dialogue_text_label.custom_minimum_size = Vector2(maxf(200.0, dialogue_width - 40.0), 72.0 if narrow else (84.0 if compact else 92.0))
	dialogue_speaker_label.add_theme_font_size_override("font_size", 15 if compact else 18)
	dialogue_text_label.add_theme_font_size_override("font_size", 14 if compact else 16)
	dialogue_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL if narrow else Control.SIZE_SHRINK_END
	var choice_font_size := 10 if narrow else (11 if compact else 13)
	for choice_button in [dialogue_show_photo_button, dialogue_keep_photo_button, dialogue_archive_button]:
		choice_button.add_theme_font_size_override("font_size", choice_font_size)


func _start_npc_dialogue(npc_id: String) -> void:
	dialogue_npc_id = npc_id
	dialogue_index = 0
	dialogue_lines.clear()
	dialogue_choice_available = false
	dialogue_choice_resolved = false
	dialogue_choice_container.visible = false
	dialogue_show_photo_button.visible = true
	dialogue_keep_photo_button.visible = true
	dialogue_archive_button.visible = false
	dialogue_show_photo_button.text = "MOSTRA LA FOTO"
	dialogue_keep_photo_button.text = "TIENILA PER TE"
	dialogue_button.visible = true
	var already_met := bool(talked_to.get(npc_id, false))
	var dialogue_data: Dictionary = DIALOGUE_CATALOG.get_dialogue(npc_id, already_met, photo_stage, visited)
	dialogue_speaker_label.text = str(dialogue_data.get("speaker", ""))
	for line in dialogue_data.get("lines", []):
		dialogue_lines.append(str(line))
	dialogue_choice_available = bool(dialogue_data.get("choice_available", false))
	if dialogue_lines.is_empty():
		dialogue_lines.append("Non c'è altro da aggiungere, per ora.")
	dialogue_text_label.text = dialogue_lines[0]
	_reset_dialogue_scroll()
	dialogue_button.text = "AVANTI" if dialogue_lines.size() > 1 else "CHIUDI"
	dialogue_panel.visible = true
	player.call("set_input_locked", true)
	_update_nearby()


func _resolve_photographer_choice(show_photo: bool) -> void:
	if not dialogue_panel.visible or not dialogue_choice_available or dialogue_choice_resolved:
		return
	dialogue_choice_resolved = true
	dialogue_choice_container.visible = false
	dialogue_archive_button.visible = false
	dialogue_button.visible = true
	dialogue_button.text = "CHIUDI"
	if show_photo:
		visited["photographer_choice"] = "shown"
		dialogue_text_label.text = "La fotografa osserva la stampa a lungo. «Quella bicicletta aveva un cestino di vimini. Lidia ne aveva uno uguale»."
		_reset_dialogue_scroll()
		var shown_note := "RACCONTATO · LA FOTOGRAFA — Hai mostrato la fotografia; la fotografa ha notato una somiglianza tra il cestino e quello associato a Lidia, senza poter identificare la bicicletta con certezza."
		if not notes.has(shown_note) and not notes.has("Hai mostrato la fotografia alla fotografa. Ha riconosciuto il cestino di vimini della bicicletta di Lidia."):
			notes.append(shown_note)
	else:
		visited["photographer_choice"] = "kept"
		dialogue_text_label.text = "La fotografa annuisce senza insistere. «Va bene. Alcune immagini hanno bisogno di restare con chi le ha trovate»."
		_reset_dialogue_scroll()
		var kept_note := "ANNOTATO · SCELTA — Hai scelto di non mostrare la fotografia alla fotografa. Per ora hai tenuto per te ciò che hai trovato."
		if not notes.has(kept_note) and not notes.has("Hai scelto di non mostrare la fotografia alla fotografa. Per ora hai tenuto per te ciò che hai trovato."):
			notes.append(kept_note)
	_refresh_notebook()
	_save_progress()


func _on_dialogue_choice(option_index: int) -> void:
	if (
		not is_instance_valid(dialogue_panel)
		or not dialogue_panel.visible
		or not dialogue_choice_container.visible
		or dialogue_choice_resolved
		or option_index < 0
		or option_index > 2
		or (option_index == 2 and not dialogue_archive_button.visible)
	):
		return
	if dialogue_npc_id == "archive_ending":
		match option_index:
			0:
				_resolve_archive_choice("shared")
			1:
				_resolve_archive_choice("returned")
			2:
				_resolve_archive_choice("preserved")
	else:
		_resolve_photographer_choice(option_index == 0)


func _can_close_archive() -> bool:
	return (
		photo_stage >= 3
		and bool(visited.get("station_clue", false))
		and bool(visited.get("house_memory", false))
		and int(visited.get("cinema_reel_stage", 0)) >= 2
		and int(visited.get("river_reflection_stage", 0)) >= 2
		and visited.has("photographer_choice")
	)


func _darkroom_action_label() -> String:
	if visited.has("archive_ending_choice"):
		return "RIGUARDA"
	if _can_close_archive():
		return "ARCHIVIA"
	return _photo_action_label()


func _archive_ending_hint() -> String:
	match str(visited.get("archive_ending_choice", "")):
		"shared":
			return "Hai scelto di condividere le immagini, lasciando accanto a ciascuna anche i dubbi e ciò che non si può sapere."
		"returned":
			return "Hai restituito le fotografie a chi potrebbe riconoscersi e custodito senza nomi quelle senza destinatario certo."
		"preserved":
			return "Hai scelto di custodire le immagini senza attribuire loro una storia definitiva."
		_:
			return "Le scatole dell'archivio aspettano una decisione."


func _start_archive_ending() -> void:
	if not _can_close_archive() or visited.has("archive_ending_choice"):
		return
	dialogue_npc_id = "archive_ending"
	dialogue_index = 0
	dialogue_lines = [
		"Le scatole sono aperte. Le immagini non sono più soltanto indizi: sono cose affidate a qualcuno, anche quando il nome manca.",
		"Puoi lasciare che il paese le veda, cercare chi potrebbe riconoscersi, oppure custodire ciò che non sai a chi appartenga.",
		"Non c'è un modo per sviluppare il fotogramma bruciato. C'è soltanto un modo di prenderti cura di ciò che è rimasto."
	]
	dialogue_speaker_label.text = "CIÒ CHE RESTA"
	dialogue_text_label.text = dialogue_lines[0]
	_reset_dialogue_scroll()
	dialogue_choice_available = true
	dialogue_choice_resolved = false
	dialogue_choice_container.visible = false
	dialogue_show_photo_button.visible = true
	dialogue_keep_photo_button.visible = true
	dialogue_archive_button.visible = true
	dialogue_show_photo_button.text = "CONDIVIDI"
	dialogue_keep_photo_button.text = "RESTITUISCI"
	dialogue_archive_button.text = "CUSTODISCI"
	dialogue_button.visible = true
	dialogue_button.text = "AVANTI"
	dialogue_panel.visible = true
	player.call("set_input_locked", true)
	_update_nearby()


func _resolve_archive_choice(choice: String) -> void:
	if (
		not dialogue_panel.visible
		or dialogue_npc_id != "archive_ending"
		or not dialogue_choice_available
		or dialogue_choice_resolved
		or not _can_close_archive()
		or not ["shared", "returned", "preserved"].has(choice)
	):
		return
	dialogue_choice_resolved = true
	dialogue_choice_container.visible = false
	dialogue_show_photo_button.visible = false
	dialogue_keep_photo_button.visible = false
	dialogue_archive_button.visible = false
	dialogue_button.visible = true
	dialogue_button.text = "CHIUDI"
	visited["archive_ending_choice"] = choice
	var epilogue := ""
	var archive_note := ""
	match choice:
		"shared":
			epilogue = "La bacheca del paese accoglie una piccola selezione di immagini autorizzate o non identificative, accompagnate da provenienza e limiti. Alcune persone si fermano a guardare; nessuno può riempire il fotogramma bruciato."
			archive_note = "ANNOTATO · DESTINAZIONE — Hai scelto di condividere una selezione autorizzata o non identificativa, lasciando visibili provenienza e limiti di ogni immagine."
		"returned":
			epilogue = "Prepari buste soltanto per le fotografie con un destinatario sostenuto da elementi attendibili. Le altre restano in custodia, senza un nome scritto per abitudine. Non hai riempito i vuoti con supposizioni."
			archive_note = "ANNOTATO · DESTINAZIONE — Hai preparato la restituzione soltanto per i materiali con un destinatario sostenuto da elementi attendibili; gli altri restano anonimi."
		"preserved":
			epilogue = "Riponi le stampe con cura. Non le hai cancellate: hai lasciato aperta la possibilità che un giorno qualcuno le riconosca, senza obbligarle a diventare una storia sola."
			archive_note = "ANNOTATO · DESTINAZIONE — Hai scelto di custodire le fotografie non reclamate, senza attribuire loro una storia definitiva."
	dialogue_text_label.text = epilogue
	_reset_dialogue_scroll()
	current_hint = _archive_ending_hint()
	if is_instance_valid(darkroom_art):
		darkroom_art.set("archive_choice", choice)
		darkroom_art.queue_redraw()
	if not notes.has(archive_note):
		notes.append(archive_note)
	_refresh_notebook()
	_save_progress()
	_update_nearby()


func _reset_dialogue_scroll() -> void:
	if is_instance_valid(dialogue_scroll):
		dialogue_scroll.scroll_vertical = 0
		dialogue_scroll.scroll_horizontal = 0


func _scroll_dialogue_to_bottom() -> void:
	if is_instance_valid(dialogue_scroll) and dialogue_panel.visible:
		dialogue_scroll.scroll_vertical = int(dialogue_scroll.get_v_scroll_bar().max_value)


func _advance_dialogue() -> void:
	if not dialogue_panel.visible:
		return
	if dialogue_index + 1 < dialogue_lines.size():
		dialogue_index += 1
		dialogue_text_label.text = dialogue_lines[dialogue_index]
		_reset_dialogue_scroll()
		dialogue_button.text = "AVANTI" if dialogue_index + 1 < dialogue_lines.size() else "CHIUDI"
		return
	if dialogue_choice_available and not dialogue_choice_resolved:
		dialogue_choice_container.visible = true
		dialogue_button.visible = false
		call_deferred("_scroll_dialogue_to_bottom")
		return
	dialogue_panel.visible = false
	player.call("set_input_locked", false)
	if dialogue_npc_id != "archive_ending" and not bool(talked_to.get(dialogue_npc_id, false)):
		talked_to[dialogue_npc_id] = true
		var closing_note := "RACCONTATO · " + str(dialogue_speaker_label.text) + " — «" + dialogue_lines[dialogue_lines.size() - 1] + "»"
		if not notes.has(closing_note):
			notes.append(closing_note)
	var delivered_house_testimony := false
	for line in dialogue_lines:
		if line.contains("due panini"):
			delivered_house_testimony = true
			break
	if dialogue_npc_id == "station_clerk" and delivered_house_testimony:
		visited["station_clerk_memory"] = true
	_refresh_notebook()
	_save_progress()
	_update_nearby()


func _panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#202a29", 0.86)
	style.border_color = Color("#d2c2a2", 0.4)
	style.set_border_width_all(1)
	style.set_corner_radius_all(10)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	return style

func _toggle_notebook() -> void:
	if not is_instance_valid(notebook_panel) or not is_instance_valid(player):
		return
	# The archive is a reading surface: it suspends movement and cannot replace
	# an active conversation or release its input lock.
	if is_instance_valid(dialogue_panel) and dialogue_panel.visible:
		return
	notebook_panel.visible = not notebook_panel.visible
	player.call("set_input_locked", notebook_panel.visible)
	_refresh_notebook()
	_update_nearby()


func _refresh_notebook() -> void:
	if not is_instance_valid(notebook_panel):
		return
	notebook_panel.call("refresh", photo_stage, visited, notes)
	notebook_label = notebook_panel.get("notes_label")


func _add_obstacle(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	body.position = rect.position + rect.size * 0.5
	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = rect.size
	shape.shape = rectangle
	body.add_child(shape)
	add_child(body)

func _building_walls(rect: Rect2, door_width := 72.0) -> void:
	var t := 24.0
	_add_obstacle(Rect2(rect.position, Vector2(rect.size.x, t)))
	_add_obstacle(Rect2(rect.position, Vector2(t, rect.size.y)))
	_add_obstacle(Rect2(Vector2(rect.end.x - t, rect.position.y), Vector2(t, rect.size.y)))
	var side := (rect.size.x - door_width) * 0.5
	_add_obstacle(Rect2(Vector2(rect.position.x, rect.end.y - t), Vector2(side, t)))
	_add_obstacle(Rect2(Vector2(rect.position.x + side + door_width, rect.end.y - t), Vector2(side, t)))

func _build_collisions() -> void:
	_add_obstacle(Rect2(-50, -50, WORLD_SIZE.x + 100, 40))
	_add_obstacle(Rect2(-50, WORLD_SIZE.y + 10, WORLD_SIZE.x + 100, 40))
	_add_obstacle(Rect2(-50, 0, 40, WORLD_SIZE.y))
	_add_obstacle(Rect2(WORLD_SIZE.x + 10, 0, 40, WORLD_SIZE.y))
	_building_walls(Rect2(250, 220, 390, 240))
	_building_walls(Rect2(1090, 480, 360, 230))
	_building_walls(Rect2(2350, 220, 360, 220))
	_building_walls(Rect2(480, 1440, 390, 300))
	_building_walls(Rect2(2390, 1300, 410, 280))
	# Furniture and counters inside accessible buildings.
	_add_obstacle(Rect2(310, 270, 120, 54))
	_add_obstacle(Rect2(450, 270, 130, 54))
	_add_obstacle(Rect2(1190, 535, 160, 50))
	_add_obstacle(Rect2(2460, 275, 190, 24))
	_add_obstacle(Rect2(540, 1500, 90, 80))
	_add_obstacle(Rect2(650, 1500, 150, 22))
	for row in range(2):
		for col in range(5):
			# The entrance aisle must remain physically clear between seat rows.
			if col == 2:
				continue
			_add_obstacle(Rect2(2450 + col * 58, 1410 + row * 58, 42, 38))
	# River banks have two deliberate gaps for the stone bridges.
	_add_obstacle(Rect2(1080, 1120, 850, 44))
	_add_obstacle(Rect2(1080, 1940, 850, 44))
	# Left and right banks are split to leave the two stone bridges walkable.
	for y_range in [[1164.0,1320.0],[1382.0,1730.0],[1792.0,1940.0]]:
		_add_obstacle(Rect2(1080, y_range[0], 44, y_range[1] - y_range[0]))
		_add_obstacle(Rect2(1886, y_range[0], 44, y_range[1] - y_range[0]))
	_add_obstacle(Rect2(1124, 1208, 762, 112))
	_add_obstacle(Rect2(1124, 1382, 762, 348))
	_add_obstacle(Rect2(1124, 1792, 762, 104))

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, WORLD_SIZE), Color("#68785e"))
	_draw_grass()
	_draw_square_paving()
	_draw_roads()
	_draw_water()
	_draw_buildings()
	_draw_landmark_markers()

func _draw_grass() -> void:
	for i in range(260):
		var x := fposmod(float(i * 173 + 61), WORLD_SIZE.x)
		var y := fposmod(float(i * 97 + 31), WORLD_SIZE.y)
		draw_circle(Vector2(x, y), 2.0 + float(i % 3), Color("#c1b68c", 0.16))


func _square_paving_points() -> PackedVector2Array:
	return PackedVector2Array([
		Vector2(940, 720),
		Vector2(1730, 720),
		Vector2(1780, 1030),
		Vector2(900, 1030)
	])


func _draw_square_paving() -> void:
	# A compact stone apron gives the bar square a material identity without
	# changing collision, navigation, hotspots or the road network.
	# Hand-illustrated paving texture follows the exact trapezoid used by the
	# collision-free plaza apron. Its SVG is authored at the same 880x310 ratio.
	draw_texture_rect(PLAZA_PAVING_TEXTURE, Rect2(900, 720, 880, 310), false)

	# Worn patches and a pair of discreet drains add scale and lived-in detail.
	for mark in range(18):
		var x := 965.0 + fposmod(float(mark * 137 + 41), 760.0)
		var y := 748.0 + fposmod(float(mark * 83 + 17), 255.0)
		draw_line(Vector2(x, y), Vector2(x + 5.0 + float(mark % 3), y - 1.5), Color("#e0d2b5", 0.22), 1.5)
	for drain_position in [Vector2(1015, 982), Vector2(1680, 980)]:
		draw_rect(Rect2(drain_position, Vector2(28, 12)), Color("#686b60", 0.52))
		for slot in range(4):
			var slot_x: float = drain_position.x + 5.0 + float(slot) * 6.0
			draw_line(Vector2(slot_x, drain_position.y + 2.0), Vector2(slot_x, drain_position.y + 10.0), Color("#d0c5ad", 0.58), 1.0)

	# Fine chips, softened damp edges and fallen leaves give the stone a human scale.
	for chip_index in range(28):
		var chip_x := 952.0 + fposmod(float(chip_index * 113 + 29), 816.0)
		var chip_y := 733.0 + fposmod(float(chip_index * 71 + 43), 286.0)
		var chip_width := 1.5 + float(chip_index % 3)
		draw_line(Vector2(chip_x, chip_y), Vector2(chip_x + chip_width, chip_y + 0.8), Color("#e5d8bd", 0.16), 1.0)
	for damp_patch in [Vector2(1072, 957), Vector2(1602, 1000), Vector2(1438, 756)]:
		draw_arc(damp_patch, 13.0, 0.15, 2.85, 18, Color("#58665f", 0.16), 2.0, true)
		draw_arc(damp_patch + Vector2(2, 1), 8.0, 0.3, 2.65, 14, Color("#d4c6a9", 0.16), 1.0, true)
	for leaf_position in [Vector2(1182, 904), Vector2(1544, 824), Vector2(1002, 862), Vector2(1668, 945)]:
		var leaf := PackedVector2Array([
			leaf_position + Vector2(-4, 0),
			leaf_position + Vector2(0, -2.2),
			leaf_position + Vector2(5, 0),
			leaf_position + Vector2(0, 2.0)
		])
		draw_colored_polygon(leaf, Color("#a27d55", 0.72))
		draw_line(leaf_position + Vector2(-3, 0), leaf_position + Vector2(4, 0), Color("#d0b58a", 0.58), 0.8)

func _draw_roads() -> void:
	var paths := [
		PackedVector2Array([Vector2(0,650),Vector2(500,650),Vector2(920,790),Vector2(1320,790),Vector2(1800,790),Vector2(2200,560),Vector2(3200,560)]),
		PackedVector2Array([Vector2(1320,790),Vector2(1320,1080),Vector2(1000,1080),Vector2(1000,1250),Vector2(1000,1350),Vector2(2000,1350),Vector2(2050,1660),Vector2(2200,1660),Vector2(2595,1660),Vector2(2595,1590)]),
		PackedVector2Array([Vector2(690,790),Vector2(690,1180),Vector2(900,1320),Vector2(900,1800),Vector2(675,1800)]),
		PackedVector2Array([Vector2(2530,480),Vector2(2530,780),Vector2(2200,920),Vector2(1900,1050)])
	]
	for path in paths:
		draw_polyline(path, Color("#8f816d"), 104, true)
		draw_polyline(path, Color("#b4a58c"), 92, true)
		for point in path:
			draw_circle(point, 46, Color("#b4a58c"))

func _draw_water() -> void:
	draw_rect(Rect2(1124,1208,762,688), Color("#496b70"))
	for i in range(15):
		var y := 1230.0 + float(i) * 43.0
		draw_line(Vector2(1150,y),Vector2(1860,y + sin(float(i))*28.0),Color("#b2c2b1",0.24),3.0)
	# Walkable bridge decks cross the water.
	for y in [1320.0,1730.0]:
		draw_rect(Rect2(1040,y,930,62),Color("#8f8573"))
		draw_rect(Rect2(1040,y+8,930,46),Color("#c0b49a"))
		for x in range(1100,1930,90):
			draw_line(Vector2(x,y+10),Vector2(x,y+52),Color("#827966",0.55),2.0)

func _draw_buildings() -> void:
	_building(Rect2(250,220,390,240),Color("#d4c2a3"),Color("#805f50"),"CAMERA OSCURA")
	_building(Rect2(1090,480,360,230),Color("#d7c6a8"),Color("#875e4d"),"BAR")
	_building(Rect2(2350,220,360,220),Color("#b9b6a4"),Color("#657174"),"STAZIONE")
	_building(Rect2(480,1440,390,300),Color("#c7b79b"),Color("#76614f"),"CASA")
	_building(Rect2(2390,1300,410,280),Color("#a99b8c"),Color("#54474a"),"CINEMA")
	_draw_room_details()

func _building(rect: Rect2, wall: Color, roof: Color, sign_text: String) -> void:
	# A consistent small-town facade kit: layered roof, worn plaster, framed windows and doors.
	draw_rect(Rect2(rect.position + Vector2(14, 19), rect.size), Color("#29352d", 0.30))
	draw_rect(rect, wall)
	if sign_text == "BAR":
		# Painted plaster gives the bar a distinct material while preserving all
		# shared facade geometry, openings and collision coordinates.
		draw_texture_rect(BAR_FACADE_TEXTURE, rect, false)
	draw_rect(Rect2(rect.position + Vector2(0, rect.size.y - 20), Vector2(rect.size.x, 20)), Color("#756552", 0.32))
	draw_line(rect.position + Vector2(0, rect.size.y - 20), rect.position + Vector2(rect.size.x, rect.size.y - 20), Color("#e0cba9", 0.38), 2)
	var roof_rect := Rect2(rect.position - Vector2(12, 18), Vector2(rect.size.x + 24, 48))
	draw_rect(roof_rect, roof)
	if sign_text == "BAR":
		# Terracotta tiles add a second authored material while keeping the shared roof silhouette.
		draw_texture_rect(BAR_ROOF_TEXTURE, roof_rect, false)
	draw_rect(Rect2(roof_rect.position + Vector2(0, 37), Vector2(roof_rect.size.x, 7)), Color("#463d37", 0.35))
	for tile_x in range(8, int(roof_rect.size.x - 8), 28):
		draw_line(
			roof_rect.position + Vector2(tile_x, 5),
			roof_rect.position + Vector2(tile_x + 12, 34),
			Color("#e1c4a0", 0.20),
			1.2
		)
	draw_line(rect.position + Vector2(22, 52), rect.position + Vector2(rect.size.x - 22, 52), Color("#e8d7b8", 0.65), 4)

	var sign_width := minf(160.0, rect.size.x - 44.0)
	var sign_rect := Rect2(rect.position + Vector2(18, 8), Vector2(sign_width, 31))
	draw_rect(sign_rect, Color("#57483b"))
	draw_rect(sign_rect.grow(-3), Color("#8a6c50"))
	draw_line(sign_rect.position + Vector2(5, 25), sign_rect.position + Vector2(sign_rect.size.x - 5, 25), Color("#d4bd98", 0.45), 1)
	if ThemeDB.fallback_font:
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(25, 30), sign_text, HORIZONTAL_ALIGNMENT_LEFT, sign_width - 12, 13, Color("#f0e4cf"))

	for x in range(0, int(rect.size.x - 70), 100):
		var window_rect := _building_window_rect(rect, float(x))
		var window_position := window_rect.position
		draw_rect(window_rect.grow(5), Color("#695847"))
		draw_rect(window_rect, Color("#3d514d"))
		draw_rect(window_rect.grow(-4), Color("#9eae9e", 0.82))
		draw_rect(Rect2(window_position + Vector2(5, 5), Vector2(16, 49)), Color("#d5d0b6", 0.24))
		if sign_text == "BAR":
			# Soft reflections and aged green glass remain below the wooden muntins.
			draw_texture_rect(BAR_WINDOW_TEXTURE, window_rect, false)
		draw_line(window_position + Vector2(24, 2), window_position + Vector2(24, 60), Color("#5d665c", 0.86), 2)
		draw_line(window_position + Vector2(2, 31), window_position + Vector2(46, 31), Color("#5d665c", 0.86), 2)
		draw_rect(Rect2(window_position + Vector2(-7, 5), Vector2(5, 52)), Color("#86664e"))
		draw_rect(Rect2(window_position + Vector2(50, 5), Vector2(5, 52)), Color("#86664e"))
		draw_rect(Rect2(window_position + Vector2(-7, 61), Vector2(62, 5)), Color("#b49a76"))
		draw_line(window_position + Vector2(0, 65), window_position + Vector2(48, 65), Color("#e2c9a4", 0.6), 1)

	var door_rect := _building_door_rect(rect)
	var door_position := door_rect.position
	var lintel_rect := _building_door_lintel_rect(rect)
	if sign_text == "BAR":
		draw_texture_rect(BAR_LINTEL_TEXTURE, lintel_rect, false)
	else:
		draw_rect(lintel_rect, Color("#9a8871"))
	draw_rect(door_rect.grow(5), Color("#514236"))
	draw_rect(door_rect, Color("#66503e"))
	if sign_text == "BAR":
		# Keep the timber grain inside the existing door opening and preserve its frame.
		draw_texture_rect(BAR_DOOR_TEXTURE, door_rect, false)
	draw_rect(Rect2(door_position + Vector2(6, 8), Vector2(42, 68)), Color("#82684d", 0.20 if sign_text == "BAR" else 1.0))
	draw_rect(Rect2(door_position + Vector2(11, 13), Vector2(32, 25)), Color("#53635e", 0.85))
	draw_rect(Rect2(door_position + Vector2(11, 44), Vector2(32, 27)), Color("#5d493a", 0.20 if sign_text == "BAR" else 1.0))
	draw_circle(door_position + Vector2(43, 45), 2.4, Color("#d8bd8c"))
	var threshold_rect := _building_door_threshold_rect(rect)
	draw_rect(threshold_rect, Color("#9a8871"))
	if sign_text == "BAR":
		# The entrance sill uses a shallow stone slab, aligned to the existing step.
		draw_texture_rect(BAR_THRESHOLD_TEXTURE, threshold_rect, false)
	draw_line(threshold_rect.position, threshold_rect.position + Vector2(threshold_rect.size.x, 0), Color("#d5c4a5", 0.65), 1)


func _building_window_rect(building_rect: Rect2, horizontal_offset: float) -> Rect2:
	return Rect2(
		building_rect.position + Vector2(34.0 + horizontal_offset, 88.0),
		Vector2(48.0, 62.0)
	)


func _building_door_rect(building_rect: Rect2) -> Rect2:
	return Rect2(
		building_rect.position + Vector2(building_rect.size.x * 0.5 - 27, building_rect.size.y - 82),
		Vector2(54, 82)
	)

func _building_door_lintel_rect(building_rect: Rect2) -> Rect2:
	var door_rect := _building_door_rect(building_rect)
	return Rect2(door_rect.position + Vector2(-8, -10), Vector2(70, 10))

func _building_door_threshold_rect(building_rect: Rect2) -> Rect2:
	var door_rect := _building_door_rect(building_rect)
	return Rect2(door_rect.position + Vector2(-8, 82), Vector2(70, 7))

func _draw_room_details() -> void:
	# Interiors are drawn inside the same continuous world, behind the roofless cutaway walls.

	draw_rect(Rect2(1170,510,200,170),Color("#b39d7c"))
	draw_rect(Rect2(1190,535,160,50),Color("#594a3d"))
	draw_rect(Rect2(2428,250,250,155),Color("#858b82"))
	draw_rect(Rect2(2450,270,205,18),Color("#c6c1ae"))
	draw_rect(Rect2(510,1470,330,246),Color("#988a74"))
	draw_rect(Rect2(540,1500,90,80),Color("#6b5948"))
	draw_rect(Rect2(650,1500,150,22),Color("#6b5948"))
	# A small envelope rests beside the old cabinet.
	draw_rect(Rect2(650,1594,50,36),Color("#5d4d3e"))
	draw_rect(Rect2(655,1599,40,25),Color("#d4c6a5"))
	draw_line(Vector2(655,1599),Vector2(675,1612),Color("#8c7960"),1.5)
	draw_line(Vector2(695,1599),Vector2(675,1612),Color("#8c7960"),1.5)
	draw_rect(Rect2(2430,1330,330,220),Color("#5e5352"))
	# The darkroom interior is rendered by DarkroomInteriorArt.
	for row in range(2):
		for col in range(5):
			# Keep a clear central aisle aligned with the cinema entrance.
			if col == 2:
				continue
			draw_rect(Rect2(2450+col*58,1410+row*58,42,38),Color("#865d58"))
	# Old projection desk and a pale, unused beam aimed at the screen.
	draw_rect(Rect2(2580, 1398, 82, 48), Color("#413d39"))
	draw_rect(Rect2(2587, 1405, 68, 34), Color("#6f746c"))
	draw_circle(Vector2(2620, 1422), 10, Color("#292f2c"))
	draw_circle(Vector2(2620, 1422), 5, Color("#c6b99b", 0.75))
	draw_colored_polygon(PackedVector2Array([Vector2(2630, 1413), Vector2(2740, 1360), Vector2(2740, 1480), Vector2(2630, 1431)]), Color("#e0d4b8", 0.055))

func _draw_landmark_markers() -> void:
	for item in HOTSPOTS:
		var p: Vector2 = item["position"]
		draw_circle(p,36,Color("#d8c29a",0.13))
		draw_arc(p,38,0,TAU,32,Color("#e4d4b5",0.52),2.0)

func _is_near_room_exit() -> bool:
	if current_room.is_empty() or not ROOM_ENTRIES.has(current_room) or not is_instance_valid(player):
		return false
	var room_entry: Dictionary = ROOM_ENTRIES[current_room]
	var inside_position: Vector2 = room_entry["inside"]
	# The 72-unit doorway minus the player capsule radius (11) leaves 25 units of safe center clearance.
	return absf(player.position.x - inside_position.x) <= 24.0 and player.position.y >= inside_position.y + 58.0


func _process(delta: float) -> void:
	autosave_elapsed += delta
	if autosave_elapsed >= 5.0:
		autosave_elapsed = fposmod(autosave_elapsed, 5.0)
		_save_progress()
	# Proximity labels do not need render-frequency polling; interaction callbacks stay immediate.
	hud_update_elapsed += delta
	if hud_update_elapsed >= HUD_UPDATE_INTERVAL:
		hud_update_elapsed = fposmod(hud_update_elapsed, HUD_UPDATE_INTERVAL)
		_update_nearby()
		_update_soundscape()

func _npc_belongs_to_current_space(npc: Node2D) -> bool:
	if not is_instance_valid(npc):
		return false
	match str(npc.get("character_id")):
		"barista":
			return current_room == "square"
		"station_clerk":
			return current_room == "station"
		"photographer":
			return current_room.is_empty()
		_:
			return false


func _update_nearby() -> void:
	if not is_instance_valid(player):
		return
	if (
		(is_instance_valid(notebook_panel) and notebook_panel.visible)
		or (is_instance_valid(dialogue_panel) and dialogue_panel.visible)
	):
		# Reading and dialogue are modal: hide world navigation and interaction
		# controls so they cannot compete with the active panel or accept stray taps.
		hud_hint_panel.visible = false
		if is_instance_valid(hud_joystick):
			hud_joystick.call("cancel_input")
		hud_joystick.visible = false
		interact_button.visible = false
		return
	hud_hint_panel.visible = hud_hint_available_for_viewport
	hud_joystick.visible = true
	interact_button.visible = true
	var nearest_npc: Node2D
	var npc_distance := INF
	for npc in npcs:
		if not _npc_belongs_to_current_space(npc):
			continue
		var distance: float = player.global_position.distance_to(npc.global_position)
		if distance < npc_distance:
			npc_distance = distance
			nearest_npc = npc
	var nearest: Dictionary = {}
	var nearest_distance := INF
	for item in HOTSPOTS:
		var distance: float = player.global_position.distance_to(item["position"])
		if distance < nearest_distance:
			nearest_distance = distance
			nearest = item
	var in_range := not nearest.is_empty() and nearest_distance <= float(nearest["radius"])
	if current_room != "":
		if is_instance_valid(nearest_npc) and npc_distance <= 78.0:
			location_label.text = "LA LUCE LATENTE  •  " + str(nearest_npc.get("character_name")).to_upper()
			interact_button.disabled = false
			interact_button.text = "PARLA"
			hint_label.text = current_hint
			return
		location_label.text = "LA LUCE LATENTE  •  " + str(ROOM_ENTRIES[current_room]["name"]).to_upper()
		var at_darkroom_table := current_room == "darkroom" and player.global_position.distance_to(Vector2(445, 335)) <= 92.0
		var at_station_board := current_room == "station" and player.global_position.distance_to(Vector2(2530, 330)) <= 85.0
		var at_house_envelope := current_room == "house" and player.global_position.distance_to(Vector2(675, 1615)) <= 85.0
		var at_cinema_projector := current_room == "cinema" and player.global_position.distance_to(Vector2(2620, 1450)) <= 90.0
		if at_darkroom_table:
			interact_button.disabled = false
			interact_button.text = _darkroom_action_label()
		elif at_station_board:
			interact_button.disabled = false
			interact_button.text = "CONTROLLA"
		elif at_house_envelope:
			interact_button.disabled = false
			interact_button.text = "ESAMINA"
		elif at_cinema_projector:
			interact_button.disabled = false
			interact_button.text = _cinema_action_label()
		elif _is_near_room_exit():
			interact_button.disabled = false
			interact_button.text = "ESCI"
		else:
			interact_button.disabled = true
			interact_button.text = "OSSERVA"
	elif is_instance_valid(nearest_npc) and npc_distance <= 78.0:
		location_label.text = "LA LUCE LATENTE  •  " + str(nearest_npc.get("character_name")).to_upper()
		interact_button.disabled = false
		interact_button.text = "PARLA"
	elif in_range:
		location_label.text = "LA LUCE LATENTE  •  " + str(nearest["name"]).to_upper()
		interact_button.disabled = false
		if str(nearest["id"]) == "river":
			interact_button.text = _river_action_label()
		else:
			interact_button.text = "ENTRA" if ROOM_ENTRIES.has(str(nearest["id"])) else "OSSERVA"
	else:
		location_label.text = "LA LUCE LATENTE  •  IL PAESE"
		interact_button.disabled = true
		interact_button.text = "OSSERVA"
	hint_label.text = current_hint
	if current_room == "" and in_range and str(nearest.get("id", "")) == "river" and not (is_instance_valid(nearest_npc) and npc_distance <= 78.0):
		hint_label.text = _river_action_hint()

func _cinema_action_label() -> String:
	match int(visited.get("cinema_reel_stage", 0)):
		0:
			return "ALLINEA"
		1:
			return "PROIETTA"
		_:
			return "RIGUARDA"


func _advance_cinema_reel() -> void:
	var stage := int(visited.get("cinema_reel_stage", 0))
	if stage == 0:
		visited["cinema_reel_stage"] = 1
		current_hint = "Allinei i segni sui tre fotogrammi. La giunta scompare: la pellicola può scorrere senza saltare."
	elif stage == 1:
		visited["cinema_reel_stage"] = 2
		current_hint = "Sul telo appare una banchina vuota. Una persona lascia un pacco sotto la panchina e si allontana fuori campo. Non si vede chi lo raccolga."
		var cinema_note := "OSSERVATO · CINEMA — La bobina mostra una persona che lascia un pacco sotto la panchina della stazione. Il fotogramma successivo è bruciato; non si vede chi torni a prenderlo."
		if not notes.has(cinema_note):
			notes.append(cinema_note)
	else:
		current_hint = "La bobina si ferma sul fotogramma bruciato. La proiezione non mostra chi abbia raccolto il pacco."
	var projection_screen := get_node_or_null("CinemaProjectionScreenArt")
	if projection_screen != null:
		projection_screen.call("set_reel_stage", int(visited.get("cinema_reel_stage", 0)))
	_refresh_notebook()
	_save_progress()
	_update_nearby()


func _river_action_hint() -> String:
	if int(visited.get("cinema_reel_stage", 0)) < 2:
		return "Una lastra fotografica è incastrata tra le pietre. I suoi segni non hanno ancora un riferimento."
	match int(visited.get("river_reflection_stage", 0)):
		0:
			return "Le tacche sulla lastra ricordano i segni della bobina. Puoi provare ad allinearle."
		1:
			return "La lastra è stata ripulita. Ora puoi confrontarla con il riflesso dell'acqua."
		_:
			return "Il riflesso conserva due ombre, ma non i volti né la direzione del cammino."


func _river_action_label() -> String:
	if int(visited.get("cinema_reel_stage", 0)) < 2:
		return "OSSERVA"
	match int(visited.get("river_reflection_stage", 0)):
		0:
			return "ALLINEA"
		1:
			return "CONFRONTA"
		_:
			return "RIGUARDA"


func _advance_river_reflection() -> void:
	var stage := int(visited.get("river_reflection_stage", 0))
	if stage == 0:
		visited["river_reflection_stage"] = 1
		current_hint = "Tra le pietre del ponte trovi una lastra fotografica. Due tacche sul vetro sembrano combaciare con i segni della bobina del cinema."
	elif stage == 1:
		visited["river_reflection_stage"] = 2
		current_hint = "Allinei la lastra al riflesso dell'acqua. Appaiono due ombre sul ponte, una vicina all'altra. La corrente le spezza prima che si possano distinguere i volti o la direzione."
		var river_note := "OSSERVATO · LUNGOFIUME — Una lastra allineata al riflesso mostra due ombre sul ponte; i volti e la direzione del cammino non sono leggibili."
		if not notes.has(river_note):
			notes.append(river_note)
	else:
		current_hint = "Nel riflesso restano due ombre, ma l'acqua continua a muoversi. La lastra non può dire se siano le stesse persone della bobina."
	var plate_art := get_node_or_null("RiverPlateArt")
	if is_instance_valid(plate_art):
		plate_art.set("plate_stage", int(visited.get("river_reflection_stage", 0)))
		plate_art.queue_redraw()
	_refresh_notebook()
	_save_progress()
	_update_nearby()


func _photo_action_label() -> String:
	match photo_stage:
		0:
			return "PREPARA"
		1:
			return "SVILUPPA"
		2:
			return "FISSA"
		_:
			return "RIGUARDA"


func _advance_photo_process() -> void:
	match photo_stage:
		0:
			photo_stage = 1
			current_hint = "Sotto la luce rossa prepari la carta. Il negativo è già nell'ingranditore: ora lascia che l'immagine emerga nel rivelatore."
		1:
			photo_stage = 2
			current_hint = "Le forme affiorano lentamente: una pensilina, una bicicletta e una figura tagliata dal bordo. Non è ancora un'immagine stabile."
		2:
			photo_stage = 3
			current_hint = "Hai fissato la fotografia. Sul retro, a matita: «La corriera delle 18:10 non è mai partita». La nota è stata aggiunta al taccuino."
			var clue := "OSSERVATO · CAMERA OSCURA — La stampa mostra una pensilina, una bicicletta e una figura tagliata dal bordo. Sul retro è scritto: «La corriera delle 18:10 non è mai partita»."
			if not notes.has(clue):
				notes.append(clue)
			_refresh_notebook()
		_:
			current_hint = "La fotografia mostra una pensilina quasi vuota. Il bordo dell'immagine esclude qualcuno, ma non dice chi."
	if is_instance_valid(darkroom_art):
		darkroom_art.set("photo_stage", photo_stage)
		darkroom_art.queue_redraw()
	_save_progress()
	queue_redraw()
	_update_nearby()


func _interact() -> void:
	if is_instance_valid(notebook_panel) and notebook_panel.visible:
		return
	if is_instance_valid(dialogue_panel) and dialogue_panel.visible:
		_advance_dialogue()
		return
	if current_room != "":
		var room_npc: Node2D
		var room_npc_distance := INF
		for npc in npcs:
			if not _npc_belongs_to_current_space(npc):
				continue
			var candidate_distance: float = player.global_position.distance_to(npc.global_position)
			if candidate_distance < room_npc_distance:
				room_npc_distance = candidate_distance
				room_npc = npc
		if is_instance_valid(room_npc) and room_npc_distance <= 78.0:
			var room_npc_id := str(room_npc.get("character_id"))
			_start_npc_dialogue(room_npc_id)
			current_hint = "Stai parlando con " + str(room_npc.get("character_name")) + "."
			return
		if current_room == "darkroom" and player.global_position.distance_to(Vector2(445, 335)) <= 92.0:
			if visited.has("archive_ending_choice"):
				current_hint = _archive_ending_hint()
				_update_nearby()
			elif _can_close_archive():
				_start_archive_ending()
			else:
				_advance_photo_process()
			return
		if current_room == "station" and player.global_position.distance_to(Vector2(2530, 330)) <= 85.0:
			if photo_stage >= 3:
				var station_note := "OSSERVATO · STAZIONE — Il tabellone riporta la corsa delle 18:10; sul margine compare la scritta incisa «non è partita»."
				if not visited.has("station_clue"):
					visited["station_clue"] = true
					notes.append(station_note)
					var timetable_art := get_node_or_null("StationTimetableArt")
					if timetable_art != null:
						timetable_art.call("set_clue_found", true)
					current_hint = "La corsa delle 18:10 risulta ancora in servizio, ma qualcuno ha inciso il contrario sul tabellone. La discrepanza è stata annotata."
				else:
					current_hint = "La scritta incisa accanto alla corsa delle 18:10 contraddice gli orari ufficiali."
					if str(visited.get("photographer_choice", "")) == "shown":
						current_hint += " La fotografa ha riconosciuto il cestino di vimini della bicicletta di Lidia."
					elif str(visited.get("photographer_choice", "")) == "kept":
						current_hint += " Hai scelto di tenere per te il dettaglio della fotografia."
			else:
				current_hint = "Il tabellone è fermo da anni. Una riga delle corse serali è stata grattata via, ma non riesci ancora a leggerla."
			_refresh_notebook()
			_save_progress()
			_update_nearby()
			return
		if current_room == "cinema" and player.global_position.distance_to(Vector2(2620, 1450)) <= 90.0:
			_advance_cinema_reel()
			return
		if current_room == "house" and player.global_position.distance_to(Vector2(675, 1615)) <= 85.0:
			if visited.has("station_clue"):
				if not visited.has("house_memory"):
					visited["house_memory"] = true
					notes.append("OSSERVATO · CASA — Nella busta c'è una ricevuta per riparare una bicicletta, datata il giorno della corsa delle 18:10. Sul retro: «Lidia, ti aspetto alla pensilina»." )
					var receipt_art := get_node_or_null("HouseReceiptArt")
					if receipt_art != null:
						receipt_art.call("set_memory_revealed", true)
					current_hint = "La ricevuta collega la bicicletta alla corsa delle 18:10. Sul retro qualcuno ha lasciato un messaggio per Lidia."
				else:
					current_hint = "La busta contiene la ricevuta della bicicletta e il messaggio per Lidia."
			else:
				current_hint = "La busta è chiusa da una macchia d'umidità. Il foglio all'interno è troppo fragile per essere aperto adesso."
			_refresh_notebook()
			_save_progress()
			_update_nearby()
			return
		if not _is_near_room_exit():
			current_hint = "La porta è in fondo alla stanza. Puoi uscire solo raggiungendo il passaggio."
			_update_nearby()
			return
		var room: Dictionary = ROOM_ENTRIES[current_room]
		player.position = room["outside"] + Vector2(0, 48)
		current_room = ""
		current_hint = "Sei tornato all'aperto. Puoi continuare a esplorare il paese."
		_save_progress()
		_update_nearby()
		return
	var nearest_npc: Node2D
	var npc_distance := INF
	for npc in npcs:
		if not _npc_belongs_to_current_space(npc):
			continue
		var distance: float = player.global_position.distance_to(npc.global_position)
		if distance < npc_distance:
			npc_distance = distance
			nearest_npc = npc
	if is_instance_valid(nearest_npc) and npc_distance <= 78.0:
		var npc_id: String = str(nearest_npc.get("character_id"))
		_start_npc_dialogue(npc_id)
		current_hint = "Stai parlando con " + str(nearest_npc.get("character_name")) + "."
		return
	var nearest: Dictionary = {}
	var nearest_distance := INF
	for item in HOTSPOTS:
		var distance: float = player.global_position.distance_to(item["position"])
		if distance < nearest_distance:
			nearest_distance = distance
			nearest = item
	if nearest.is_empty() or nearest_distance > float(nearest["radius"]):
		return
	var place_id: String = nearest["id"]
	if place_id == "river":
		visited["river"] = true
		if int(visited.get("cinema_reel_stage", 0)) >= 2:
			_advance_river_reflection()
		else:
			current_hint = "Il fiume porta via foglie e piccoli oggetti. Sotto il ponte c'è una lastra, ma i suoi segni non hanno ancora un riferimento."
			_save_progress()
			_update_nearby()
		return
	visited[place_id] = true
	if ROOM_ENTRIES.has(place_id):
		current_room = place_id
		player.position = ROOM_ENTRIES[place_id]["inside"]
		current_hint = "Sei entrato: " + str(ROOM_ENTRIES[place_id]["name"]) + ". Esplora la stanza e premi E o usa il pulsante ESCI per uscire."
	else:
		current_hint = str(nearest["hint"])
	_save_progress()
	_update_nearby()

func _save_progress() -> void:
	if progress_save_blocked:
		return
	if is_instance_valid(player):
		visited["player_position"] = player.position
	var config := ConfigFile.new()
	config.set_value("world", "schema_version", SAVE_SCHEMA_VERSION)
	config.set_value("world", "visited", visited)
	config.set_value("world", "current_room", current_room)
	config.set_value("world", "talked_to", talked_to)
	config.set_value("world", "notes", notes)
	config.set_value("world", "photo_stage", photo_stage)
	var save_error := config.save(SAVE_TEMP_PATH)
	if save_error != OK:
		push_warning("Impossibile preparare il salvataggio: %s." % error_string(save_error))
		return
	var main_path := ProjectSettings.globalize_path(SAVE_PATH)
	var temp_path := ProjectSettings.globalize_path(SAVE_TEMP_PATH)
	var backup_path := ProjectSettings.globalize_path(SAVE_BACKUP_PATH)
	if FileAccess.file_exists(SAVE_BACKUP_PATH) and not progress_recovered_from_backup:
		var remove_error := DirAccess.remove_absolute(backup_path)
		if remove_error != OK:
			DirAccess.remove_absolute(temp_path)
			push_warning("Impossibile sostituire la copia di sicurezza: %s." % error_string(remove_error))
			return
	if FileAccess.file_exists(SAVE_PATH):
		if progress_recovered_from_backup:
			var remove_corrupt_error := DirAccess.remove_absolute(main_path)
			if remove_corrupt_error != OK:
				DirAccess.remove_absolute(temp_path)
				push_warning("Impossibile sostituire il file corrotto: %s." % error_string(remove_corrupt_error))
				return
		else:
			var backup_error := DirAccess.rename_absolute(main_path, backup_path)
			if backup_error != OK:
				DirAccess.remove_absolute(temp_path)
				push_warning("Impossibile creare la copia di sicurezza: %s." % error_string(backup_error))
				return
	var replace_error := DirAccess.rename_absolute(temp_path, main_path)
	if replace_error != OK:
		if not progress_recovered_from_backup and FileAccess.file_exists(SAVE_BACKUP_PATH):
			DirAccess.rename_absolute(backup_path, main_path)
		DirAccess.remove_absolute(temp_path)
		push_warning("Impossibile completare il salvataggio: %s." % error_string(replace_error))
	else:
		progress_recovered_from_backup = false


func _load_progress() -> void:
	var config := ConfigFile.new()
	var load_error := config.load(SAVE_PATH)
	if load_error != OK:
		if FileAccess.file_exists(SAVE_PATH):
			var backup_config := ConfigFile.new()
			if backup_config.load(SAVE_BACKUP_PATH) == OK:
				config = backup_config
				progress_recovered_from_backup = true
				push_warning("Salvataggio principale illeggibile: recuperata la copia di sicurezza.")
			else:
				progress_save_blocked = true
				push_warning("Salvataggio illeggibile e backup assente/non valido: scritture bloccate per preservare i dati.")
				return
		elif FileAccess.file_exists(SAVE_BACKUP_PATH):
			if config.load(SAVE_BACKUP_PATH) != OK:
				progress_save_blocked = true
				push_warning("Copia di sicurezza illeggibile: scritture bloccate per preservare i dati.")
				return
			progress_recovered_from_backup = true
		else:
			return
	var saved_schema = config.get_value("world", "schema_version", 0)
	if not saved_schema is int or saved_schema < 0 or saved_schema > SAVE_SCHEMA_VERSION:
		progress_save_blocked = true
		push_warning("Versione del salvataggio non supportata (%s): file preservato." % str(saved_schema))
		return
	var saved_visited = config.get_value("world", "visited", {})
	if saved_visited is Dictionary:
		visited = saved_visited.duplicate(true)
		for stage_key in ["cinema_reel_stage", "river_reflection_stage"]:
			if visited.has(stage_key):
				var stage_value = visited[stage_key]
				if not stage_value is int or stage_value < 0 or stage_value > 2:
					visited.erase(stage_key)
		for choice_key in ["photographer_choice", "archive_ending_choice"]:
			if visited.has(choice_key):
				var allowed_choices := ["shown", "kept"] if choice_key == "photographer_choice" else ["shared", "returned", "preserved"]
				if not str(visited[choice_key]) in allowed_choices:
					visited.erase(choice_key)
		for flag_key in ["river", "station_clue", "house_memory", "station_clerk_memory"]:
			if visited.has(flag_key) and not visited[flag_key] is bool:
				visited.erase(flag_key)
		var saved_position = visited.get("player_position", Vector2(445, 530))
		if saved_position is Vector2 and is_finite(saved_position.x) and is_finite(saved_position.y):
			visited["player_position"] = Vector2(clampf(saved_position.x, 24.0, WORLD_SIZE.x - 24.0), clampf(saved_position.y, 24.0, WORLD_SIZE.y - 24.0))
		else:
			visited.erase("player_position")
	else:
		visited = {}
	var saved_room = config.get_value("world", "current_room", "")
	current_room = saved_room if saved_room is String else ""
	if not ROOM_ENTRIES.has(current_room):
		current_room = ""
		var restored_position = visited.get("player_position", Vector2(445, 530))
		if restored_position is Vector2:
			for room_id in ROOM_INTERIOR_BOUNDS:
				var stale_room_bounds: Rect2 = ROOM_INTERIOR_BOUNDS[room_id]
				if stale_room_bounds.has_point(restored_position):
					visited["player_position"] = Vector2(445, 530)
					break
	if not current_room.is_empty():
		var room_bounds: Rect2 = ROOM_INTERIOR_BOUNDS[current_room]
		var room_default: Vector2 = ROOM_ENTRIES[current_room]["inside"]
		if not visited.has("player_position"):
			visited["player_position"] = room_default
		else:
			var room_position = visited["player_position"]
			if not room_position is Vector2 or not room_bounds.has_point(room_position):
				visited["player_position"] = room_default
	var saved_talked = config.get_value("world", "talked_to", {})
	talked_to = {}
	if saved_talked is Dictionary:
		for character_id in ["barista", "photographer", "station_clerk"]:
			var has_talked = saved_talked.get(character_id, false)
			if has_talked is bool and has_talked:
				talked_to[character_id] = true
	var saved_notes = config.get_value("world", "notes", [])
	notes.clear()
	if saved_notes is Array:
		for note in saved_notes:
			if notes.size() >= 100:
				break
			if not note is String:
				continue
			var note_text: String = note.strip_edges()
			if not note_text.is_empty():
				notes.append(note_text.left(2000))
	var saved_photo_stage = config.get_value("world", "photo_stage", 0)
	photo_stage = int(saved_photo_stage) if saved_photo_stage is int and saved_photo_stage >= 0 and saved_photo_stage <= 3 else 0
