extends StaticBody3D
class_name CGPart
## Primitive physical object prototype for creator-built worlds.

@export var cg_class_name := "Part"
@export var size := Vector3.ONE:
	set(value):
		size = value.max(Vector3(0.05, 0.05, 0.05))
		_refresh_shape()

var _mesh_instance: MeshInstance3D
var _collision: CollisionShape3D

func _ready() -> void:
	_mesh_instance = MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	_mesh_instance.mesh = box
	add_child(_mesh_instance)

	_collision = CollisionShape3D.new()
	var box_shape := BoxShape3D.new()
	box_shape.size = size
	_collision.shape = box_shape
	add_child(_collision)

func get_cg_class_name() -> String:
	return cg_class_name

func _refresh_shape() -> void:
	if is_instance_valid(_mesh_instance) and _mesh_instance.mesh is BoxMesh:
		_mesh_instance.mesh.size = size
	if is_instance_valid(_collision) and _collision.shape is BoxShape3D:
		_collision.shape.size = size
