extends Node2D

var character_id := "person"
var character_name := "Persona"
var coat_color := Color("#52615b")
var hair_color := Color("#51453d")
const AMBIENT_UPDATE_INTERVAL := 1.0 / 30.0

var idle_phase := 0.0
var update_elapsed := 0.0
var character_sprite: Sprite2D
var character_shadow: Polygon2D
var idle_breath_phase := 0.0
var idle_gesture_phase := 0.0


func _ready() -> void:
	match character_id:
		"photographer":
			idle_phase = 1.7
		"station_clerk":
			idle_phase = 3.2
		_:
			idle_phase = 0.0
	var sheet := load("res://art/npc_sheet.svg") as Texture2D
	if sheet == null:
		push_warning("Spritesheet NPC non disponibile.")
		return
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

	character_sprite = Sprite2D.new()
	character_sprite.name = "CharacterSprite"
	character_sprite.texture = sheet
	character_sprite.region_enabled = true
	if character_id == "barista":
		character_sprite.region_rect = Rect2(0, 0, 64, 64)
	elif character_id == "photographer":
		character_sprite.region_rect = Rect2(64, 0, 64, 64)
	else:
		character_sprite.region_rect = Rect2(128, 0, 64, 64)
	character_sprite.position = Vector2(0, -41)
	add_child(character_sprite)

	var accessories := Node2D.new()
	accessories.name = "IdentityAccessories"
	accessories.set_script(preload("res://scripts/npc_accessory_art.gd"))
	accessories.set("character_id", character_id)
	character_sprite.add_child(accessories)


func _process(delta: float) -> void:
	idle_phase = fposmod(idle_phase + delta, TAU)
	update_elapsed += delta
	if update_elapsed < AMBIENT_UPDATE_INTERVAL:
		return
	update_elapsed = fposmod(update_elapsed, AMBIENT_UPDATE_INTERVAL)
	if is_instance_valid(character_sprite):
		var breath := sin(idle_phase * 1.4)
		idle_breath_phase = sin(idle_phase * 1.4 + 0.8)
		# Tiny, slow weight shifts keep the three silhouettes from feeling like looping mannequins.
		idle_gesture_phase = sin(idle_phase * 0.47 + float(character_id.length()))
		character_sprite.position = Vector2(idle_gesture_phase * 0.32, -41.0 + breath * 0.62)
		character_sprite.rotation = idle_gesture_phase * 0.012
		if is_instance_valid(character_shadow):
			character_shadow.scale.x = 1.0 + idle_breath_phase * 0.022
			character_shadow.scale.y = 1.0 - idle_breath_phase * 0.012


func _draw() -> void:
	# NPC silhouettes are supplied by the shared vector character sheet.
	pass
