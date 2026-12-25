extends SceneTree

func _initialize() -> void:
	call_deferred("_run_photo_sequence_test")


func _run_photo_sequence_test() -> void:
	var packed_scene: PackedScene = load("res://scenes/main.tscn")
	var world = packed_scene.instantiate()
	root.add_child(world)
	await process_frame

	if int(world.get("photo_stage")) != 0:
		push_error("La sequenza fotografica non parte dallo stato iniziale.")
		quit(1)
		return

	world.call("_toggle_notebook")
	if not bool(world.get("notebook_panel").visible):
		push_error("Il taccuino non si apre.")
		quit(1)
		return

	for expected_stage in range(1, 4):
		world.call("_advance_photo_process")
		if int(world.get("photo_stage")) != expected_stage:
			push_error("Avanzamento fotografico errato: atteso %d." % expected_stage)
			quit(1)
			return

	var saved_notes: Array = world.get("notes")
	var journal: Label = world.get("notebook_label")
	if not journal.text.contains("corriera"):
		push_error("L'indizio non è visibile nel taccuino.")
		quit(1)
		return
	if saved_notes.size() != 1 or not str(saved_notes[0]).contains("corriera"):
		push_error("L'indizio narrativo non è stato registrato una sola volta.")
		quit(1)
		return

	world.call("_advance_photo_process")
	var notes_after_repeat: Array = world.get("notes")
	if notes_after_repeat.size() != 1:
		push_error("La ripetizione dell'osservazione ha duplicato l'indizio.")
		quit(1)
		return

	var progress := ConfigFile.new()
	if progress.load("user://world_progress.cfg") != OK:
		push_error("Il progresso non è stato salvato.")
		quit(1)
		return
	if int(progress.get_value("world", "photo_stage", -1)) != 3:
		push_error("Lo stato della fotografia non è persistito.")
		quit(1)
		return

	print("Photo sequence test passed: 3 stages, persistent clue, no duplicate note.")
	quit(0)
