extends CharacterBody2D
var pos
var direction
var speed = 300

func _ready() -> void:
	global_position = pos
	velocity = direction * speed
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()

func _on_timer_timeout() -> void:
	queue_free()
