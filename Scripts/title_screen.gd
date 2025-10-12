extends Control

func _on_start_button_pressed() -> void:
	$TitleScreen.visible = false
	get_tree().change_scene_to_file("res://levels/level_hell.tscn")
	pass # Replace with function body.

func _on_quit_button_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.

func _on_controls_button_pressed() -> void:
	$ControlMenu.visible = true
	pass # Replace with function body.

func _on_button_pressed() -> void:
	$ControlMenu.visible = false
	$InformationMenu.visible = false
	pass # Replace with function body.

func _on_main_menu_button_pressed() -> void:
	$DeathMenu.visible = false
	$PauseMenu.visible = false
	$TitleScreen.visible = true
	pass # Replace with function body.

func _on_retry_button_pressed() -> void:
	$DeathMenu.visible = false
	$PauseMenu.visible = false
	$TitleScreen.visible = false
	get_tree().change_scene_to_file("res://player_test.tscn")
	pass # Replace with function body.

func _on_information_pressed() -> void:
	$InformationMenu.visible = true
	pass # Replace with function body.
