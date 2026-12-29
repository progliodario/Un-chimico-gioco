extends Control

signal direction_changed(value: Vector2)
var active_touch := -1
var mouse_active := false
var direction := Vector2.ZERO
var knob_position := Vector2.ZERO

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and active_touch == -1 and not mouse_active:
			active_touch = event.index
			_update_direction(event.position)
		elif not event.pressed and event.index == active_touch:
			active_touch = -1
			_set_direction(Vector2.ZERO)
	elif event is InputEventScreenDrag and event.index == active_touch:
		_update_direction(event.position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and active_touch == -1 and not mouse_active:
			mouse_active = true
			_update_direction(event.position)
		elif not event.pressed and mouse_active:
			mouse_active = false
			_set_direction(Vector2.ZERO)
	elif event is InputEventMouseMotion and mouse_active and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		_update_direction(event.position)

func _update_direction(position: Vector2) -> void:
	var center := size * 0.5
	var offset := position - center
	var max_radius := minf(size.x, size.y) * 0.34
	if max_radius <= 0.0:
		_set_direction(Vector2.ZERO)
		return
	knob_position = offset.limit_length(max_radius)
	_set_direction(knob_position / max_radius)
	queue_redraw()

func _set_direction(value: Vector2) -> void:
	direction = value.limit_length(1.0)
	direction_changed.emit(direction)
	if direction == Vector2.ZERO:
		knob_position = Vector2.ZERO
	queue_redraw()

func _draw() -> void:
	var center := size * 0.5
	var radius := minf(size.x, size.y) * 0.43
	draw_circle(center, radius, Color("#1b2526", 0.58))
	draw_arc(center, radius, 0, TAU, 48, Color("#c7b89c", 0.55), 2.0)
	draw_circle(center + knob_position, radius * 0.43, Color("#d6c6a5", 0.68))
	draw_arc(center + knob_position, radius * 0.43, 0, TAU, 32, Color("#f0e5d1", 0.75), 2.0)


func cancel_input() -> void:
	# A modal panel can hide this Control while a finger or mouse button is
	# still held. Release ownership explicitly so the next interaction can
	# acquire a fresh pointer even if the old release is never delivered.
	if active_touch == -1 and not mouse_active and direction == Vector2.ZERO and knob_position == Vector2.ZERO:
		return
	active_touch = -1
	mouse_active = false
	_set_direction(Vector2.ZERO)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_WINDOW_FOCUS_OUT or what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		cancel_input()
