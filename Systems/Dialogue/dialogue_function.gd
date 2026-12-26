extends DE
class_name DialogueFunction

@export_multiline var text : String
@export var speaker_name : String

@export var target_path : NodePath
@export var function_name : String
@export var function_arguments : Array
@export var hide_dialogue_box : bool
@export var wait_for_signal_to_continue : String = ""
