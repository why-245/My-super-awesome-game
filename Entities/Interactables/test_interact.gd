extends StaticBody3D

@onready var interaction_component: InteractionComponent = $InteractionComponent

func _ready() -> void:
	var key : String = interaction_component.key
	var texts : Array = get_node("DialogueTrigger").dialogue_texts
	texts.append("Introduction text,Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus 
	ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis")
	texts.append("The door appears to be locked, maybe a " + key + " could unlock it")
	texts.append("Unlock the door with " + key)
	texts.append("You sucessfully unlocked the door")

func _on_interaction_component_interacted() -> void:
	queue_free()
