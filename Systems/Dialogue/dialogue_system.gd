extends Node
class_name DialogueSystem

@export var player : Player
@onready var dialogue_box : RichTextLabel = $Panel/VBoxContainer/DialogueBox
@onready var speaker_name : RichTextLabel = $Panel/VBoxContainer/SpeakerName

var dialogue : Array[DE]
var current_dialogue_item : int = 0
var can_continue : bool = true

const DIALOGUE_BUTTON_PREFAB = preload("res://Systems/Dialogue/dialogue_button.tscn")

func _ready() -> void:
	self.visible = false


func _process(_delta: float) -> void:
	if current_dialogue_item == dialogue.size():
		player.can_move = true
		queue_free()
		can_continue = false
		
	
	if can_continue:
		can_continue = false
		var i = dialogue[current_dialogue_item]
		if i is DialogueFunction:
			_function_resource(i)
			if i.hide_dialogue_box:
				self.visible = false
			else:
				self.visible = true
		
		elif i is DialogueChoice:
			_choice_resource(i)
			self.visible = true
		
		elif i is DialogueText:
			_text_resource(i)
			self.visible = true
		
		else: 
			printerr("SOMETHING WENT WRONG")
			current_dialogue_item += 1
			can_continue = true

func _function_resource(i : DialogueFunction) -> void:
	var target_node = get_node(i.target_path)
	if target_node.has_method(i.function_name):
		if i.function_arguments.size() == 0:
			target_node.call(i.function_name)
		else:
			target_node.callv(i.function_name, i.function_arguments)
	
		if i.wait_for_signal_to_continue:
			var signal_name = i.wait_for_signal_to_continue
			if target_node.has_signal(signal_name):
				var signal_state = {"done" : false}
				var callable = func(_args) : signal_state.done = true
				target_node.connect(signal_name, callable, CONNECT_ONE_SHOT)
				while not signal_state.done:
					await get_tree().process_frame
	
	current_dialogue_item += 1
	can_continue = true

func _choice_resource(i : DialogueChoice) -> void:
	dialogue_box.text = i.text
	speaker_name.text = i.speaker_name
	
	for item in i.choice_text.size():
		var dialogue_button_var = DIALOGUE_BUTTON_PREFAB.instantiate()
		dialogue_button_var.text = i.choice_text[item]
	
		var function_resorce : DialogueFunction = i.choice_function_call[item]
		if function_resorce:
			dialogue_button_var.connect("pressed", 
			Callable(get_node(function_resorce.target_path), 
			function_resorce.function_name).bindv(function_resorce.function_arguments),
			CONNECT_ONE_SHOT)
			if function_resorce.hide_dialogue_box:
				dialogue_button_var.connect("pressed", dialogue_button_var.hide, CONNECT_ONE_SHOT)
			
			dialogue_button_var.connect("pressed",
			_choice_button_pressed.bind(get_node(function_resorce.target_path),
			function_resorce.wait_for_signal_to_continue),
			CONNECT_ONE_SHOT)
		else:
			dialogue_button_var.connect("pressed", _choice_button_pressed.bind(null, ""), CONNECT_ONE_SHOT)
		
		$Panel/HBoxContainer/ButtonContainer.add_child(dialogue_button_var)
	$Panel/HBoxContainer/ButtonContainer.get_child(0).grab_focus()

func _choice_button_pressed(target_node : Node, wait_for_signal_to_continue : String) -> void:
	$Panel/HBoxContainer/ButtonContainer.visible = false
	for i in %Panel/HBoxContainer/ButtonContainer.get_children():
		i.queue_free()
	
	if wait_for_signal_to_continue:
		var signal_name = wait_for_signal_to_continue
		if target_node.has_signal(signal_name):
			var signal_state = {"done": false}
			var callable = func(_args): signal_state.done = true
			target_node.connect(signal_name, callable, CONNECT_ONE_SHOT)
			while not signal_state.done:
				await get_tree().process_frame
	
	current_dialogue_item += 1
	can_continue = true

func _text_resource(i : DialogueText) -> void:
	dialogue_box.visible_ratio = 0
	speaker_name.text = i.speaker_name
	dialogue_box.text = i.text
	
	var text_without_brackets : String = _text_without_brackets(i.text)
	var total_characters : int = text_without_brackets.length()
	
	_play_text_animation(total_characters)
	
	while %AnimationPlayer.is_playing():
		if Input.is_action_just_pressed("ui_accept"):
			%AnimationPlayer.play("RESET")
			dialogue_box.visible_ratio = 1
			break
		
		await get_tree().process_frame
		
	while true:
		await get_tree().process_frame
		if dialogue_box.visible_ratio == 1:
			if Input.is_action_just_pressed("ui_accept"):
				current_dialogue_item += 1
				can_continue = true

func _text_without_brackets(text : String) -> String:
	var result : String = ""
	var inside_bracket : bool = false
	
	for i in text:
		if i == "[":
			inside_bracket = true
			continue
		
		if i == "]":
			inside_bracket = false
		
		if !inside_bracket:
			result += i
	return result

func _play_text_animation(text_length : int) -> void:
	var max_length : float = 325.0
	%AnimationPlayer.play("RESET")
	%AnimationPlayer.speed_scale = (max_length - text_length) / max_length
	%AnimationPlayer.play("TEXT_ANIMATION")
