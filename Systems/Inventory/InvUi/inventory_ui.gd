extends CanvasLayer
class_name InventoryUI

@onready var inventory_grid: Control = $InventoryGrid

var equipped_slot : int = -1
var item_position : int = 0

func _physics_process(_delta: float) -> void:
	for slot : InventorySlot in inventory_grid.get_children():
		if slot.slot_filled == true and slot.position_id == 0 and visible == true:
			slot.get_node("SubViewportContainer/SubViewport/AnimationPlayer").play("rotate_item")
		if slot.position_id != 0 or visible == false:
			slot.get_node("SubViewportContainer/SubViewport/AnimationPlayer").pause()


func _unhandled_input(_event : InputEvent) -> void:
	if Input.is_action_just_pressed("ui_right") and item_position < inventory_grid.get_child_count() -1 and visible:
		_update_inventory_position(1)
		
	if Input.is_action_just_pressed('ui_left') and item_position > 0 and visible:
		_update_inventory_position(-1)

func _process(_delta: float) -> void:
		if Input.is_action_just_pressed("inventory"):
			if visible == true:
				close_inventory()
				get_tree().paused = false
			else:
				open_inventory()
				get_tree().paused = true

func _update_inventory_position(value: int) -> void:
	item_position += value
	for inv_slot: InventorySlot in inventory_grid.get_children():
		inv_slot.set_id(value)

func reset_inventory_position():
	for inv_slot: InventorySlot in inventory_grid.get_children():
		inv_slot.set_id(-item_position)
	item_position = 0

func open_inventory():
	visible = true
	_inv_item_animation()

func close_inventory():
	visible = false
	reset_inventory_position()

func _inv_item_animation():
	var current_slot : InventorySlot = inventory_grid.get_child(0)
	if visible:
		for slot : InventorySlot in inventory_grid.get_children():
			if slot.position_id == 0:
				current_slot = slot
				slot.get_node("SubViewportContainer/SubViewport/AnimationPlayer").play("rotate_item")
			else:
				slot.get_node("SubViewportContainer/SubViewport/AnimationPlayer").pause()
	else:
		current_slot.get_node("SubViewportContainer/SubViewport/AnimationPlayer").pause()
