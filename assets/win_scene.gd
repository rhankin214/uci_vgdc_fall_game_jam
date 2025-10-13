extends Control


func _on_button_pressed() -> void:
	load("res://Scenes/title_screen.tscn")
	queue_free()
