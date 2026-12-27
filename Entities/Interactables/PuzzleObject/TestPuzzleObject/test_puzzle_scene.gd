extends Node3D

@export var slot_data : SlotData

@onready var stat_fps_camera: StaticFpsCamera = $StatFpsCamera
@onready var static_body_3d: StaticBody3D = $StaticBody3D
@onready var pick_up_prompt = $PickUpPrompt
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var sloved : bool = false
var index = 0
var time : float = 0.0
var start_rotation : Vector3 = Vector3(-35.0/180 * PI, 0.0, 0.0)
const TIME_PERIOD = 0.2

func _ready() -> void:
	stat_fps_camera.global_position = Vector3(0, 2.0, 2.0)


func _physics_process(delta: float) -> void:
	if index == 1 and !animation_player.is_playing():
		if stat_fps_camera.is_mouse_pos():
			time += delta
			if time > TIME_PERIOD:
				stat_fps_camera.camera_rotate(delta)
		else:
			time = 0.0

func _input(_event: InputEvent) -> void: 
	if !animation_player.is_playing() and Input.is_action_just_pressed("ESC"):
		if index == 0:
			get_tree().change_scene_to_file("res://Scenes/World.tscn")
		else:
			index = 0
			animation_player.play_backwards("camera_zoom")
			create_tween().tween_property(stat_fps_camera, "rotation", start_rotation, 1)
		
func _on_static_body_3d_input_event(_camera: Node, _event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if  !animation_player.is_playing():
		if Input.is_action_just_pressed("LMB"):
			if index <= 0:
				animation_player.play("camera_zoom")
				index = 1
			else:
				pick_up_prompt.on_item_pick_up(slot_data, static_body_3d)
	
		if Input.is_action_just_pressed("RMB"):
			if index >= 1:
				index = 0
				create_tween().tween_property(stat_fps_camera, "rotation", start_rotation, 0.1)
				animation_player.play_backwards("camera_zoom")
