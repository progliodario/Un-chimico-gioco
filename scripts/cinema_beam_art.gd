extends Node2D

const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

var redraw_elapsed := 0.0

## A restrained animated layer over the old cinema's projector beam.
var beam_phase := 0.0


func _process(delta: float) -> void:
	beam_phase = fposmod(beam_phase + delta, TAU)
	redraw_elapsed += delta
	if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
		redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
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

	# The two visible reel hubs turn slowly while the film advances.
	for reel_index in range(2):
		var reel_center := Vector2(-20.0, -7.0 + float(reel_index) * 14.0)
		draw_circle(reel_center, 5.2, Color("#292d2a"))
		draw_circle(reel_center, 3.8, Color("#a99a7c", 0.88))
		for spoke_index in range(4):
			var spoke_angle := beam_phase * (1.0 if reel_index == 0 else -0.82) + float(spoke_index) * TAU / 4.0
			var spoke_end := reel_center + Vector2(cos(spoke_angle), sin(spoke_angle)) * 3.0
			draw_line(reel_center, spoke_end, Color("#4c4a40"), 0.9)
		draw_circle(reel_center, 0.9, Color("#514b3e"))
	# A short loop of film catches the projector's warm internal light.
	draw_line(Vector2(-14, -4), Vector2(-7, -2), Color("#c8b997", 0.52), 1.0)
	draw_line(Vector2(-14, 4), Vector2(-7, 2), Color("#c8b997", 0.52), 1.0)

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
