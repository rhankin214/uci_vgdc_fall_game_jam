extends Control

func _on_main_menu_button_pressed() -> void:
	print("Menu")
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")

func _on_retry_button_pressed() -> void:
	print("Retry")
	get_tree().paused = false
	get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	if (Input.is_action_just_pressed("pause")):
		var menu = get_tree().current_scene.get_node("Control/PauseMenu")
		if menu.visible == true:
			menu.visible = false
			get_tree().paused = false
		else:
			get_tree().paused = true
			menu.visible = true

func _on_player_died() -> void:
	for enemy in get_tree().root.get_children():
		if (enemy.name.begins_with("Enemy")):
			enemy.queue_free()
	get_tree().paused = true
	$DeathMenu.visible = true
