extends StaticBody3D

@onready var interaction_component: InteractionComponent = $InteractionComponent

func _ready() -> void:
	$DialogueTrigger.dialogue[1].target_path = $InteractionComponent.get_path()


func _on_interaction_component_interacted() -> void:
	queue_free()
