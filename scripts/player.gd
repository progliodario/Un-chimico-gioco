extends CharacterBody2D

const WALK_SPEED := 220.0
var touch_direction := Vector2.ZERO
var facing := Vector2.DOWN
var step_phase := 0.0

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
	z_index = 20
	var camera := Camera2D.new()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.enabled = true
	add_child(camera)

func set_touch_direction(value: Vector2) -> void:
	touch_direction = value.limit_length(1.0)

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if touch_direction.length() > direction.length():
		direction = touch_direction
	if direction.length() > 0.08:
		facing = direction.normalized()
		step_phase += delta * 11.0
	else:
		step_phase = 0.0
	velocity = direction.normalized() * WALK_SPEED * minf(direction.length(), 1.0)
	move_and_slide()
	queue_redraw()

func _draw() -> void:
	var bob := absf(sin(step_phase)) * 1.8 if velocity.length() > 5.0 else 0.0
	var shadow := PackedVector2Array()
	for i in range(25):
		var a := TAU * float(i) / 24.0
		shadow.append(Vector2(cos(a) * 13.0, 15.0 + sin(a) * 6.0))
	draw_colored_polygon(shadow, Color(0, 0, 0, 0.22))
	draw_circle(Vector2(0, 2 - bob), 11, Color("#344b4d"))
	draw_rect(Rect2(-8, -3 - bob, 16, 16), Color("#344b4d"))
	draw_arc(Vector2(0, 1 - bob), 11, PI, TAU, 24, Color("#6f8980"), 2.0)
	draw_circle(Vector2(0, -13 - bob), 8, Color("#d0b18a"))
	draw_arc(Vector2(0, -14 - bob), 8, PI, TAU, 20, Color("#594a3e"), 4.0)
	draw_circle(Vector2(-3, -14) + facing * 1.0 - Vector2(0, bob), 1.2, Color("#302c29"))
	draw_circle(Vector2(3, -14) + facing * 1.0 - Vector2(0, bob), 1.2, Color("#302c29"))
