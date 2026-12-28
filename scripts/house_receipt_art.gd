extends Node2D

const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

## A fragile receipt on a desk; it opens visually only after the station clue.
var memory_revealed := false
var dust_phase := 0.0
var redraw_elapsed := 0.0


func set_memory_revealed(value: bool) -> void:
	memory_revealed = value
	if DisplayServer.get_name() != "headless":
		queue_redraw()


func _process(delta: float) -> void:
	dust_phase = fposmod(dust_phase + delta, TAU)
	redraw_elapsed += delta
	if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
		redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
		if DisplayServer.get_name() != "headless":
			queue_redraw()


func _draw() -> void:
	if DisplayServer.get_name() == "headless":
		return

	# Desk surface and an envelope stained by years of damp.
	draw_colored_polygon(PackedVector2Array([
		Vector2(-72, 12), Vector2(72, 12), Vector2(62, 42), Vector2(-62, 42)
	]), Color("#55483a"))
	draw_line(Vector2(-65, 16), Vector2(65, 16), Color("#a18463", 0.55), 2.0)
	draw_rect(Rect2(-35, -19, 70, 38), Color("#b99d76"))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-35, -19), Vector2(0, 3), Vector2(35, -19)
	]), Color("#d2b88e"))
	draw_line(Vector2(-35, 19), Vector2(0, 1), Color("#8d765b"), 1.0)
	draw_line(Vector2(35, 19), Vector2(0, 1), Color("#8d765b"), 1.0)
	draw_circle(Vector2(27, -13), 7, Color("#7d7763", 0.35))
	draw_circle(Vector2(30, -11), 4, Color("#8e826b", 0.22))

	if memory_revealed:
		# The receipt sits above the opened envelope; text is deliberately fragmentary.
		draw_rect(Rect2(-28, -33, 56, 23), Color("#eee1c4"))
		draw_line(Vector2(-22, -27), Vector2(20, -27), Color("#8d8068", 0.8), 0.8)
		draw_line(Vector2(-22, -21), Vector2(13, -21), Color("#8d8068", 0.7), 0.8)
		draw_string(ThemeDB.fallback_font, Vector2(-22, -15), "LIDIA", HORIZONTAL_ALIGNMENT_LEFT, -1, 6, Color("#745e4a"))
		draw_line(Vector2(-31, -36), Vector2(31, -36), Color("#d6c6a6", 0.72), 1.0)
	else:
		draw_line(Vector2(-23, -8), Vector2(23, -8), Color("#8d765b", 0.72), 1.0)

	# Dust is a quiet visual cue, not an interactive particle system.
	for mote in range(5):
		var x := sin(dust_phase * 0.4 + float(mote) * 1.7) * (22.0 + float(mote) * 5.0)
		var y := -42.0 + float(mote) * 8.0
		draw_circle(Vector2(x, y), 0.65, Color("#e7d9bb", 0.24))
