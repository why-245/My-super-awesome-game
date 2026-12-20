extends Node
class_name DialogueSystem

@export var player : Player
@onready var dialogue_box : RichTextLabel = $CanvasLayer/DialogueText
@onready var speaker_name : RichTextLabel = $CanvasLayer/NameText

var dialogue : Array[DE]
var current_dialogue_item : int = 0
var can_continue : bool = true

#Change to a custom button!!!!!!
var dialogue_button : Button = Button.new()

func _ready() -> void:
	#visible = false
	pass

func _process(_delta: float) -> void:
	if current_dialogue_item == dialogue.size():
		player.can_move = true
		can_continue = false
	
		var i = dialogue[current_dialogue_item]
	
		if i is DialogueFunction:
			_function_resource(i)
			#if i.hide_dialogue_box:
				#visible = false
			#else:
				#visible = true
	
		elif i is DialogueChoice:
			_choice_resource(i)
			#visible = true
	
		elif i is DialogueText:
			_text_resource(i)
			#visible = true
	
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
		var dialogue_button_var = dialogue_button.instantiate()
		dialogue_button_var.text = i.choice_text[item]
	
		var function_resorce : DialogueFunction = i.choice_function_call[item]
		if function_resorce:
			dialogue_button_var.connect("pressed", 
			Callable(get_node(function_resorce.target_path), 
			function_resorce.function_name).bindv(function_resorce.function_arguments),
			CONNECT_ONE_SHOT)
			if function_resorce.hide_dialogue_box:
				#change print -> hide
				dialogue_button.connect("pressed", print, CONNECT_ONE_SHOT)
			
			dialogue_button.connect("pressed",
			_choice_button_pressed.bind(get_node(function_resorce.target_path),
			function_resorce.wait_for_signal_to_continue),
			CONNECT_ONE_SHOT)
		else:
			dialogue_button.connect("pressed", _choice_button_pressed.bind(null, ""), CONNECT_ONE_SHOT)
		
		#add button as child
	#maybe something with focus for the buttons idk

func _choice_button_pressed(target_node : Node, wait_for_signal_to_continue : String) -> void:
	#Hide button container
	#remove buttons with for loop
	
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
	speaker_name.text = i.speaker_name
	
