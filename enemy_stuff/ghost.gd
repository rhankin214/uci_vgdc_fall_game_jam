extends "res://enemy_stuff/enemy.gd"

var player_pos:Vector2
var swooping:bool
var distance_to_swoop:Vector2
var swoop_acceleration:float
@export var swoop_velocity: Vector2
var swoop_duration: float
var starting_height: float
var cool_down: float = 1
var cool_down_timer: float

func _ready():
	time_elapsed = 0
	cool_down_timer = cool_down
	sprite = $Sprite2D

func _process(delta: float) -> void:
	if(not swooping):
		cool_down_timer += delta
		player_pos = get_tree().get_nodes_in_group("player")[0].position
		position.x += walk_speed * delta
		if(abs(player_pos.x - position.x) <= 200 && (player_pos.y > position.y) && cool_down_timer >= cool_down):
			starting_height = position.y
			swooping = true;
			distance_to_swoop.y = player_pos.y - position.y # positive value
			distance_to_swoop.x = player_pos.x - position.x 
			
			swoop_duration = abs(distance_to_swoop.x/swoop_velocity.x)
			swoop_velocity.y = distance_to_swoop.y*2/swoop_duration
			swoop_acceleration = -abs(2 * distance_to_swoop.y/swoop_duration*swoop_duration)
			
		if((player_pos.x - position.x) * walk_speed < 0):
			walk_speed *= -1
			swoop_velocity.x *= -1
	else:
		position.x += swoop_velocity.x * delta
		position.y += swoop_velocity.y * delta
		swoop_velocity.y += swoop_acceleration * delta
		if(position.y <= starting_height):
			position.y = starting_height
			cool_down_timer = 0
			swooping = false
		if(position.y > player_pos.y + 600):
			swoop_velocity.y *= -1
	time_elapsed += delta
	_animate();
