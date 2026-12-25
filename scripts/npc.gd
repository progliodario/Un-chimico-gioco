extends Node2D

var character_id := "person"
var character_name := "Persona"
var coat_color := Color("#52615b")
var hair_color := Color("#51453d")
var idle_phase := 0.0


func _process(delta: float) -> void:
	idle_phase += delta
	queue_redraw()


func _draw() -> void:
	var breath := sin(idle_phase * 1.4) * 1.1
	var shadow := PackedVector2Array()
	for i in range(21):
		var angle := TAU * float(i) / 20.0
		shadow.append(Vector2(cos(angle) * 13.0, 14.0 + sin(angle) * 5.0))
	draw_colored_polygon(shadow, Color(0, 0, 0, 0.2))
	draw_rect(Rect2(-6, 3, 5, 12), Color("#51483f"))
	draw_rect(Rect2(1, 3, 5, 12), Color("#51483f"))
	draw_circle(Vector2(0, -2 - breath), 10, coat_color)
	draw_rect(Rect2(-8, -8 - breath, 16, 16), coat_color)
	draw_circle(Vector2(0, -16 - breath), 8, Color("#c79f7e"))
	draw_arc(Vector2(0, -17 - breath), 8, PI, TAU, 20, hair_color, 4.0)
	draw_circle(Vector2(-3, -16 - breath), 1.0, Color("#302c29"))
	draw_circle(Vector2(3, -16 - breath), 1.0, Color("#302c29"))
	draw_line(Vector2(-5, 0 - breath), Vector2(-9, 6 - breath), Color("#d0b18a"), 3.0)
	draw_line(Vector2(5, 0 - breath), Vector2(9, 6 - breath), Color("#d0b18a"), 3.0)
