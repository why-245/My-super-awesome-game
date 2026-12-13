extends Button
class_name InventorySlot

signal SlotClicked(index : int)

const max_stack_size = 20

@export var icon_slot : TextureRect
@export var item_mesh : MeshInstance3D

@onready var item_count: Label = $ItemCount
@onready var equipped_item: Panel = $EquippedItem

var position_id : int = 0
var inventory_slot_id = -1
var slot_filled: bool = false

func set_slot_data(slot_data : SlotData) -> void:
	if slot_data.item_data == null:
		return
	var item_data = slot_data.item_data
	icon_slot.texture = item_data.icon
	item_mesh.mesh = item_data.item_mesh
	slot_filled = true
	
	if slot_data.quantity > 1:
		item_count.text = str(slot_data.quantity)
		item_count.show()

func set_id(pos: int) -> void:
	position_id += pos
	var offset = Vector2(75, 50)
	match position_id:
		0: _configure(Vector2(540, 380) - offset, Vector2.ONE * 1.7, true, false)
		1: _configure(Vector2(240, 460) - offset, Vector2.ONE * 1.2, true, true)
		2: _configure(Vector2(40, 440) - offset, Vector2.ONE * 0.8, true, true)
		3: _configure(Vector2(-160, 440) - offset, Vector2.ONE * 0.8, false, true) 
		-1: _configure(Vector2(940, 460) - offset, Vector2.ONE * 1.2, true, true)
		-2: _configure(Vector2(1240, 440) - offset, Vector2.ONE * 0.8, true, true)
		-3: _configure(Vector2(1440, 440) - offset, Vector2.ONE * 0.8, false, true) 
		_: _configure(position, scale, false, true)

func _configure(new_position: Vector2, new_scale: Vector2, vis : bool, dis : bool) -> void:
	var tween: Tween = create_tween().set_parallel()
	tween.tween_property(self, "position", new_position, 0.3)
	tween.tween_property(self, "scale", new_scale, 0.3)
	if not vis:
		await tween.finished
	visible = vis
	disabled = dis
	

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not disabled:
		SlotClicked.emit(get_index())
