extends "res://enemy_stuff/enemy.gd"

@export var lunge_speed: float
@export var chase:bool

var player

var player_in_range:bool
var lunging:bool
var has_lunged:bool = false
var lungeDir:int = -1
var jump_cooldown:bool = false

func _ready() -> void:
	time_elapsed = 0;
	sprite = $AnimatedSprite2D;
	sprite.play()
	player_in_range = false;
	lunging = false;
	player = get_tree().current_scene.get_node("Player")
	print(player)

func _physics_process(delta: float) -> void:
	var on_floor = is_on_floor()
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if not is_on_wall():
		if chase:
			if lunging:
				velocity.x = -lunge_speed * lungeDir
			else:
				if is_on_floor():
					velocity.x = walk_speed * -lungeDir
			
			if (not $RightDownRaycast.is_colliding() or not $LeftDownRaycast.is_colliding()) and is_on_floor() and not jump_cooldown:
				velocity.y = -500
				velocity.x = lunge_speed * 1.5 * -lungeDir
				jump_cooldown = true
				$jumpCooldownTimer.start()
				
			if ($RightRaycast.is_colliding() or $LeftRaycast.is_colliding()) and is_on_floor() and not jump_cooldown:
				velocity.y = -800
				velocity.x = lunge_speed * 0.5 * -lungeDir
				jump_cooldown = true
				$jumpCooldownTimer.start()
			
			if player.position.x < position.x:
				lungeDir = 1
			else:
				lungeDir = -1
		else:
			if lunging:
				velocity.x = -lunge_speed * lungeDir
		for i in get_slide_collision_count():
			var collided_with = get_slide_collision(i).get_collider()
			if(!collided_with.name.contains("Enemy") && !collided_with.name.contains("Floor")):
				pass#velocity.x = 0
				
	
	move_and_slide()
	
	if is_on_floor() and not on_floor and has_lunged:
		lunging = false
		if !chase:
			chase = true

func _on_lunge_timer_timeout():
	velocity.y = -300
	lunging = true
	has_lunged = true


func _on_range_right_body_entered(body):
	if body.name == "Player" and is_on_floor():
		#lungeDir = -1
		player_in_range = true;
		$lungeTimer.start()


func _on_range_left_body_entered(body):
	if body.name == "Player" and is_on_floor():
		#lungeDir = 1
		player_in_range = true
		$lungeTimer.start()


func _on_jump_cooldown_timer_timeout():
	jump_cooldown = false
