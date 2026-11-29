extends Control

@onready var texture_rect: TextureRect = $CanvasLayer/ColorRect/TextureRect
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var text_edit: RichTextLabel = $CanvasLayer/ColorRect/TextEdit
@onready var pick_up_prompt: = $"."

var slot_data : SlotData
var object : Node

func _on_y_button_pressed() -> void:
	make_invisible()
	object.queue_free()


func _on_n_button_button_down() -> void:
	make_invisible()

func on_item_pick_up(slot : SlotData, node : Node):
	make_visible()
	slot_data = slot
	object = node
	text_edit.text = "Pick up " + slot_data.item_data.item_name
	texture_rect.texture = slot_data.item_data.icon

func make_visible():
	pick_up_prompt.canvas_layer.visible = true


func make_invisible():
	pick_up_prompt.canvas_layer.visible = false
