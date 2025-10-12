extends "res://enemy_stuff/enemy.gd"
@export var enemy_projectile: PackedScene

@export var random_time: Array[float] = [1.0, 2.0]
enum ThrowTypes { arc, boomerang, wave }
@export var throw_type: ThrowTypes
@export var projectileHSpeed:float = 500
@export var projectileVSpeed:float = 500

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		pass
		#velocity += get_gravity() * delta
	if not is_on_wall():
		pass
		#velocity.x = walk_speed
	#for i in get_slide_collision_count(): # this code detects player collision, could trigger game over screen
		#var collided_with:Node2D = get_slide_collision(i).get_collider()
		#if(collided_with.is_in_group("player")): #
			#print("damage dealt")
	move_and_slide()


func _on_throw_timer_timeout():
	$throwTimer.wait_time = randf_range(random_time[0], random_time[1])
	var Projectile = enemy_projectile.instantiate()
	Projectile.pos = global_position
	Projectile.horizontalSpeed = projectileHSpeed
	Projectile.verticalSpeed = projectileVSpeed
	Projectile.direction = -1#Vector2(1 * sign(transform.x.x), -1)
	Projectile.throw_type = throw_type # 1 is Arc, 2 is Boomerang, 3 is Wave
	get_parent().add_child(Projectile)
