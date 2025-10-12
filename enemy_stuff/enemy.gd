extends CharacterBody2D
var sprite:Sprite2D
var framerate:float = 0.1666
@export var num_frames:int = 7
var time_elapsed


@export var walk_speed: float

func _animate():
	if(time_elapsed >= framerate):
		if(sprite.frame_coords.x == num_frames - 1):
			sprite.frame_coords.x = 0;
		else:
			sprite.frame_coords.x += 1;
		time_elapsed = 0;


func _ready() -> void:
	time_elapsed = 0;
	sprite = $Sprite2D;

	
func _process(delta: float) -> void:
	time_elapsed += delta
	_animate();
	
func _enemy_death():
	queue_free()
	print("Dead")
