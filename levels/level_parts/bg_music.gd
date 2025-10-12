extends Node

@export var level_no: int

@onready var introPlayer: AudioStreamPlayer = $IntroPlayer
@onready var cave: AudioStreamPlayer = $CaveMusic
@onready var hell: AudioStreamPlayer = $HellMusic
@onready var maus: AudioStreamPlayer = $MausoleumMusic

func _ready() -> void:
	print("TEST")
	$IntroPlayer.play()

func _on_intro_player_finished() -> void:
	match (level_no):
		0:
			hell.play()
		1:
			cave.play()
		2:
			maus.play()
		_:
			hell.play()

func _on_cave_music_finished() -> void:
	cave.play()

func _on_hell_music_finished() -> void:
	hell.play()

func _on_mausoleum_music_finished() -> void:
	maus.play()
