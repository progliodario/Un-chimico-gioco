extends Node2D

const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

var redraw_elapsed := 0.0

## Small identity details layered over the shared NPC spritesheet.
var character_id := "person"
var detail_phase := 0.0


func _process(delta: float) -> void:
	detail_phase = fposmod(detail_phase + delta, TAU)
	redraw_elapsed += delta
	if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
		redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
		if DisplayServer.get_name() != "headless":
			queue_redraw()


func _draw() -> void:
	if DisplayServer.get_name() == "headless":
		return

	match character_id:
		"barista":
			# Dark apron and a small brass name pin.
			draw_colored_polygon(PackedVector2Array([
				Vector2(-12, 4), Vector2(12, 4), Vector2(10, 28),
				Vector2(-10, 28)
			]), Color("#394b43"))
			draw_line(Vector2(-12, 6), Vector2(-7, 0), Color("#b8a27a"), 1.6)
			draw_line(Vector2(12, 6), Vector2(7, 0), Color("#b8a27a"), 1.6)
			draw_circle(Vector2(7, 12), 1.8, Color("#d6bd82"))
			draw_line(Vector2(-7, 20), Vector2(7, 20), Color("#829083", 0.8), 0.8)
		"photographer":
			# A leather strap crosses the coat; the camera rests at the hip.
			draw_line(Vector2(-11, 2), Vector2(10, 27), Color("#c0a27a"), 2.2)
			draw_line(Vector2(-9, 3), Vector2(12, 28), Color("#5d4638"), 0.9)
			draw_rect(Rect2(7, 20, 12, 9), Color("#343c3b"))
			draw_rect(Rect2(9, 18, 5, 3), Color("#68716a"))
			draw_circle(Vector2(15, 24), 2.6, Color("#9caaa0"))
			draw_circle(Vector2(15, 24), 1.1, Color("#303a3a"))
			draw_circle(Vector2(15, 24), 3.2, Color("#d4c09a", 0.22 + 0.08 * sin(detail_phase)))
		"station_clerk":
			# Marta's wool scarf and a small ticket punch.
			draw_colored_polygon(PackedVector2Array([
				Vector2(-8, -2), Vector2(8, -2), Vector2(5, 7),
				Vector2(2, 15), Vector2(-4, 9)
			]), Color("#9a7864"))
			draw_line(Vector2(-7, 1), Vector2(7, 1), Color("#d0b59a", 0.8), 1.0)
			draw_rect(Rect2(-15, 18, 7, 9), Color("#5b625b"))
			draw_circle(Vector2(-11.5, 20), 1.1, Color("#d6c18f"))
