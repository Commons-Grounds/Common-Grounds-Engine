extends Node3D
class_name CGWorld
## Root container for an experience's spatial content.

@export var world_title := "New World"

func add_instance(instance: Node) -> void:
	if instance == null:
		push_warning("Common Grounds: cannot add a null instance.")
		return
	add_child(instance)

func find_instance(instance_name: String) -> Node:
	return get_node_or_null(NodePath(instance_name))
