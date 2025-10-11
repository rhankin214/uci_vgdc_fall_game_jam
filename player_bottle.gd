extends CharacterBody2D
var pos
var direction
var type = ""
@export var speed = 460

func _ready() -> void:
	global_position = pos
	global_position.y -= 10
	velocity = direction * speed
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()

func _on_timer_timeout() -> void:
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		queue_free()


func _on_area_of_effect_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		if type == "tnt":
			body.hit()
		if type == "slow":
			body.slow()
