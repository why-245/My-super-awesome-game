extends StaticBody3D

func _ready() -> void:
	$DialogueTrigger.dialogue[1].function_arguments.append(get_node("/root/World/Player"))

func open_door() -> void:
	queue_free()

func on_inventory_check(player : Player) -> void:
	if $InteractionComponent.inventory_check(player.inventory_data):
		player.get_node("/root/World/Player/Ui/DialogueSystem").next_dialogue(true)
	else: 
		player.get_node("/root/World/Player/Ui/DialogueSystem").next_dialogue(false)


func _on_interaction_component_interacted() -> void:
	open_door()
