extends "res://enemy_stuff/enemy.gd"

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if not is_on_wall():
		velocity.x = walk_speed
	#for i in get_slide_collision_count(): # this code detects player collision, could trigger game over screen
		#var collided_with:Node2D = get_slide_collision(i).get_collider()
		#if(collided_with.is_in_group("player")): #
			#print("damage dealt")
	move_and_slide()
