extends Node2D

const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

var redraw_elapsed := 0.0

var photo_stage := 0
var archive_choice := ""
var ambience_phase := 0.0


func _process(delta: float) -> void:
	ambience_phase = fposmod(ambience_phase + delta, TAU)
	redraw_elapsed += delta
	if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
		redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
		if DisplayServer.get_name() != "headless":
			queue_redraw()


func _draw() -> void:
	# The headless regression validates state, not CanvasItem rendering.
	if DisplayServer.get_name() == "headless":
		return
	# A compact, warm-dark room with worn plaster, tiled floor and used furniture.
	draw_rect(Rect2(0, 0, 342, 192), Color("#5d5148"))
	draw_rect(Rect2(0, 0, 342, 34), Color("#51463f"))
	draw_rect(Rect2(0, 31, 342, 5), Color("#9a8067"))
	for column in range(8):
		for row in range(4):
			var tile_color := Color("#786b5c") if (column + row) % 2 == 0 else Color("#716455")
			draw_rect(Rect2(5 + column * 42, 39 + row * 38, 40, 36), tile_color)
			draw_line(Vector2(7 + column * 42, 40 + row * 38), Vector2(43 + column * 42, 40 + row * 38), Color("#b4a28a", 0.12), 1)
	for i in range(24):
		var x := 8.0 + fposmod(float(i * 47 + 13), 326.0)
		var y := 42.0 + fposmod(float(i * 31 + 9), 144.0)
		draw_circle(Vector2(x, y), 0.8, Color("#d2bda0", 0.12))

	# Damp plaster blooms and fine cracks make the room feel used, not sterile.
	for stain in [Vector2(12, 38), Vector2(171, 33), Vector2(315, 91), Vector2(7, 151)]:
		draw_arc(stain, 8.0, 0.1, 2.8, 12, Color("#302f2b", 0.22), 2.0, true)
		draw_arc(stain + Vector2(2, 1), 12.0, 0.4, 3.2, 14, Color("#c0a88b", 0.10), 1.0, true)
	for crack_index in range(5):
		var crack_x := 34.0 + float(crack_index) * 67.0
		draw_line(Vector2(crack_x, 34), Vector2(crack_x + 2.0, 38), Color("#302f2b", 0.22), 1.0)

	# Wall-mounted contact prints and a narrow shelf.
	draw_rect(Rect2(14, 8, 92, 24), Color("#332f2b"))
	for index in range(3):
		var print_x := 19.0 + index * 29.0
		draw_rect(Rect2(print_x, 11, 24, 17), Color("#e0d4bd"))
		draw_rect(Rect2(print_x + 2, 13, 20, 13), Color("#8b9487"))
		draw_line(Vector2(print_x + 3, 24), Vector2(print_x + 20, 15), Color("#5e655c"), 1)
	draw_rect(Rect2(118, 12, 72, 7), Color("#8b7258"))
	draw_rect(Rect2(122, 19, 4, 10), Color("#51443a"))
	draw_rect(Rect2(178, 19, 4, 10), Color("#51443a"))
	draw_rect(Rect2(127, 7, 18, 5), Color("#b29b7a"))
	draw_rect(Rect2(151, 6, 25, 6), Color("#6c7167"))

	# A small wall clock stopped at 18:10, the time that keeps returning in the archive.
	draw_circle(Vector2(197, 22), 11.0, Color("#332f2b"))
	draw_circle(Vector2(197, 22), 8.5, Color("#d6c9ad"))
	draw_circle(Vector2(197, 22), 7.0, Color("#eee3cd"))
	for tick_index in range(12):
		var tick_angle := float(tick_index) * TAU / 12.0
		var tick_start := Vector2(197, 22) + Vector2(cos(tick_angle), sin(tick_angle)) * 6.0
		var tick_end := Vector2(197, 22) + Vector2(cos(tick_angle), sin(tick_angle)) * 7.2
		draw_line(tick_start, tick_end, Color("#766a57"), 0.8)
	# Minute hand at ten past; hour hand just past six.
	draw_line(Vector2(197, 22), Vector2(203, 18.5), Color("#554b40"), 1.1)
	draw_line(Vector2(197, 22), Vector2(195.8, 27.5), Color("#554b40"), 1.5)
	draw_circle(Vector2(197, 22), 1.0, Color("#8b5949"))

	# Workbench, drawers and a worn wooden edge.
	draw_rect(Rect2(13, 61, 150, 12), Color("#4b3b31"))
	draw_rect(Rect2(10, 65, 156, 8), Color("#a17b59"))
	draw_rect(Rect2(17, 73, 7, 38), Color("#514136"))
	draw_rect(Rect2(151, 73, 7, 38), Color("#514136"))
	draw_rect(Rect2(31, 78, 118, 20), Color("#6e5745"))
	draw_line(Vector2(33, 86), Vector2(146, 86), Color("#b18a62", 0.5), 1)
	for drawer_x in [39.0, 91.0]:
		draw_rect(Rect2(drawer_x, 90, 34, 5), Color("#4e4036"))
		draw_circle(Vector2(drawer_x + 17, 92), 1.5, Color("#c7b18b"))

	# Enlarger column and lens, with a restrained breathing pool of red safelight.
	var pulse := 0.075 + (sin(ambience_phase * 1.15) + 1.0) * 0.018
	draw_circle(Vector2(299, 19), 40, Color("#b64b42", pulse))
	draw_circle(Vector2(299, 19), 22, Color("#b64b42", pulse * 1.5))
	draw_line(Vector2(226, 10), Vector2(226, 63), Color("#343a36"), 5)
	draw_rect(Rect2(211, 7, 31, 17), Color("#303633"))
	draw_rect(Rect2(216, 10, 21, 10), Color("#5e625a"))
	draw_circle(Vector2(226, 26), 5, Color("#252c29"))
	draw_rect(Rect2(218, 29, 16, 5), Color("#b4a38a"))
	draw_rect(Rect2(205, 64, 43, 7), Color("#4d5149"))

	# Reagent reflections drift slowly across the three baths.
	for bath_index in range(3):
		var bath_center_x := 39.5 + float(bath_index) * 49.0
		var ripple_x := bath_center_x + sin(ambience_phase * 0.8 + float(bath_index)) * 8.0
		draw_arc(Vector2(ripple_x, 132), 7.0, 0.12, 2.7, 12, Color("#e4d4b8", 0.18), 1.0, true)
		draw_circle(Vector2(ripple_x + 8.0, 127.0 + cos(ambience_phase + float(bath_index)) * 2.0), 1.0, Color("#e4d4b8", 0.24))

	# Developing tray and the print that emerges with the three-step process.
	draw_rect(Rect2(187, 39, 93, 48), Color("#383b36"))
	draw_rect(Rect2(191, 43, 85, 40), Color("#9a8b73"))
	draw_rect(Rect2(196, 47, 75, 32), Color("#5c665e"))
	if photo_stage >= 1:
		draw_rect(Rect2(204, 49, 58, 28), Color("#e0d7c5"))
	if photo_stage >= 2:
		draw_rect(Rect2(208, 52, 50, 22), Color("#aeb6a7"))
		draw_colored_polygon(PackedVector2Array([Vector2(210, 70), Vector2(218, 58), Vector2(227, 67), Vector2(238, 55), Vector2(255, 70)]), Color("#6e7c6d"))
		draw_circle(Vector2(247, 56), 3, Color("#d0c3a9"))
	if photo_stage >= 3:
		draw_line(Vector2(211, 73), Vector2(256, 73), Color("#454d47"), 2)
		draw_rect(Rect2(208, 51, 50, 22), Color("#d8d1c0", 0.10), false, 1.2)

	# A few dust motes drift through the narrow red light, never obscuring the work surface.
	for mote_index in range(7):
		var mote_seed := float(mote_index)
		var mote_position := Vector2(
			248.0 + mote_seed * 10.0 + sin(ambience_phase * 0.32 + mote_seed * 1.7) * 5.0,
			35.0 + fposmod(mote_seed * 23.0 + ambience_phase * (3.0 + mote_seed * 0.12), 66.0)
		)
		draw_circle(mote_position, 0.8 + float(mote_index % 2) * 0.35, Color("#e8c9a0", 0.20))
		draw_circle(mote_position + Vector2(0.7, -0.5), 0.35, Color("#fff0d4", 0.22))

	# Three chemical baths, a sink and hanging tongs.
	for index in range(3):
		var bath_x := 18.0 + index * 49.0
		draw_rect(Rect2(bath_x, 119, 43, 28), Color("#4a4138"))
		var bath_color: Color = [Color("#8e5a4d"), Color("#65766b"), Color("#7d887b")][index]
		draw_rect(Rect2(bath_x + 3, 122, 37, 19), bath_color)
		draw_line(Vector2(bath_x + 5, 125), Vector2(bath_x + 37, 125), Color("#d2c2a0", 0.35), 1)
		draw_line(Vector2(bath_x + 10, 116), Vector2(bath_x + 10, 110), Color("#b7a88f"), 2)
		draw_line(Vector2(bath_x + 33, 116), Vector2(bath_x + 33, 110), Color("#b7a88f"), 2)
	draw_rect(Rect2(179, 112, 145, 42), Color("#5a5148"))
	draw_rect(Rect2(184, 116, 135, 32), Color("#6e8580"))
	draw_line(Vector2(188, 120), Vector2(314, 120), Color("#d0d5c6", 0.42), 1)
	draw_rect(Rect2(190, 154, 7, 22), Color("#51463c"))
	draw_rect(Rect2(306, 154, 7, 22), Color("#51463c"))
	draw_line(Vector2(203, 108), Vector2(203, 100), Color("#c3b294"), 2)
	draw_line(Vector2(212, 108), Vector2(212, 100), Color("#c3b294"), 2)

	# A drying line, clips and a small handwritten note.
	draw_line(Vector2(19, 45), Vector2(163, 45), Color("#b6a58a", 0.7), 1)
	for clip_x in [42.0, 91.0, 140.0]:
		draw_line(Vector2(clip_x, 45), Vector2(clip_x, 50), Color("#c9b999"), 1.5)
	draw_rect(Rect2(18, 49, 44, 8), Color("#d9cfb9"))
	draw_rect(Rect2(23, 52, 31, 1), Color("#887b67"))
	if not archive_choice.is_empty():
		_draw_archive_outcome()


