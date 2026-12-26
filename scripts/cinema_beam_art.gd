extends Node2D

## A restrained animated layer over the old cinema's projector beam.
var beam_phase := 0.0


func _process(delta: float) -> void:
	beam_phase = fposmod(beam_phase + delta, TAU)
	if DisplayServer.get_name() != "headless":
		queue_redraw()


func _draw() -> void:
	if DisplayServer.get_name() == "headless":
		return

	var breath := 0.045 + (sin(beam_phase * 0.72) + 1.0) * 0.012
	var top_edge := Vector2(8, -8)
	var bottom_edge := Vector2(8, 8)
	var screen_top := Vector2(120, -62)
	var screen_bottom := Vector2(120, 58)

	# Two translucent layers keep the beam visible without washing out the room.
	draw_colored_polygon(
		PackedVector2Array([top_edge, screen_top, screen_bottom, bottom_edge]),
		Color("#e8ddc3", breath)
	)
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(12, -3), Vector2(120, -28),
			Vector2(120, 24), Vector2(12, 3)
		]),
		Color("#f2e8d1", breath * 0.72)
	)

	# Dust drifts through the cone at slightly different speeds.
	for mote_index in range(9):
		var seed := float(mote_index)
		var progress := fposmod(seed * 0.137 + beam_phase * (0.035 + seed * 0.0015), 1.0)
		var x := lerpf(17.0, 112.0, progress)
		var spread := lerpf(2.0, 48.0, progress)
		var vertical := sin(beam_phase * 0.6 + seed * 2.1) * 0.45
		var y := lerpf(-5.0, -2.0, progress) + sin(seed * 1.91) * spread * 0.55 + vertical
		var radius := 0.7 + float(mote_index % 3) * 0.25
		draw_circle(Vector2(x, y), radius, Color("#fff1d2", 0.23 + breath))
		draw_circle(Vector2(x + 0.8, y - 0.5), 0.35, Color("#fff8e7", 0.32))
