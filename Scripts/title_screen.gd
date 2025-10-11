extends Control

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
	pass # Replace with function body.

func _on_quit_button_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.

func _on_controls_button_pressed() -> void:
	$TitleScreen/ControlMenu.visible = true
	pass # Replace with function body.

func _on_button_pressed() -> void:
	$TitleScreen/ControlMenu.visible = false
	pass # Replace with function body.

func _on_retry_button_pressed() -> void:
	# Reload the stage
	pass # Replace with function body.

func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.
