extends CharacterBody2D
var sprite:AnimatedSprite2D
var framerate:float = 0.1666
@export var num_frames:int = 7
var time_elapsed

@export var walk_speed: float

func _ready() -> void:
	time_elapsed = 0;
	sprite = $AnimatedSprite2D;
	sprite.play()

func _process(delta: float) -> void:
	time_elapsed += delta

func _enemy_death():
	queue_free()
