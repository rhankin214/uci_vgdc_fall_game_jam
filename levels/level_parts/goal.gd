extends Node2D
@export var destination: String = "res://levels/level_hell.tscn"

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		get_tree().change_scene_to_file(destination)
