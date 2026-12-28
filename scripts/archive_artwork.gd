extends Control

var artwork_kind := "bus_stop"


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#e7dcc2"))
	draw_rect(Rect2(4, 4, size.x - 8, size.y - 8), Color("#f3ead7"))
	draw_rect(Rect2(9, 9, size.x - 18, size.y - 18), Color("#b8c2b2"))
	match artwork_kind:
		"bus_stop":
			_draw_bus_stop()
		"station_board":
			_draw_station_board()
		"envelope":
			_draw_envelope()
		"shared_photo":
			_draw_shared_photo()
		"kept_photo":
			_draw_kept_photo()
		"cinema_reel":
			_draw_cinema_reel()
		"river_reflection":
			_draw_river_reflection()
		"archive_ending_shared":
			_draw_archive_ending("shared")
		"archive_ending_returned":
			_draw_archive_ending("returned")
		"archive_ending_preserved":
			_draw_archive_ending("preserved")
	for i in range(12):
		var px := 13.0 + fposmod(float(i * 29 + 7), maxf(size.x - 26.0, 1.0))
		var py := 12.0 + fposmod(float(i * 17 + 3), maxf(size.y - 24.0, 1.0))
		draw_circle(Vector2(px, py), 0.65, Color("#f7f0df", 0.35))


func _draw_bus_stop() -> void:
	draw_rect(Rect2(10, 10, size.x - 20, 32), Color("#a9b8b0"))
	draw_colored_polygon(PackedVector2Array([Vector2(10, 42), Vector2(size.x - 10, 42), Vector2(size.x - 10, size.y - 10), Vector2(10, size.y - 10)]), Color("#c1b69d"))
	draw_colored_polygon(PackedVector2Array([Vector2(14, 53), Vector2(size.x - 14, 53), Vector2(size.x - 14, 63), Vector2(14, 63)]), Color("#87917e"))
	draw_rect(Rect2(27, 35, 4, 39), Color("#665f51"))
	draw_rect(Rect2(size.x - 30, 35, 4, 39), Color("#665f51"))
	draw_line(Vector2(24, 35), Vector2(size.x - 24, 35), Color("#655d50"), 4)
	draw_line(Vector2(24, 40), Vector2(size.x - 24, 40), Color("#e0d5bd", 0.7), 1)
	draw_circle(Vector2(48, 65), 10, Color("#394641"), false, 1.6)
	draw_circle(Vector2(91, 65), 10, Color("#394641"), false, 1.6)
	draw_line(Vector2(48, 65), Vector2(66, 51), Color("#4b5148"), 2)
	draw_line(Vector2(66, 51), Vector2(91, 65), Color("#4b5148"), 2)
	draw_line(Vector2(48, 65), Vector2(72, 65), Color("#4b5148"), 2)
	draw_line(Vector2(66, 51), Vector2(70, 65), Color("#4b5148"), 2)
	draw_rect(Rect2(42, 42, 12, 7), Color("#a77d52"))
	draw_rect(Rect2(size.x - 17, 47, 8, 24), Color("#57544b"))
	draw_circle(Vector2(size.x - 13, 43), 5, Color("#b28f72"))


func _draw_station_board() -> void:
	draw_rect(Rect2(17, 15, size.x - 34, 55), Color("#46534f"))
	draw_rect(Rect2(21, 19, size.x - 42, 47), Color("#d5c6a6"))
	draw_line(Vector2(26, 31), Vector2(size.x - 25, 31), Color("#796d58"), 2)
	draw_line(Vector2(26, 43), Vector2(size.x - 25, 43), Color("#796d58"), 2)
	draw_line(Vector2(26, 55), Vector2(size.x - 25, 55), Color("#796d58"), 2)
	draw_rect(Rect2(28, 48, 34, 5), Color("#a35c4c"))
	draw_rect(Rect2(70, 48, 28, 5), Color("#65766d"))
	draw_line(Vector2(95, 14), Vector2(95, 71), Color("#b6a58a", 0.6), 1)


func _draw_envelope() -> void:
	draw_rect(Rect2(12, 12, size.x - 24, size.y - 24), Color("#8d826e"))
	draw_rect(Rect2(20, 18, size.x - 40, size.y - 36), Color("#e5d7b8"))
	draw_colored_polygon(PackedVector2Array([Vector2(20, 18), Vector2(size.x * 0.5, 53), Vector2(size.x - 20, 18)]), Color("#c4b28f"))
	draw_line(Vector2(20, size.y - 18), Vector2(size.x * 0.5, 48), Color("#9d896b"), 1.5)
	draw_line(Vector2(size.x - 20, size.y - 18), Vector2(size.x * 0.5, 48), Color("#9d896b"), 1.5)
	draw_rect(Rect2(49, 59, 27, 3), Color("#8a765e"))
	draw_rect(Rect2(49, 65, 38, 2), Color("#9b886c"))


func _draw_shared_photo() -> void:
	_draw_bus_stop()
	draw_rect(Rect2(8, 8, size.x - 16, 5), Color("#d0bfa0", 0.8))
	draw_line(Vector2(13, size.y - 11), Vector2(size.x - 13, size.y - 11), Color("#a58e6d"), 1)


