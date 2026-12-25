extends Node3D
class_name DialogueTrigger

const DIALOGUE_SYSTEM_PREFAB = preload("res://Systems/Dialogue/dialogue_system.tscn")

@export var dialogue : Array[DE]

func activate_dialogue(player : Player) -> void:
	player.can_move = false
	
	var new_dialogue : DialogueSystem = DIALOGUE_SYSTEM_PREFAB.instantiate()
	new_dialogue.player = player
	new_dialogue.dialogue = dialogue
	player.add_child(new_dialogue)
