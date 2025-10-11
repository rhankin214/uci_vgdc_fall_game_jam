extends CharacterBody2D
var sprite:Sprite2D
var framerate:float = 0.1666
var time_elapsed

var something_below:bool
var something_left:bool
var something_right:bool

@export var walk_speed: float

func _ready() -> void:
	time_elapsed = 0;
	sprite = $Sprite2D;
	something_below = false;

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if not is_on_wall():
		velocity.x = walk_speed
		for i in get_slide_collision_count():
			var collided_with = get_slide_collision(i).get_collider()
			print(collided_with.name);
			if(!collided_with.name.contains("Enemy") && !collided_with.name.contains("Floor")):
				velocity.x = 0
			
	move_and_slide()
	
func _process(delta: float) -> void:
	time_elapsed += delta
	if(time_elapsed >= framerate):
		if(sprite.frame_coords.x == 6):
			sprite.frame_coords.x = 0;
		else:
			sprite.frame_coords.x += 1;
		time_elapsed = 0;
