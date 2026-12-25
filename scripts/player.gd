extends CharacterBody2D

const WALK_SPEED := 220.0
const BODY_COLOR := Color("#405b57")
const COAT_LIGHT := Color("#71877a")
const SKIN_COLOR := Color("#d0b18a")
const HAIR_COLOR := Color("#594a3e")

var touch_direction := Vector2.ZERO
var facing := Vector2.DOWN
var step_phase := 0.0
var is_walking := false
var input_locked := false


func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	var shape := CollisionShape2D.new()
	var capsule := CapsuleShape2D.new()
	capsule.radius = 11.0
	capsule.height = 34.0
	shape.shape = capsule
	shape.position = Vector2(0, 3)
	add_child(shape)
	collision_layer = 1
	collision_mask = 1

	var camera := Camera2D.new()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.enabled = true
	add_child(camera)


func set_touch_direction(value: Vector2) -> void:
	touch_direction = value.limit_length(1.0)


func set_input_locked(value: bool) -> void:
	input_locked = value
	if input_locked:
		touch_direction = Vector2.ZERO


func _physics_process(delta: float) -> void:
	var direction := Vector2.ZERO
	if not input_locked:
		direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
		if touch_direction.length() > direction.length():
			direction = touch_direction

	_update_pose(direction, delta)
	velocity = direction.normalized() * WALK_SPEED * minf(direction.length(), 1.0)
	move_and_slide()
	queue_redraw()


func _update_pose(direction: Vector2, delta: float) -> void:
	is_walking = direction.length() > 0.08
	if is_walking:
		if absf(direction.x) > absf(direction.y):
			facing = Vector2.RIGHT if direction.x > 0.0 else Vector2.LEFT
		else:
			facing = Vector2.DOWN if direction.y > 0.0 else Vector2.UP
		step_phase += delta * 11.0
	else:
		step_phase = 0.0


func _draw() -> void:
	var stride := sin(step_phase) * 3.2 if is_walking else 0.0
	var bob := absf(sin(step_phase)) * 1.5 if is_walking else 0.0
	var facing_side := facing.x != 0.0
	var looking_up := facing == Vector2.UP

	# Soft ground shadow and feet keep the character anchored to the map.
	var shadow := PackedVector2Array()
	for i in range(25):
		var angle := TAU * float(i) / 24.0
		shadow.append(Vector2(cos(angle) * 13.0, 15.0 + sin(angle) * 6.0))
	draw_colored_polygon(shadow, Color(0, 0, 0, 0.22))

	var leg_color := Color("#51483f")
	if is_walking:
		draw_line(Vector2(-4, 8 - bob), Vector2(-5 - stride, 18 - bob), leg_color, 4.0)
		draw_line(Vector2(4, 8 - bob), Vector2(5 + stride, 18 - bob), leg_color, 4.0)
	else:
		draw_line(Vector2(-4, 8), Vector2(-4, 17), leg_color, 4.0)
		draw_line(Vector2(4, 8), Vector2(4, 17), leg_color, 4.0)

	# Jacket silhouette, collar and shoulder highlights.
	draw_colored_polygon(PackedVector2Array([
		Vector2(-7, -7 - bob), Vector2(7, -7 - bob),
		Vector2(10, 5 - bob), Vector2(7, 11 - bob),
		Vector2(-7, 11 - bob), Vector2(-10, 5 - bob)
	]), BODY_COLOR)
	draw_line(Vector2(-6, -4 - bob), Vector2(-8, 5 - bob), COAT_LIGHT, 2.0)
	draw_line(Vector2(6, -4 - bob), Vector2(8, 5 - bob), COAT_LIGHT, 2.0)
	draw_line(Vector2(-3, -5 - bob), Vector2(0, 1 - bob), Color("#c4b397"), 1.4)

	if facing_side:
		var side_sign := signf(facing.x)
		draw_circle(Vector2(side_sign * 1.0, -14 - bob), 8.0, SKIN_COLOR)
		draw_arc(Vector2(side_sign * 1.0, -15 - bob), 8.0, PI, TAU, 20, HAIR_COLOR, 4.0)
		draw_circle(Vector2(side_sign * 5.0, -14 - bob), 1.3, Color("#302c29"))
		draw_line(Vector2(side_sign * 7.0, -9 - bob), Vector2(side_sign * 9.0, -5 - bob), SKIN_COLOR, 2.0)
	elif looking_up:
		draw_circle(Vector2(0, -14 - bob), 8.0, SKIN_COLOR)
		draw_arc(Vector2(0, -16 - bob), 8.0, PI, TAU, 20, HAIR_COLOR, 5.0)
		draw_arc(Vector2(0, -14 - bob), 6.0, PI, TAU, 16, Color("#8f725b"), 2.0)
	else:
		draw_circle(Vector2(0, -14 - bob), 8.0, SKIN_COLOR)
		draw_arc(Vector2(0, -15 - bob), 8.0, PI, TAU, 20, HAIR_COLOR, 4.0)
		draw_circle(Vector2(-3, -14 - bob), 1.1, Color("#302c29"))
		draw_circle(Vector2(3, -14 - bob), 1.1, Color("#302c29"))
		draw_line(Vector2(-2, -9 - bob), Vector2(2, -9 - bob), Color("#9b6655"), 1.0)
