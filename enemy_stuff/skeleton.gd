extends "res://enemy_stuff/enemy.gd"

@export var lunge_speed: float
@export var chase:bool

var player_in_range:bool
var lunging:bool
var has_lunged:bool = false

func _ready() -> void:
	time_elapsed = 0;
	sprite = $Sprite2D;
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
	
	if is_on_floor() and not on_floor and has_lunged:
		lunging = false
		if !chase:
			chase = true


func _on_range_body_entered(body):
	if body.name == "Player":
		player_in_range = true;
		$lungeTimer.start()


func _on_lunge_timer_timeout():
	velocity.y = -500
	lunging = true
	has_lunged = true
