extends Node2D

@export var level_length: float # the highest x value we expect the player to go to
@export var sprites: Array[CompressedTexture2D] # sprites for each layer
@export var max_offsets: Array[float] # how far each sprite can move without looking weird
var player: CharacterBody2D # player

var layers: Array[Sprite2D]

# parallax gaming
func _ready() -> void:
	for i in range(sprites.size()):
		# add a layer for each sprite you set
		var layer = Sprite2D.new()
		add_child(layer)
		move_child(layer, 0)
		layers.push_back(layer)
		layers[i].texture = sprites[i]
	player = get_tree().get_nodes_in_group("player")[0];


func _process(_delta: float) -> void:
	# background follows the player
	position.x = player.position.x
	position.y = player.position.y - 200
	# adjust parallax based on player position
	for i in range(layers.size()):
		# sorry for the math. this makes the layers look good i promise
		var level_progress = player.position.x / level_length
		var current_offset = max_offsets[i] * (level_progress) * 2 - max_offsets[i]
		layers[i].position.x = -1 * clamp(current_offset, -1 * max_offsets[i], max_offsets[i])
