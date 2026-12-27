extends Node3D
class_name DialogueTrigger

@export var dialogue : Array[DE]

func activate_dialogue(player : Player) -> void:
	player.get_node("Ui/DialogueSystem").start_dialogue(dialogue)
