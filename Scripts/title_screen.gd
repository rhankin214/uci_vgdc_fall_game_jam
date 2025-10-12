extends Control

func _on_start_button_pressed() -> void:
	$TitleScreen.visible = false
	get_tree().change_scene_to_file("res://levels/level_hell.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_controls_button_pressed() -> void:
	$ControlMenu.visible = true

func _on_button_pressed() -> void:
	$ControlMenu.visible = false
	$InformationMenu.visible = false

func _on_main_menu_button_pressed() -> void:
	$DeathMenu.visible = false
	$PauseMenu.visible = false
	$TitleScreen.visible = true
	get_tree().paused = false

func _on_retry_button_pressed() -> void:
	$DeathMenu.visible = false
	$PauseMenu.visible = false
	$TitleScreen.visible = false
	get_tree().reload_current_scene()

func _on_information_pressed() -> void:
	$InformationMenu.visible = true
