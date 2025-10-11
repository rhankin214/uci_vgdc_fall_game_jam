extends CharacterBody2D
@export var generic_bottle: PackedScene
@export var DEFAULT_SPEED = 400.0
@export var JUMP_VELOCITY = -400.0
@export var speed_num = 1
@export var tnt_num = 1

var auto_run = false
var direction
var SPEED

func _ready() -> void:
	SPEED = DEFAULT_SPEED
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if not auto_run:
		direction = Input.get_axis("move_left", "move_right")
	else:
		direction = 1
		
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if velocity.x != 0:
		transform.x.x = sign(velocity.x) * abs(transform.x.x)
		
	move_and_slide()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("bottle_throw"):
		if tnt_num > 0:
			tnt_num -= 1
			$AnimationPlayer.play("throw")
			throw()
	
	if Input.is_action_just_pressed("attack"):
		$AnimationPlayer.play("attack")
	
	if Input.is_action_just_pressed("auto_run"):
		auto_run = !auto_run
	
	if Input.is_action_just_pressed("speed_boost"):
		if speed_num > 0:
			speed_num -= 1
			SPEED *= 1.8
			$speed_timer.start()
		

func throw():
	var Projectile = generic_bottle.instantiate()
	Projectile.pos = global_position
	Projectile.player_speed = velocity.x
	Projectile.direction = Vector2(1 * sign(transform.x.x), -1)
	get_parent().add_child(Projectile)

func _on_area_2d_body_entered(body: Node2D) -> void:
	body.hit()


func _on_speed_timer_timeout() -> void:
	SPEED = DEFAULT_SPEED
