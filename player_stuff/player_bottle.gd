extends CharacterBody2D
@export var explosion: PackedScene

var pos
var direction
var player_speed = 0
@export var speed = 500

func _ready() -> void:
	global_position = pos
	global_position.y -= 10
	velocity = direction * speed
	velocity.x += player_speed
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	self.rotation = velocity.angle()
	move_and_slide()

func _on_timer_timeout() -> void:
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		set_physics_process(false)
		$Sprite2D.hide()
		$AudioShatter.play()
		$area_of_effect/CollisionShape2D.set_deferred("disabled", false)
		$"AOE Timer".start()
		$bottle_explosion.emitting = true


func _on_area_of_effect_body_entered(body: Node2D) -> void:
	print(body.name)
	if body.name.begins_with("Enemy"):
		print("hit")
		body._enemy_death()


func _on_aoe_timer_timeout() -> void:
	queue_free()
