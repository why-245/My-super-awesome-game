extends Node3D
class_name World

@onready var player: Player = $Player

func _ready() -> void:
	#PlayerData.load_player_data_binary()
	player.global_position = PlayerData.player_pos
	#player.global_rotation = PlayerData.player_rotation
