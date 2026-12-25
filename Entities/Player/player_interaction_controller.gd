extends RayCast3D

@onready var player: CharacterBody3D = $"../.."
@export var slot_data : SlotData

var current_object = get_collider()

func  _process(_delta: float) -> void:
	if is_colliding():
		var object = get_collider() as Node
		if object != current_object:
			if current_object != null:
				for children in current_object.get_children():
					if children is ItemPickUpPrompt:
						children.make_invisible() 
			current_object = object
			if object != null:
				for children in object.get_children():
					if children is ItemPickUpPrompt:
						children.make_visible()
		if Input.is_action_just_pressed("Interact"):
			if object.is_in_group("InventoryItems") and object.slot_data:
				player.get_node("Ui/PickUpPrompt").on_item_pick_up(object.slot_data, object)
				
			if object.is_in_group("Notes") and object.note_data.text.size() > 0:
				player.get_node("Ui/NoteViewer").show_note(object.note_data)
				player.note_inventory.pick_up_note(object.note_data)
				
			if object.is_in_group("DialogueObject"):
				object.get_node("DialogueTrigger").activate_dialogue(player)
				#player.get_node("Ui/DialogueUi").start_dialogue(object.get_node("DialogueTrigger"), object)
				
			if object.is_in_group("PuzzleObject"):
				player.update_player_pos()
				get_tree().change_scene_to_file("res://Entities/Interactables/PuzzleObject/TestPuzzleObject/test_puzzle_scene.tscn")
	else:
		if current_object:
			for children in current_object.get_children():
				if children is ItemPickUpPrompt:
					children.make_invisible()
			current_object = null
