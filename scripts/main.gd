extends Control

const BACKGROUND := Color("#171a1b")
const PAPER := Color("#e6dfcf")
const MUTED := Color("#aaa394")
const ACCENT := Color("#b68b63")

var panel: VBoxContainer
var status_label: Label
var development_stage := 0


func _ready() -> void:
	_show_title()


func _clear_screen() -> void:
	for child in get_children():
		child.queue_free()


func _build_base() -> void:
	var background := ColorRect.new()
	background.color = BACKGROUND
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	panel = VBoxContainer.new()
	panel.custom_minimum_size = Vector2(560, 0)
	panel.add_theme_constant_override("separation", 18)
	center.add_child(panel)


func _add_label(copy: String, font_size: int, color: Color = PAPER) -> Label:
	var label := Label.new()
	label.text = copy
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	panel.add_child(label)
	return label


func _add_button(copy: String, action: Callable) -> void:
	var button := Button.new()
	button.text = copy
	button.custom_minimum_size = Vector2(0, 58)
	button.add_theme_font_size_override("font_size", 19)
	button.pressed.connect(action)
	panel.add_child(button)


func _show_title() -> void:
	_clear_screen()
	_build_base()
	_add_label("LA LUCE LATENTE", 42, ACCENT)
	_add_label(
		"Una fotografia può conservare un istante.\nNon può spiegare tutto ciò che è accaduto.",
		20
	)
	_add_button("ENTRA NELLA CAMERA OSCURA", _start_darkroom)
	_add_label(
		"Prototipo iniziale • Una storia di immagini, memoria e trasformazioni",
		14,
		MUTED
	)


func _start_darkroom() -> void:
	development_stage = 0
	_show_darkroom()


func _show_darkroom() -> void:
	_clear_screen()
	_build_base()
	_add_label("LA CAMERA OSCURA", 32, ACCENT)
	_add_label("Negativo 01 — La stanza vuota", 22)
	status_label = _add_label(
		"Il foglio è immerso nella vaschetta. L'immagine non è ancora comparsa.",
		18
	)
	_add_button("Aumenta l'esposizione", _expose)
	_add_button("Avvia lo sviluppo", _develop)
	_add_button("Fissa l'immagine", _fix_image)
	_add_button("Torna al titolo", _show_title)


func _expose() -> void:
	if development_stage >= 1:
		status_label.text = "L'esposizione è già sufficiente. Procedi con lo sviluppo."
		return

	development_stage = 1
	status_label.text = "La luce rivela i contorni. Una finestra compare sul margine del negativo."


func _develop() -> void:
	if development_stage < 1:
		status_label.text = "Prima occorre esporre il foglio alla luce."
		return

	if development_stage >= 2:
		status_label.text = "L'immagine è già emersa. Puoi fissarla."
		return

	development_stage = 2
	status_label.text = "Nello sviluppo emergono una sedia, una tazza e una seconda ombra appena accennata."


func _fix_image() -> void:
	if development_stage < 2:
		status_label.text = "L'immagine non è ancora sviluppata."
		return

	development_stage = 3
	status_label.text = "L'immagine si stabilizza. Sul retro, una grafia annota: «Non era solo». Hai completato il primo esperimento."
