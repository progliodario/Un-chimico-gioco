extends Node2D

const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

## The projection surface changes only when the reel is aligned or played.
var reel_stage := 0
var screen_phase := 0.0
var transition_flash := 0.0
var redraw_elapsed := 0.0


func set_reel_stage(value: int) -> void:
	var next_stage := clampi(value, 0, 2)
	if next_stage != reel_stage:
		reel_stage = next_stage
		transition_flash = 0.22
	if DisplayServer.get_name() != "headless":
		queue_redraw()


func _process(delta: float) -> void:
	screen_phase = fposmod(screen_phase + delta, TAU)
	transition_flash = maxf(0.0, transition_flash - delta)
	redraw_elapsed += delta
	if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
		redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
		if DisplayServer.get_name() != "headless":
			queue_redraw()


func _draw() -> void:
	if DisplayServer.get_name() == "headless":
		return

	var flicker := 0.88 + sin(screen_phase * 7.0) * 0.035
	# A narrow screen, seen from above, sits at the far end of the projector beam.
	draw_rect(Rect2(-5, -59, 10, 118), Color("#302f2b"))
	draw_rect(Rect2(-3, -54, 6, 108), Color("#8d8978"))
	draw_rect(Rect2(-2, -51, 4, 102), Color("#d4cbb1", 0.72 * flicker))
	draw_line(Vector2(-4, -54), Vector2(-4, 54), Color("#b49b76", 0.72), 1.0)
	draw_line(Vector2(4, -54), Vector2(4, 54), Color("#b49b76", 0.72), 1.0)

	# Sprocket holes and a moving scan band make the projected frame feel mechanical.
	for hole_index in range(9):
		var hole_y := -48.0 + float(hole_index) * 12.0
		draw_circle(Vector2(-4.0, hole_y), 0.75, Color("#403d34", 0.7))
		draw_circle(Vector2(4.0, hole_y), 0.75, Color("#403d34", 0.7))
	var scan_y := -48.0 + fposmod(screen_phase * 15.0, 96.0)
	draw_line(Vector2(-1.5, scan_y), Vector2(1.5, scan_y), Color("#fff4d8", 0.34), 0.8)

	if reel_stage == 0:
		# The unaligned film leaves only a weak, unfocused patch.
		draw_line(Vector2(-1, -30), Vector2(1, 30), Color("#f0e5c9", 0.24 * flicker), 1.0)
		_draw_transition_flash()
		return

	if reel_stage == 1:
		# Three registration marks become visible before the film can advance.
		for mark_y in [-31.0, 0.0, 31.0]:
			draw_line(Vector2(-2, mark_y), Vector2(2, mark_y), Color("#554f42", 0.82), 1.2)
			draw_circle(Vector2(0, mark_y), 1.1, Color("#eee1c1", 0.9))
		draw_line(Vector2(-1, -43), Vector2(1, 43), Color("#f3e7c8", 0.34), 0.8)
		_draw_transition_flash()
		return

	# The played frame: an empty platform, a bench and one anonymous figure.
	# The narrow, overexposed image deliberately withholds facial identity.
	draw_line(Vector2(-1, -43), Vector2(1, 43), Color("#7d8175", 0.5), 1.0)
	draw_line(Vector2(-2, -24), Vector2(2, -24), Color("#52564f", 0.72), 1.0)
	draw_line(Vector2(-2, 24), Vector2(2, 24), Color("#52564f", 0.72), 1.0)
	# Bench and the small parcel beneath it.
	draw_line(Vector2(-2, -13), Vector2(2, -13), Color("#454940", 0.92), 1.5)
	draw_line(Vector2(-2, -17), Vector2(2, -17), Color("#454940", 0.86), 1.0)
	draw_line(Vector2(-1, -13), Vector2(-1, -8), Color("#454940", 0.9), 0.8)
	draw_line(Vector2(1, -13), Vector2(1, -8), Color("#454940", 0.9), 0.8)
	draw_rect(Rect2(-1.5, -10, 3.0, 2.5), Color("#8a765b", 0.95))
	# The person remains a silhouette, with no face or identifying features.
	draw_circle(Vector2(0, 13), 1.5, Color("#3d4540", 0.95))
	draw_line(Vector2(0, 15), Vector2(0, 23), Color("#3d4540", 0.95), 1.7)
	draw_line(Vector2(0, 17), Vector2(1.7, 19), Color("#3d4540", 0.9), 1.0)
	draw_line(Vector2(0, 23), Vector2(-1.5, 28), Color("#3d4540", 0.9), 1.0)
	# A pale interruption hints at the burned frame that follows.
	draw_line(Vector2(-1, 35), Vector2(1, 35), Color("#f4e9cf", 0.72 * flicker), 2.0)

	_draw_transition_flash()


func _draw_transition_flash() -> void:
	if transition_flash <= 0.0:
		return
	var strength := transition_flash / 0.22
	draw_rect(Rect2(-2, -51, 4, 102), Color("#fff1d2", strength * 0.24))
