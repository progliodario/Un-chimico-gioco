extends Node2D

const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

## Station timetable illustration; its marginal note follows the discovered clue.
var clue_found := false
var minute_phase := 0.0
var redraw_elapsed := 0.0


func set_clue_found(value: bool) -> void:
	clue_found = value
	if DisplayServer.get_name() != "headless":
		queue_redraw()


func _process(delta: float) -> void:
	minute_phase = fposmod(minute_phase + delta, TAU)
	redraw_elapsed += delta
	if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
		redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
		if DisplayServer.get_name() != "headless":
			queue_redraw()


func _draw() -> void:
	if DisplayServer.get_name() == "headless":
		return

	# A worn wooden frame, glass and paper timetable.
	draw_rect(Rect2(-67, -44, 134, 88), Color("#493f35"))
	draw_rect(Rect2(-62, -39, 124, 78), Color("#d4c9ac"))
	draw_rect(Rect2(-58, -35, 116, 70), Color("#eee3c9"))
	draw_rect(Rect2(-58, -35, 116, 13), Color("#59665b"))
	draw_string(ThemeDB.fallback_font, Vector2(-51, -25), "PARTENZE", HORIZONTAL_ALIGNMENT_LEFT, -1, 8, Color("#f0e7d5"))
	draw_string(ThemeDB.fallback_font, Vector2(-50, -11), "18:10   CORRIERA", HORIZONTAL_ALIGNMENT_LEFT, -1, 8, Color("#343b35"))
	draw_line(Vector2(-52, -5), Vector2(52, -5), Color("#a49a82"), 0.8)
	draw_string(ThemeDB.fallback_font, Vector2(-50, 7), "19:05   CAPOLUOGO", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#55574e"))
	draw_line(Vector2(-52, 13), Vector2(52, 13), Color("#a49a82"), 0.8)
	draw_string(ThemeDB.fallback_font, Vector2(-50, 25), "20:20   ULTIMA CORSA", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#55574e"))

	# The disputed row remains officially active; the pencil mark is a separate voice.
	var pulse := 0.55 + 0.12 * sin(minute_phase * 1.4)
	draw_rect(Rect2(-55, -17, 110, 11), Color("#c7b98f", 0.22 + pulse * 0.12))
	draw_line(Vector2(-53, -15), Vector2(53, -15), Color("#9c795d", 0.55), 0.7)
	if clue_found:
		draw_line(Vector2(15, -12), Vector2(53, -7), Color("#8d5548", 0.9), 1.5)
		draw_line(Vector2(19, -7), Vector2(49, -14), Color("#8d5548", 0.82), 1.0)
		draw_string(ThemeDB.fallback_font, Vector2(-47, 36), "NON E' PARTITA", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#8b5145"))
	else:
		draw_string(ThemeDB.fallback_font, Vector2(-47, 36), "ORARI UFFICIALI", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#797466"))
