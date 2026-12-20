extends Resource
class_name NoteInventory

signal note_datas_update(NoteData)

@export var note_datas : Array[NoteData] = []

func _is_in_inventory(note : NoteData) -> bool:
	var i : int = 0
	while i < note_datas.size():
		if note == note_datas[i]:
			return true
		i += 1
	return false

func pick_up_note(note : NoteData) -> void:
	if !_is_in_inventory(note):
		note_datas.append(note)
		note_datas_update.emit(self)
