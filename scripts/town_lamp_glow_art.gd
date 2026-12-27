extends Node2D

const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

var redraw_elapsed := 0.0

## Low-intensity pools around street lamps; deliberately subtle and inexpensive.
var light_phase := 0.0
var base_strength := 1.0


func _process(delta: float) -> void:
	light_phase = fposmod(light_phase + delta * 0.7, TAU)
	redraw_elapsed += delta
	if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
		redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
		if DisplayServer.get_name() != "headless":
			queue_redraw()


func _draw() -> void:
	if DisplayServer.get_name() == "headless":
		return
	var flicker := 0.94 + 0.06 * sin(light_phase + position.x * 0.013)
	var strength := base_strength * flicker
	draw_circle(Vector2.ZERO, 62, Color("#e6c994", 0.025 * strength))
	draw_circle(Vector2.ZERO, 43, Color("#e8d0a3", 0.035 * strength))
	draw_circle(Vector2.ZERO, 22, Color("#f0dcb5", 0.045 * strength))
	# A few drifting motes keep the pool from reading as a static marker.
	for mote in range(3):
		var angle := light_phase * 0.45 + float(mote) * TAU / 3.0
		var radius := 27.0 + float(mote) * 7.0
		var point := Vector2(cos(angle), sin(angle) * 0.42) * radius
		draw_circle(point, 1.0, Color("#f0dfb8", 0.17 * strength))
