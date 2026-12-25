extends DE
class_name DialogueText

@export var speaker_name : String
@export_multiline var text : String
@export_range(0.1, 30.0, 0.1) var text_speed : float = 1.0
