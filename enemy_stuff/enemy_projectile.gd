extends CharacterBody2D

var pos = Vector2(0, 0)
var direction
var throw_type = 2
@export var horizontalSpeed = 200
@export var verticalSpeed = -600
var time:float = 0
var on_screen:bool = 1

func _ready() -> void:
	global_position = pos
	global_position.y -= 10
	#velocity = direction * speed
	if throw_type == 0:
		velocity.x = 1 * horizontalSpeed
		velocity.y = 1 * verticalSpeed
	elif throw_type == 2:
		velocity.x = horizontalSpeed
		velocity.y = 0
	elif throw_type == 1:
		velocity.x = 1 * horizontalSpeed
func _physics_process(delta: float) -> void:
	time += delta
	if not is_on_floor() and throw_type == 0:
		velocity += get_gravity() * delta
	if throw_type == 2:
		velocity.y += (cos(time * 5)) * -30
	if throw_type == 1:
		velocity.x += 5
	move_and_slide()


func _on_visible_on_screen_notifier_2d_screen_exited():
	$despawnTimer.start()
	on_screen = 0

func _on_visible_on_screen_notifier_2d_screen_entered():
	on_screen = 1

func _on_despawn_timer_timeout():
	if !on_screen:
		queue_free()
