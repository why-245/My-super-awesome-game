extends DE
class_name DialogueChoice

@export_multiline var text : String
@export var speaker_name : String

@export var choice_text : Array[String]
@export var choice_function_call : Array[DialogueFunction]
