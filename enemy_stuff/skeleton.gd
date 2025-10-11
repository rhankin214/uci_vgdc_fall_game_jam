extends CharacterBody2D
var sprite:Sprite2D
var framerate:float = 0.1666
var time_elapsed

var something_below:bool
var something_left:bool
var something_right:bool

@export var walk_speed: float
@export var sprint_speed: float
@export var lunge_speed: float
@export var chase:bool

var player_in_range:bool
var lunging:bool

func _ready() -> void:
	time_elapsed = 0;
	sprite = $Sprite2D;
	something_below = false;
	player_in_range = false;
	lunging = false;

func _physics_process(delta: float) -> void:
	var on_floor = is_on_floor()
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if not is_on_wall():
		if chase:
			if lunging:
				velocity.x = lunge_speed
			else:
				velocity.x = walk_speed
		else:
			if lunging:
				velocity.x = -lunge_speed
		for i in get_slide_collision_count():
			var collided_with = get_slide_collision(i).get_collider()
			if(!collided_with.name.contains("Enemy") && !collided_with.name.contains("Floor")):
				velocity.x = 0
				
	move_and_slide()
	
	if is_on_floor() and not on_floor:
		lunging = false
		_enemy_death()
	
func _process(delta: float) -> void:
	time_elapsed += delta
	if(time_elapsed >= framerate):
		if(sprite.frame_coords.x == 6):
			sprite.frame_coords.x = 0;
		else:
			sprite.frame_coords.x += 1;
		time_elapsed = 0;


func _on_range_body_entered(body):
	if body.name == "Player":
		player_in_range = true;
		$lungeTimer.start()


func _on_lunge_timer_timeout():
	velocity.y = -500
	lunging = true

func _enemy_death():
	velocity.x = velocity.x/-100
	$deathTimer.start()

func _on_death_timer_timeout():
	queue_free()
