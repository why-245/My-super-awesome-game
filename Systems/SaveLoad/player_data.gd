extends Node

const KEY_PLAYER_POS : String = "player_pos"
const KEY_TEST_GUN_AMMO_COUNT : String = "test_gun_ammo_count"

@export var test_gun_ammo_count : int = 6
@export var player_pos : Vector3
@export var player_rotation : Vector3
@export var player_inventory : InventoryData = InventoryData.new()
@export var player_note_inventory : NoteInventory = NoteInventory.new()

var save_path_binary : String = "SaveGame/save_file.save"

func _ready() -> void:
	player_inventory.slot_datas.size()

func save_player_data_binary() -> void:
	var save_data : Dictionary = {
		KEY_PLAYER_POS : player_pos,
		KEY_TEST_GUN_AMMO_COUNT : test_gun_ammo_count
		}
		
	var error : Error = SaveLoad.store_binary_file(save_data, save_path_binary, true)
	if error != OK:
		push_error("Save not work :(((((((((", " " ,error_string(error))
	else:
		print("Save work :3")

func load_player_data_binary():
	var save_data : Dictionary = {}
	var error : Error = SaveLoad.open_binary_file(save_path_binary, save_data)
	if error != OK:
		push_error("Load Save not work :(((((((((", " " ,error_string(error))
		return
		
	error = verify_save_data_binary(save_data)
	if error != OK:
		push_error("Invalid file structure")
		return
		
	test_gun_ammo_count = save_data[KEY_TEST_GUN_AMMO_COUNT]
	player_pos = save_data[KEY_PLAYER_POS]

func verify_save_data_binary(save_data : Dictionary):
	if not save_data.has(KEY_PLAYER_POS):
		return ERR_DOES_NOT_EXIST
	if not save_data.has(KEY_TEST_GUN_AMMO_COUNT):
		return ERR_DOES_NOT_EXIST
	return OK
