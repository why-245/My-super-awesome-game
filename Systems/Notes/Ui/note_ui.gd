extends Control

@export var note_entry_prefab : PackedScene = preload("res://Systems/Notes/Ui/note_entry.tscn")

func _set_note_inventory(note_inventory : NoteInventory) -> void:
	for note : NoteData in note_inventory.note_datas:
		var note_entry = note_entry_prefab.instanciate as NoteEntry
		add_child(note_entry)
