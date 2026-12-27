extends Control

@onready var canvas_layer: CanvasLayer = $CanvasLayer

@export var inv_ui : InventoryUI
@export var note_ui : CanvasLayer
@export var note_viewer : Control

var current_menu

func _ready() -> void:
	_close_ui()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Inventory"):
		if canvas_layer.visible and !note_viewer.get_child(0).visible:
			_close_ui()
			get_tree().paused = false
		elif !note_viewer.get_child(0).visible:
			_open_ui()
			get_tree().paused = true

func _close_ui() -> void:
	self.visible = false
	canvas_layer.visible = false
	inv_ui.close_inventory()
	note_ui.visible = false

func _open_ui() -> void:
	canvas_layer.visible = true
	inv_ui.open_inventory()
	current_menu = inv_ui

func _on_inventory_pressed() -> void:
	_update_menu(current_menu, inv_ui)
	current_menu = inv_ui

func _on_notes_pressed() -> void:
	_update_menu(current_menu, note_ui)
	current_menu = note_ui

func _update_menu(cur_menu, new_menu) -> void:
	if cur_menu == new_menu:
		return
	new_menu.visible = true
	cur_menu.visible = false
