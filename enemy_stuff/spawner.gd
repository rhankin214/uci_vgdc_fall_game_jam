extends Node2D

var num_active:int 
@export var limit: int
@export var spawn_rate:float = 0.2
var time_elapsed = 0.2
@export var spawn_target: String
@export var radius_to_spawn: bool = false
var radius_entered:bool = false

func _ready():
	time_elapsed = 0;
	num_active = 0;
	radius_entered = false

func _process(delta: float) -> void:
	if (not radius_to_spawn) or (radius_to_spawn and radius_entered):
		time_elapsed += delta;
		if(time_elapsed > spawn_rate):
			if(num_active < limit):
				time_elapsed = 0;
				var enemy_file = load(spawn_target);
				var to_spawn:Node2D = enemy_file.instantiate();
				
				to_spawn.name = "Enemy" + var_to_str(num_active)
				num_active += 1;
				get_tree().root.add_child(to_spawn);
				to_spawn.global_position.x = global_position.x;
				to_spawn.global_position.y = global_position.y;


func _on_area_2d_body_entered(body):
	if body.name == "Player":
		radius_entered = true
