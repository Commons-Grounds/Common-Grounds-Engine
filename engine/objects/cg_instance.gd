extends Node
class_name CGInstance
## Common Grounds base object. Godot Node supplies tree ownership and lifecycle.

@export var cg_class_name := "Instance"

func get_cg_class_name() -> String:
	return cg_class_name

func get_full_path() -> String:
	return str(get_path())
