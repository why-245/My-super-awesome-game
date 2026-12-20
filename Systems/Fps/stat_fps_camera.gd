extends Camera3D
class_name  StaticFpsCamera

@export var camera_speed : float
@export var max_vec : Vector3
@export var min_vec : Vector3

var edge_margin : int = 350

func is_mouse_pos() -> bool:
	var mouse_pos : Vector2 = get_viewport().get_mouse_position()
	
	if mouse_pos.x <= edge_margin and mouse_pos.x >= 0:
		return true
	elif mouse_pos.x >= get_viewport().size.x - edge_margin and mouse_pos.x <= get_viewport().size.x:
		return true
	if mouse_pos.y <= edge_margin and mouse_pos.y >= 0:
		return true
	elif mouse_pos.y >= get_viewport().size.y - edge_margin and mouse_pos.x <= get_viewport().size.y:
		return true
	return false

func camera_rotate(delta) -> void:
	var mouse_pos : Vector2 = get_viewport().get_mouse_position()
	var rot_vect : Vector3 = Vector3.ZERO
	if mouse_pos.x <= edge_margin and mouse_pos.x >= 0:
		rot_vect.y = -camera_speed * delta
	elif mouse_pos.x >= get_viewport().size.x - edge_margin and mouse_pos.x <= get_viewport().size.x:
		rot_vect.y = camera_speed * delta
	
	if mouse_pos.y <= edge_margin and mouse_pos.y >= 0:
		rot_vect.x = -camera_speed * delta
	elif mouse_pos.y >= get_viewport().size.y - edge_margin and mouse_pos.y <= get_viewport().size.y:
		rot_vect.x = camera_speed * delta
		
	rotation -= rot_vect
	rotation = rotation.clamp(min_vec/180 * PI, max_vec/180 * PI)


func camera_move(delta) -> void:
	var mouse_pos : Vector2 = get_viewport().get_mouse_position()
	var move_vect : Vector3 = Vector3.ZERO
	
	if mouse_pos.x <= edge_margin and mouse_pos.x >= 0:
		move_vect.x = -camera_speed * delta
	elif mouse_pos.x >= get_viewport().size.x - edge_margin and mouse_pos.x <= get_viewport().size.x:
		move_vect.x = camera_speed * delta
		
	if mouse_pos.y <= edge_margin and mouse_pos.y >= 0 :
		move_vect.y = camera_speed * delta
	elif mouse_pos.y >= get_viewport().size.y -edge_margin and mouse_pos.y <= get_viewport().size.y:
		move_vect.y = -camera_speed * delta
	
	position += move_vect
	position = position.clamp(min_vec, max_vec)
	

func camera_move_x(delta) -> void:
	var mouse_pos : Vector2 = get_viewport().get_mouse_position()
	var move_vect : Vector3 = Vector3.ZERO
	
	if mouse_pos.x <= edge_margin and mouse_pos.x >= 0:
		move_vect.x = -camera_speed * delta
	elif mouse_pos.x >= get_viewport().size.x - edge_margin and mouse_pos.x <= get_viewport().size.x:
		move_vect.x = camera_speed * delta
	
	position += move_vect
	position = position.clamp(min_vec, max_vec)
