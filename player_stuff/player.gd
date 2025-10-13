extends CharacterBody2D
@export var generic_bottle: PackedScene
@export var DEFAULT_SPEED = 500
@export var JUMP_VELOCITY = -750.0
@export var speed_num = 1
@export var tnt_num = 1
@export var kill_height = 10000
signal died

enum State{IDLE, WALK, JUMP, DOWN, ATTACK, THROW, LANDING}
var current_state: State = State.IDLE

var auto_run = false
var direction
var SPEED
var coyote_frames = 6
var coyote = false
var last_floor = false
var acceleration: = 100
var attacking = false
var throwing = false

func _ready() -> void:
	$coyote_timer.wait_time = coyote_frames / 60.0
	SPEED = DEFAULT_SPEED

func kill():
	died.emit()
	visible = false

func _physics_process(delta: float) -> void:
	if (!visible):
		return
	
	if position.y > kill_height:
		kill()
	
	# Add the gravity.
	if current_state == State.JUMP:
		velocity += get_gravity() * delta * 1.1
	else:
		velocity += get_gravity() * delta * 2

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		$Jump_buffer.start()
		

	if (is_on_floor() or coyote) and $Jump_buffer.time_left > 0:
		velocity.y = JUMP_VELOCITY
		current_state = State.JUMP
		$Jump_buffer.stop()
		
	if not auto_run:
		direction = Input.get_axis("move_left", "move_right")
	else:
		direction = 1 * sign(transform.x.x)
		
	if direction:
		velocity.x = move_toward(velocity.x, SPEED * direction, acceleration)
	else:
		velocity.x = move_toward(velocity.x, 0, acceleration)

	update_states()
	update_animations()
	move_and_slide()
	
	if !is_on_floor() and last_floor:
		coyote = true	
		$coyote_timer.start()
	
	last_floor = is_on_floor()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("bottle_throw"):
		if tnt_num > 0:
			$AudioPlayers/Whoosh.play()
			tnt_num -= 1
			throwing = true
			current_state = State.THROW
			throw()
			await $AnimationPlayer.animation_finished
			throwing = false
	
	if Input.is_action_just_pressed("attack"):
		attacking = true
		$AudioPlayers/SwordSwing.play()
		current_state = State.ATTACK
		await $AnimationPlayer.animation_finished
		attacking = false
	
	if Input.is_action_just_pressed("auto_run"):
		auto_run = !auto_run
	
	if Input.is_action_just_pressed("speed_boost"):
		if speed_num > 0:
			$Speed_particles.emitting = true
			$Speed_particles2.emitting = true
			speed_num -= 1
			SPEED *= 1.5
			$speed_timer.start()
		
func throw():
	var Projectile = generic_bottle.instantiate()
	Projectile.pos = global_position
	Projectile.pos.y -= 50
	Projectile.pos.x += 50 * sign(transform.x.x)
	Projectile.player_speed = velocity.x
	Projectile.direction = Vector2(1 * sign(transform.x.x), -1)
	get_parent().add_child(Projectile)
	

func update_states():
	match current_state:
		State.IDLE when velocity.x != 0:
			current_state = State.WALK
		
		State.WALK:
			if velocity.x == 0:
				current_state = State.IDLE
			if not is_on_floor() and velocity.y > 0:
				current_state = State.DOWN
		
		State.JUMP when velocity.y > 0:
			current_state = State.DOWN
		
		State.DOWN when is_on_floor():
			if velocity.x == 0:
				current_state = State.LANDING
			else:
				current_state = State.WALK
		
		State.ATTACK when attacking == false:
			if not is_on_floor() and velocity.y > 0:
				current_state = State.DOWN
			else:
				if velocity.x == 0:
					current_state = State.IDLE
				else:
					current_state = State.WALK
		State.LANDING:
			await $AnimationPlayer.animation_finished
			if velocity.x == 0:
				current_state = State.IDLE
			else:
				current_state = State.WALK
		
		State.THROW when throwing == false:
			if not is_on_floor() and velocity.y > 0:
				current_state = State.DOWN
			else:
				if velocity.x == 0:
					current_state = State.IDLE
				else:
					current_state = State.WALK

func update_animations():
	if velocity.x != 0:
		transform.x.x = sign(velocity.x) * abs(transform.x.x)
	
	match current_state:
		State.IDLE: $AnimationPlayer.play("Idle")
		State.WALK: $AnimationPlayer.play("Walk")
		State.JUMP: $AnimationPlayer.play("Jump")
		State.DOWN: $AnimationPlayer.play("Fall")
		State.ATTACK: $AnimationPlayer.play("attack")
		State.THROW: $AnimationPlayer.play("throw")
		State.LANDING: $AnimationPlayer.play("Landing")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if "Enemy" in body.name:
		body._enemy_death()

func _on_speed_timer_timeout() -> void:
	SPEED = DEFAULT_SPEED
	$Speed_particles.emitting = false
	$Speed_particles2.emitting =false


func _on_coyote_timer_timeout() -> void:
	coyote = false

func _on_collision_body_entered(body: Node2D) -> void:
	print(body.name)
	if body.name.begins_with("Enemy"):
		kill()
