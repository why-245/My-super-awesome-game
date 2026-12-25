extends StaticBody3D

@onready var interaction_component: InteractionComponent = $InteractionComponent

func _on_interaction_component_interacted() -> void:
	queue_free()
