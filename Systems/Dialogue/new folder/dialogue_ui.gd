extends Control
class_name DialogueUi

@onready var player: Player = $"../.."

@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var dialogue_box: RichTextLabel = $CanvasLayer/DialogueText
@onready var name_box: RichTextLabel = $CanvasLayer/NameText

@onready var continue_button: TextureButton = $CanvasLayer/ContinueButton
@onready var n_button: Button = $CanvasLayer/NButton
@onready var y_button: Button = $CanvasLayer/YButton

var dialogue_scene : DialogueTrigger
var current_dialogue : int
var dialogue_texts : Array[String]
var speaker_names : Array[String]

var speaker : StaticBody3D
var can_continue : bool = true

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ESC"):
		exit_dialogue()

func start_dialogue(dialogue_trigger : DialogueTrigger, object : StaticBody3D) -> void:
	player.can_move = false
	set_dialogue(dialogue_trigger,object)
	canvas_layer.visible = true
	animation_player.play("RESET")
	
	if !dialogue_scene.started:
		dialogue_scene.current_dialogue += 1
		dialogue_scene.started = true
		_show_continue_button()
		dialogue_box.text = dialogue_texts[dialogue_scene.current_dialogue]
		_play_text_animation(dialogue_texts[dialogue_scene.current_dialogue].length())
	elif speaker.is_in_group("DialogueObject"):
		object_dialogue()
	elif speaker.is_in_group("DialogueCharacter"):
		continue_character_dialogue()

func set_dialogue(dialogue_trigger : DialogueTrigger, object : StaticBody3D) -> void:
	speaker = object
	dialogue_scene = dialogue_trigger
	current_dialogue = dialogue_scene.current_dialogue
	dialogue_texts = dialogue_scene.dialogue_texts
	speaker_names = dialogue_scene.name_texts

func object_dialogue() -> void:
	if speaker.get_node("InteractionComponent").inventory_check(player.inventory_data) == true:
		can_continue = true

func continue_object_dialogue() -> void:
	dialogue_scene.current_dialogue += 1
	if dialogue_scene.current_dialogue == 2:
		_show_y_n_buttons()
		
	dialogue_box.text = dialogue_texts[dialogue_scene.current_dialogue]
	_play_text_animation(dialogue_texts[dialogue_scene.current_dialogue].length())
	can_continue = false

func continue_character_dialogue() -> void:
	can_continue = true
	dialogue_scene.current_dialogue += 1
	dialogue_box.text = dialogue_texts[dialogue_scene.current_dialogue]
	_play_text_animation(dialogue_texts[dialogue_scene.current_dialogue].length())

func exit_dialogue():
	animation_player.play("RESET")
	canvas_layer.visible = false
	player.can_move = true
func _on_continue_button_pressed() -> void:
	if can_continue == true:
		continue_object_dialogue()
	else:
		exit_dialogue()

func _on_y_button_pressed() -> void:
	dialogue_scene.current_dialogue += 1
	speaker.get_node("InteractionComponent").interact(player.inventory_data)
	dialogue_box.text = dialogue_texts[dialogue_scene.current_dialogue]
	_play_text_animation(dialogue_texts[dialogue_scene.current_dialogue].length())
	can_continue = false
	_show_continue_button()

func _on_n_button_pressed() -> void:
	exit_dialogue()

func _play_text_animation(text_length : int) -> void:
	_set_text_speed(text_length)
	animation_player.play("RESET")
	animation_player.play("text_animation")

func _set_text_speed(text_length : int) -> void:
	var max_length = 325.0
	animation_player.speed_scale = (max_length - text_length)/ max_length

func _show_y_n_buttons() -> void:
	n_button.disabled = false 
	n_button.visible = true
	y_button.disabled = false
	y_button.visible = true
	continue_button.disabled = true
	continue_button.visible = false

func _show_continue_button() -> void:
	n_button.disabled = true 
	n_button.visible = false
	y_button.disabled = true
	y_button.visible = false
	continue_button.disabled = false
	continue_button.visible = true
