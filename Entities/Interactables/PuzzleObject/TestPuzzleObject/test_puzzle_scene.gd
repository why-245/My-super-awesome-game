extends Node3D

@export var slot_data : SlotData

@onready var camera_3d: Camera3D = $Camera3D
@onready var static_body_3d: StaticBody3D = $StaticBody3D
@onready var pick_up_prompt = $PickUpPrompt
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var sloved : bool = false
var index = 0
var is_playing : bool = false


func _ready() -> void:
	camera_3d.global_position = Vector3(0, 2.0, 2.0)

func _physics_process(_delta: float) -> void:
	is_playing = animation_player.is_playing()

func _input(_event: InputEvent) -> void: 
	if is_playing == false and Input.is_action_just_pressed("ESC"):
		if index == 0:
			get_tree().change_scene_to_file("res://Scenes/World.tscn")
		else:
			index = 0
			animation_player.play_backwards("camera_zoom")
		
func _on_static_body_3d_input_event(_camera: Node, _event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if is_playing == false:
		if Input.is_action_just_pressed("LMB"):
			if index <= 0:
				index = 1
				animation_player.play("camera_zoom")
			else:
				pick_up_prompt.on_item_pick_up(slot_data, static_body_3d)
				
		if Input.is_action_just_pressed("RMB"):
			if index >= 1:
				index = 0
				animation_player.play_backwards("camera_zoom")

func _pan_camera():
	var window_size : Vector2i = get_window().size
	var mouse_pos = get_viewport().get_mouse_position()
	mouse_pos = clamp(Vector2i(mouse_pos), Vector2i.ZERO,window_size)
	mouse_pos = Vector2(mouse_pos) / Vector2(window_size)
	var tween = create_tween()
	#framtida matte function diskontinuerlig som är negativ när den är långt ifrån kanterna clamp typ
	tween.tween_property(camera_3d, "global_position", Vector3(mouse_pos.x,camera_3d.position.y,camera_3d.position.z),0.1)