func _draw_cinema_reel() -> void:
	draw_rect(Rect2(12, 16, size.x - 24, 52), Color("#303735"))
	for frame_index in range(3):
		var frame_x := 19.0 + frame_index * 31.0
		draw_rect(Rect2(frame_x, 22, 26, 40), Color("#c9bea6"))
		draw_rect(Rect2(frame_x + 2, 24, 22, 36), Color("#79857b"))
		draw_rect(Rect2(frame_x + 4, 27, 18, 12), Color("#a7ad9f"))
		draw_line(Vector2(frame_x + 4, 55), Vector2(frame_x + 22, 43), Color("#59635c"), 1.2)
		draw_rect(Rect2(frame_x + 4, 42, 18, 12), Color("#4a514b"))
	draw_rect(Rect2(81, 24, 25, 34), Color("#f0e5d1", 0.92))
	draw_colored_polygon(PackedVector2Array([Vector2(81, 24), Vector2(106, 24), Vector2(106, 58), Vector2(81, 58)]), Color("#e9e2d4", 0.8))
	draw_line(Vector2(84, 28), Vector2(102, 54), Color("#a89d89", 0.7), 2)


func _draw_kept_photo() -> void:
	_draw_bus_stop()
	draw_rect(Rect2(9, 9, size.x - 18, size.y - 18), Color("#52615a", 0.12), false, 2)
	draw_circle(Vector2(size.x * 0.5, size.y * 0.5), 18, Color("#d9c9a9", 0.12))


func _draw_river_reflection() -> void:
	draw_rect(Rect2(10, 10, size.x - 20, size.y - 20), Color("#9ba99e"))
	for band in range(5):
		var y := 18.0 + band * 12.0
		draw_line(Vector2(14, y), Vector2(size.x - 14, y + 3.0), Color("#647d78", 0.62), 2.0)
		draw_line(Vector2(20, y + 5.0), Vector2(size.x - 24, y + 8.0), Color("#d4d0b9", 0.48), 1.0)
	draw_line(Vector2(12, 31), Vector2(size.x - 12, 31), Color("#514f45"), 5.0)
	draw_line(Vector2(18, 27), Vector2(18, 47), Color("#655e50"), 3.0)
	draw_line(Vector2(size.x - 18, 27), Vector2(size.x - 18, 47), Color("#655e50"), 3.0)
	draw_line(Vector2(44, 32), Vector2(40, 55), Color("#3d4945", 0.82), 3.0)
	draw_line(Vector2(78, 32), Vector2(84, 55), Color("#3d4945", 0.82), 3.0)
	draw_circle(Vector2(44, 28), 4, Color("#3d4945"))
	draw_circle(Vector2(78, 28), 4, Color("#3d4945"))
	draw_line(Vector2(35, 62), Vector2(52, 62), Color("#e1d5bc", 0.75), 1.5)
	draw_line(Vector2(72, 67), Vector2(91, 67), Color("#e1d5bc", 0.75), 1.5)


func _draw_archive_ending(outcome: String) -> void:
	draw_rect(Rect2(15, 14, size.x - 30, size.y - 28), Color("#b7a98e"))
	draw_rect(Rect2(20, 19, size.x - 40, size.y - 38), Color("#e8dec8"))
	match outcome:
		"shared":
			# Three selected prints are laid out for the public noticeboard.
			for index in range(3):
				var card_position := Vector2(26 + index * 25, 27 + (index % 2) * 7)
				draw_rect(Rect2(card_position, Vector2(42, 48)), Color("#f3ead7"))
				draw_rect(Rect2(card_position + Vector2(4, 4), Vector2(34, 24)), [Color("#8d9b8d"), Color("#9ba99e"), Color("#7d887f")][index])
				draw_line(card_position + Vector2(5, 34), card_position + Vector2(35, 34), Color("#8c7c63", 0.75), 1.2)
				draw_line(card_position + Vector2(5, 39), card_position + Vector2(28, 39), Color("#8c7c63", 0.55), 1.0)
			draw_line(Vector2(24, 77), Vector2(size.x - 24, 77), Color("#a18e6d", 0.7), 1.2)
		"returned":
			# Addressed envelopes distinguish restitution from public display.
			for index in range(3):
				var envelope_position := Vector2(25 + index * 31, 31 + (index % 2) * 5)
				draw_rect(Rect2(envelope_position, Vector2(28, 34)), Color("#f1e5ca"))
				draw_colored_polygon(PackedVector2Array([
					envelope_position,
					envelope_position + Vector2(14, 13),
					envelope_position + Vector2(28, 0)
				]), Color("#c4b28f"))
				draw_line(envelope_position + Vector2(4, 24), envelope_position + Vector2(24, 24), Color("#8a765e", 0.8), 1.0)
				draw_line(envelope_position + Vector2(4, 29), envelope_position + Vector2(19, 29), Color("#9b886c", 0.7), 1.0)
		"preserved":
			# A closed, labelled archive box represents careful custody.
			draw_rect(Rect2(29, 34, 66, 31), Color("#8b7055"))
			draw_rect(Rect2(25, 28, 74, 9), Color("#a98a65"))
			draw_rect(Rect2(51, 40, 22, 16), Color("#e8dcc2"))
			draw_line(Vector2(55, 46), Vector2(69, 46), Color("#77664f", 0.9), 1.2)
			draw_line(Vector2(55, 51), Vector2(66, 51), Color("#77664f", 0.7), 1.0)