func _draw_archive_outcome() -> void:
	# The last decision leaves a small, physical trace on the workbench.
	draw_rect(Rect2(17, 154, 146, 29), Color("#40372f"))
	draw_rect(Rect2(20, 157, 140, 22), Color("#9b7a59"))
	match archive_choice:
		"shared":
			for index in range(3):
				var print_x := 27.0 + float(index) * 39.0
				draw_rect(Rect2(print_x, 158, 32, 18), Color("#e8ddc8"))
				draw_rect(Rect2(print_x + 3, 161, 26, 11), [Color("#8d9b8d"), Color("#9ba99e"), Color("#7d887f")][index])
				draw_line(Vector2(print_x + 4, 173), Vector2(print_x + 27, 173), Color("#766b59", 0.65), 1)
		"returned":
			for index in range(3):
				var envelope_x := 27.0 + float(index) * 39.0
				draw_rect(Rect2(envelope_x, 159, 32, 16), Color("#e8ddc8"))
				draw_colored_polygon(PackedVector2Array([
					Vector2(envelope_x, 159), Vector2(envelope_x + 16, 168),
					Vector2(envelope_x + 32, 159)
				]), Color("#c4b28f"))
				draw_line(Vector2(envelope_x + 5, 171), Vector2(envelope_x + 25, 171), Color("#8a765e", 0.7), 1)
		"preserved":
			draw_rect(Rect2(39, 160, 101, 15), Color("#6a5746"))
			draw_rect(Rect2(35, 157, 109, 5), Color("#8e7358"))
			draw_rect(Rect2(72, 163, 38, 8), Color("#d9c8a7"))
			draw_line(Vector2(78, 166), Vector2(104, 166), Color("#7d6e58"), 1)
