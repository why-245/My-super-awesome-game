extends Node

func store_binary_file(save_data : Dictionary, file_path : String, create_directory : bool) -> Error:
	var result : Array = _open_file_for_write(file_path, create_directory)
	var error : Error = result[0] as Error
	var file : FileAccess = result[1] as FileAccess
	
	if error != OK:
		return error
	
	file.store_var(save_data, false)
	file.close()
	return OK

func open_binary_file(file_path : String, out_data : Dictionary) -> Error:
	out_data.clear()
	
	var result : Array = _open_file_for_read(file_path)
	var error : Error = result[0] as Error
	var file : FileAccess = result[1] as FileAccess
	
	if error != OK: 
		return error
	
	var value : Variant = file.get_var(false)
	file.close()
	
	if typeof(value) != TYPE_DICTIONARY:
		return ERR_INVALID_DATA
	
	out_data.merge(value as Dictionary, true)
	return OK

func _check_and_create_directory(file_path : String, create : bool) -> Error:
	var directory_path : String = file_path.get_base_dir()
	if DirAccess.dir_exists_absolute(directory_path):
		return OK
	if not create:
		return ERR_CANT_CREATE
	return DirAccess.make_dir_recursive_absolute(directory_path)

func _open_file_for_write(file_path : String, create_directory : bool) -> Array:
	var error = _check_and_create_directory(file_path, create_directory)
	if error != OK:
		return [error, null]
		
	var file : FileAccess = FileAccess.open(file_path, FileAccess.WRITE)
	if file == null:
		return [FileAccess.get_open_error(), null]
		
	return [OK, file]

func _open_file_for_read(path : String) -> Array:
	if not FileAccess.file_exists(path):
		return [ERR_FILE_NOT_FOUND, null]
	
	var file : FileAccess = FileAccess.open(path, FileAccess.READ)
	if file == null:
		return [FileAccess.get_open_error(), null]
	return [OK, file]
