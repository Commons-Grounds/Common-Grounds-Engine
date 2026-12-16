extends Node3D
## Bootstrap scene for the first Common Grounds playable test world.

const PLAYER_SCRIPT := preload("res://runtime/player/player_controller.gd")

func _ready() -> void:
	_build_environment()
	_build_world()
	_spawn_player()

func _build_environment() -> void:
	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	environment.sky = Sky.new()
	environment.sky.sky_material = ProceduralSkyMaterial.new()
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	environment.ambient_light_energy = 0.7
	world_environment.environment = environment
	add_child(world_environment)

	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-48.0, -30.0, 0.0)
	sun.light_energy = 1.2
	add_child(sun)

func _build_world() -> void:
	var ground := StaticBody3D.new()
	ground.name = "Ground"
	add_child(ground)

	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(80.0, 1.0, 80.0)
	mesh_instance.mesh = mesh
	ground.add_child(mesh_instance)

	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = mesh.size
	collision.shape = shape
	ground.add_child(collision)
	ground.position.y = -0.5

	for index in range(5):
		var block := MeshInstance3D.new()
		var block_mesh := BoxMesh.new()
		block_mesh.size = Vector3(2.0, 2.0 + float(index) * 0.6, 2.0)
		block.mesh = block_mesh
		block.position = Vector3(-8.0 + index * 4.0, block_mesh.size.y / 2.0, -8.0)
		var material := StandardMaterial3D.new()
		material.albedo_color = Color.from_hsv(float(index) / 5.0, 0.65, 0.9)
		block.material_override = material
		add_child(block)

func _spawn_player() -> void:
	var player := CharacterBody3D.new()
	player.name = "Player"
	player.set_script(PLAYER_SCRIPT)
	player.position = Vector3(0.0, 1.5, 4.0)
	add_child(player)
