extends Control

@export var note_viewer : Control
@export var player : Player
@export var note_entry_prefab : PackedScene = preload("res://Systems/Notes/Ui/note_entry.tscn")

@onready var grid_container: GridContainer = $CanvasLayer/Control/ScrollContainer/GridContainer

func _ready() -> void:
	set_note_inventory(player.note_inventory)
	player.note_inventory.note_datas_update.connect(set_note_inventory)

func set_note_inventory(note_inventory : NoteInventory) -> void:
	for note : NoteEntry in grid_container.get_children():
		note.queue_free()
	
	for note : NoteData in note_inventory.note_datas:
		var note_entry = note_entry_prefab.instantiate() as NoteEntry
		grid_container.add_child(note_entry)
		note_entry.set_note_data(note)
		note_entry.note_entry_interact.connect(note_viewer.show_note)
