extends Button
class_name NoteEntry

signal note_entry_interact(NoteData)

var note_data : NoteData

func set_note_data(note : NoteData) -> void:
	if note:
		self.text = note.note_name
		note_data = note

func _on_button_down() -> void:
	note_entry_interact.emit(note_data)
