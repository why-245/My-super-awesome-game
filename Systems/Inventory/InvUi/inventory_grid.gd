extends Node

@onready var player: Player = $"../../../.."
@onready var inventory_controller: InventoryController = $"../.."

@export var inventory_slot_prefab : PackedScene = preload("res://Systems/Inventory/InvUi/inventory_slot.tscn")

func set_inventory_data(inventory_data : InventoryData) -> void:
	add_slots_to_inventory(inventory_data)
	inventory_data.inventory_updated.connect(add_slots_to_inventory) 

func add_slots_to_inventory(inventory_data : InventoryData) -> void:
	var i : int = 0
	var slot_ids : Array = []
	for slot : InventorySlot in get_children():
		slot_ids.append(slot.position_id)
		slot.queue_free()
		
	for slot_data in inventory_data.slot_datas:
		var slot = inventory_slot_prefab.instantiate() as InventorySlot
		add_child(slot)
		slot.get_node("SubViewportContainer/SubViewport/Camera3D").position += Vector3(3*i,0,0)
		slot.get_node("SubViewportContainer/SubViewport/MeshInstance3D").position += Vector3(3*i,0,0)
		slot.inventory_slot_id = -i
		slot.position_id = slot_ids[i] if i < slot_ids.size() else -i
		var offset = Vector2(75, 50)
		i += 1
		
		match slot.position_id:
			
			0: 
				slot.position = (Vector2(540, 380) - offset) 
				slot.scale = Vector2.ONE * 1.7
				slot.visible = true
				slot.disabled = false
				
			1: 
				slot.position = (Vector2(240, 460) - offset) 
				slot.scale = Vector2.ONE * 1.2
				slot.visible = true
				slot.disabled = true
			2: 
				slot.position = (Vector2(0, 440) - offset) 
				slot.scale = Vector2.ONE * 1.2
				slot.visible = false
				slot.disabled = true
			3: 
				slot.position = (Vector2(0, 440) - offset) 
				slot.scale = Vector2.ONE * 1.2
				slot.visible = false 
				slot.disabled = true
				
			-1: 
				slot.position = (Vector2(940, 460) - offset) 
				slot.scale = Vector2.ONE * 1.2
				slot.visible = true
				slot.disabled = true
				
			-2: 
				slot.position = (Vector2(1240, 420) - offset) 
				slot.scale = Vector2.ONE * 1.2
				slot.visible = false
				slot.disabled = true
				
			-3: 
				slot.position = (Vector2(1240, 420) - offset) 
				slot.scale = Vector2.ONE * 1.2
				slot.visible = false 
				slot.disabled = true
				
			_: 
				slot.visible = false
				slot.disabled = true
		
		slot.SlotClicked.connect(inventory_data.on_slot_clicked)
		slot.SlotClicked.connect(inventory_controller.on_inventory_interact)
		if slot_data != null:
			slot.set_slot_data(slot_data)
