extends Node3D
class_name World

@onready var player: Player = $Player

func _ready() -> void:
	PlayerData.save_player_data_binary()
	player.global_position = PlayerData.player_pos
	player.inventory_data = PlayerData.player_inventory
	player.note_inventory = PlayerData.player_note_inventory
	
	print(player.note_inventory.note_datas)
	#player.global_rotation = PlayerData.player_rotation
