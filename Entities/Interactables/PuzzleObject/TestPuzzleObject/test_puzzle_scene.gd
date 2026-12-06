extends Node3D

@export var slot_data : SlotData

@onready var camera_3d: Camera3D = $Camera3D
@onready var static_body_3d: StaticBody3D = $StaticBody3D
@onready var pick_up_prompt = $PickUpPrompt

var index = 0
var idk : Vector2

func _physics_process(delta: float) -> void:
	if index == 1:
		_pan_camera()

func _input(_event: InputEvent) -> void: 
	if Input.is_action_just_pressed("ESC"):
		get_tree().change_scene_to_file("res://Scenes/World.tscn")

func _on_static_body_3d_input_event(camera: Node, _event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if Input.is_action_just_pressed("LMB"):
		if index <= 0:
			var tween = create_tween()
			tween.tween_property(camera, "global_position", Vector3(0,1,1), 1)
			index += 1
		else:
			pick_up_prompt.on_item_pick_up(slot_data, static_body_3d )

	if Input.is_action_just_pressed("RMB") and index >= 0:
		var tween = create_tween()
		tween.tween_property(camera, "global_position", Vector3(0,2,2),1)
		index -= 1

func _pan_camera():
	var window_size : Vector2i = get_window().size
	var mouse_pos = get_viewport().get_mouse_position()
	mouse_pos = clamp(Vector2i(mouse_pos), Vector2i.ZERO,window_size)
	mouse_pos = Vector2(mouse_pos) / Vector2(window_size)
	var tween = create_tween()
	#framtida matte function diskontinuerlig som är negativ när den är långt ifrån kanterna clamp typ
	tween.tween_property(camera_3d, "global_position", Vector3(mouse_pos.x,camera_3d.position.y,camera_3d.position.z),0.1)
