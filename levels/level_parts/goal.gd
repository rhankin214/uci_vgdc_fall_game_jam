extends Node2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		var cur_scene = get_tree().get_current_scene().get_name()
		print(cur_scene)
		if cur_scene == "LevelHell":
			get_tree().change_scene_to_file("res://levels/level_cave.tscn")
		elif cur_scene == "LevelCave":
			get_tree().change_scene_to_file("res://levels/level_mausoleum.tscn")
		elif cur_scene == "LevelHell":
			get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
			$TitleScreen.visible = false
			$WinMenu.visible = true
