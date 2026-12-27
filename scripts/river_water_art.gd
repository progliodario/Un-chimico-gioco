extends Node2D

const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

var redraw_elapsed := 0.0

## Subtle animated reflections for the river; intentionally restrained behind gameplay.
var wave_phase := 0.0


func _process(delta: float) -> void:
	wave_phase = fposmod(wave_phase + delta * 0.72, TAU)
	redraw_elapsed += delta
	if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
		redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
		queue_redraw()


func _draw() -> void:
	# Canvas rendering is skipped by headless CI; the animation state remains testable.
	if DisplayServer.get_name() == "headless":
		return
	var bands := [1242.0, 1276.0, 1408.0, 1446.0, 1492.0, 1540.0, 1594.0, 1640.0, 1810.0, 1852.0]
	for band_index in range(bands.size()):
		var base_y: float = bands[band_index]
		for segment in range(10):
			var x := 1148.0 + float(segment) * 70.0
			var offset := sin(wave_phase + float(segment) * 0.68 + float(band_index) * 0.43) * 5.0
			var length := 18.0 + float((segment + band_index) % 4) * 7.0
			var alpha := 0.10 + float((segment * 3 + band_index) % 5) * 0.025
			draw_line(
				Vector2(x, base_y + offset),
				Vector2(x + length, base_y + offset + sin(wave_phase * 0.8 + segment) * 2.0),
				Color("#d0d8c8", alpha),
				1.2
			)
	# Small broken highlights make the surface feel reflective rather than tiled.
	for index in range(18):
		var x := 1170.0 + fposmod(float(index * 83) + wave_phase * 24.0, 680.0)
		var y := 1410.0 + fposmod(float(index * 47), 270.0)
		if y > 1722.0:
			continue
		draw_line(Vector2(x, y), Vector2(x + 8.0, y - 1.0), Color("#e0e0cb", 0.16), 1.0)
	# Reeds and low bank grass frame the water without obscuring the bridges.
	for bank_y in [1260.0, 1450.0, 1665.0, 1840.0]:
		for side_x in [1130.0, 1880.0]:
			for reed in range(3):
				var root := Vector2(side_x + float(reed) * 7.0, bank_y + float(reed % 2) * 5.0)
				var lean := sin(wave_phase + reed + bank_y * 0.01) * 3.0
				draw_line(root, root + Vector2(lean - 2.0, -13.0 - float(reed % 2) * 4.0), Color("#879477", 0.66), 1.8)
