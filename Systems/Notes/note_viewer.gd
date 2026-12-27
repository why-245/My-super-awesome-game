extends Control

@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var text_box: RichTextLabel = $CanvasLayer/Panel/TextBox
@onready var header_box: RichTextLabel = $CanvasLayer/Panel/HeaderBox
@onready var page_count: RichTextLabel = $CanvasLayer/Panel/PageCount
@onready var previous_page: Button = $CanvasLayer/Panel/PreviousPage
@onready var next_page: Button = $CanvasLayer/Panel/NextPage
@onready var temp_canvas_layer: CanvasLayer = $"../PlayerUi/CanvasLayer"

var i : int = 0
var current_note : NoteData

func _ready() -> void:	
	hide_note()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ESC") and canvas_layer.visible == true:
		hide_note()

func show_note(note : NoteData) -> void:
	get_tree().paused = true
	current_note = note
	canvas_layer.visible = true
	text_box.text = note.text[i]
	_display_header()
	page_count.text = str(int(note.text[i]) + 1) + "/" + str(note.text.size())
	if note.text.size() > 1:
		next_page.visible = true
		next_page.disabled = false
		previous_page.visible = true
		previous_page.disabled = false

func hide_note() -> void:
	i = 0
	self.visible = false
	canvas_layer.visible = false
	text_box.text = ""
	header_box.text = ""
	page_count.text = ""
	next_page.visible = false
	next_page.disabled = true
	previous_page.visible = false
	previous_page.disabled = true
	current_note = null
	#change later
	if !temp_canvas_layer.visible:
		get_tree().paused = false

func _update_page() -> void: 
	text_box.text = current_note.text[i]
	_display_header()
	page_count.text = str(i + 1) + "/" + str(current_note.text.size())

func _on_previous_page_pressed() -> void:
	if i != 0:
		i -= 1
		_update_page()

func _on_next_page_pressed() -> void:
	_display_header()
	if i != current_note.text.size() -1:
		i += 1
		_update_page()

func _display_header() -> void:
	if current_note.header_text.size() > 1:
		header_box.text = current_note.header_text[i]
	else:
		header_box.text = current_note.header_text[0]

func _on_exit_pressed() -> void:
	hide_note()
