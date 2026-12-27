extends Node
class_name InteractionComponent 

@export var key : ItemData

signal interacted()

var current_index : int
var inventory : InventoryData

func inventory_check(inventory_data : InventoryData) -> bool:
	var index = 0
	inventory = inventory_data
	for slot : SlotData in inventory_data.slot_datas:
		if slot and slot.item_data.item_name == key.item_name:
			current_index = index
			return true
		index += 1
	return false

func interact() -> void:
	interacted.emit()
	inventory.use_slot_data(current_index, 1)
