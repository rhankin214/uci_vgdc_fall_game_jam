extends Node2D
@export var animation_player : AnimationPlayer
@export var autoplay : bool = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next") and not animation_player.is_playing():
		animation_player.play()

func pause():
	if autoplay == false:
		animation_player.pause()

func change_scene():
	get_tree().change_scene_to_file("res://levels/level_hell.tscn")
	pass
