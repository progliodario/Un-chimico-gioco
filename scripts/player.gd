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
var character_sprite: AnimatedSprite2D
var character_shadow: Polygon2D
var idle_phase := 0.0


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

	character_shadow = Polygon2D.new()
	character_shadow.name = "CharacterShadow"
	character_shadow.color = Color("#28312d", 0.26)
	character_shadow.position = Vector2(0, 7)
	character_shadow.polygon = PackedVector2Array([
		Vector2(-13, 0), Vector2(-11, -3), Vector2(-7, -4),
		Vector2(0, -4.5), Vector2(7, -4), Vector2(11, -3),
		Vector2(13, 0), Vector2(11, 3), Vector2(7, 4),
		Vector2(0, 4.5), Vector2(-7, 4), Vector2(-11, 3)
	])
	add_child(character_shadow)

	var camera := Camera2D.new()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.enabled = true
	add_child(camera)

	character_sprite = AnimatedSprite2D.new()
	character_sprite.name = "CharacterSprite"
	character_sprite.sprite_frames = _build_sprite_frames()
	character_sprite.position = Vector2(0, -41)
	add_child(character_sprite)
	character_sprite.play("idle_down")


func _build_sprite_frames() -> SpriteFrames:
	var frames := SpriteFrames.new()
	var sheet := load("res://art/player_sheet.svg") as Texture2D
	if sheet == null:
		push_warning("Spritesheet del protagonista non disponibile.")
		return frames
	var directions := ["down", "left", "right", "up"]
	for row in range(directions.size()):
		var direction_name: String = directions[row]
		var idle_name := "idle_" + direction_name
		frames.add_animation(idle_name)
		frames.set_animation_loop(idle_name, true)
		frames.set_animation_speed(idle_name, 1.0)
		var idle_texture := AtlasTexture.new()
		idle_texture.atlas = sheet
		idle_texture.region = Rect2(0, row * 64, 64, 64)
		frames.add_frame(idle_name, idle_texture)
		var walk_name := "walk_" + direction_name
		frames.add_animation(walk_name)
		frames.set_animation_loop(walk_name, true)
		frames.set_animation_speed(walk_name, 8.0)
		for frame_index in range(4):
			var frame_texture := AtlasTexture.new()
			frame_texture.atlas = sheet
			frame_texture.region = Rect2(frame_index * 64, row * 64, 64, 64)
			frames.add_frame(walk_name, frame_texture, 0.12)
	return frames


func set_touch_direction(value: Vector2) -> void:
	if input_locked:
		touch_direction = Vector2.ZERO
		return
	touch_direction = value.limit_length(1.0)


func set_input_locked(value: bool) -> void:
	input_locked = value
	if input_locked:
		touch_direction = Vector2.ZERO
		velocity = Vector2.ZERO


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
		idle_phase = 0.0
		if absf(direction.x) > absf(direction.y):
			facing = Vector2.RIGHT if direction.x > 0.0 else Vector2.LEFT
		else:
			facing = Vector2.DOWN if direction.y > 0.0 else Vector2.UP
		step_phase += delta * 11.0
	else:
		step_phase = 0.0
		idle_phase += delta
	if is_instance_valid(character_sprite):
		var direction_name := "down"
		if facing == Vector2.UP:
			direction_name = "up"
		elif facing == Vector2.LEFT:
			direction_name = "left"
		elif facing == Vector2.RIGHT:
			direction_name = "right"
		var animation_name := ("walk_" if is_walking else "idle_") + direction_name
		if character_sprite.animation != animation_name:
			character_sprite.play(animation_name)
		if is_walking:
			character_sprite.position.y = -41.0 - absf(sin(step_phase * 2.0)) * 1.15
			character_shadow.scale.x = 1.0 + sin(step_phase * 2.0) * 0.035
		else:
			character_sprite.position.y = -41.0 + sin(idle_phase * 1.7) * 0.38
			character_shadow.scale.x = 1.0 + sin(idle_phase * 1.7) * 0.018


func _draw() -> void:
	# The original directional character sheet provides all character poses.
	pass
