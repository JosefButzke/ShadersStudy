extends MultiMeshInstance3D

const NUM_GRASS := 512 * 1024
const GRASS_PATCH_SIZE := 200.0
@export var material: ShaderMaterial

func build_grass_multimesh(base_mesh: Mesh, num_grass: int) -> MultiMesh:
	var mm := MultiMesh.new()
	mm.mesh = base_mesh
	mm.transform_format = MultiMesh.TRANSFORM_3D

	# Optional but common for grass: allow per-instance data in shader via INSTANCE_CUSTOM.
	mm.use_custom_data = true  # must be set before instance_count in Godot 4.x :contentReference[oaicite:1]{index=1}

	mm.instance_count = num_grass  # <- like geo.instanceCount = NUM_GRASS :contentReference[oaicite:2]{index=2}
	return mm

func attach_multimesh(mm: MultiMesh) -> MultiMeshInstance3D:
	var inst := MultiMeshInstance3D.new()
	inst.multimesh = mm
	
	add_child(inst)
	return inst
	
func _build_base_mesh() -> ArrayMesh:
	var mesh := ArrayMesh.new()

	var vertices := PackedVector3Array([
		Vector3(-0.5, 0.0, 0.0),
		Vector3(0.5,  0.0, 0.0),
		Vector3(-0.5, 1.0, 0.0),
		Vector3(0.5,  1.0, 0.0),
		Vector3(-0.5, 2.0, 0.0),
		Vector3(0.5,  2.0, 0.0),
		Vector3(-0.5, 3.0, 0.0),
		Vector3(0.5,  3.0, 0.0),
		Vector3(-0.5, 4.0, 0.0),
		Vector3(0.5,  4.0, 0.0),
		Vector3(-0.5, 5.0, 0.0),
		Vector3(0.5,  5.0, 0.0)
	])

	var indices := PackedInt32Array([
		0, 1, 2,
		2, 1, 3,

		2, 3, 4,
		4, 3, 5,

		4, 5, 6,
		6, 5, 7,

		6, 7, 8,
		8, 7, 9,

		8, 9, 10,
		10, 9, 11
	])

	# --- build surface ---
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_INDEX] = indices

	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return mesh

	
func _ready():
	var base_mesh := _build_base_mesh()
	base_mesh.surface_set_material(0, material)
	var mm := MultiMesh.new()
	mm.mesh = base_mesh
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_custom_data = true
	mm.instance_count = NUM_GRASS

	# Assign to this node (no add_child needed)
	multimesh = mm

	# Override bounds for culling (AABB, not sphere)
	var radius := 1.0 + GRASS_PATCH_SIZE * 2.0
	custom_aabb = AABB(Vector3(-radius, -radius, -radius), Vector3(2.0 * radius, 2.0 * radius, 2.0 * radius))

	# Fill transforms
	for i in NUM_GRASS:
		var x := randf_range(-GRASS_PATCH_SIZE, GRASS_PATCH_SIZE)
		var z := randf_range(-GRASS_PATCH_SIZE, GRASS_PATCH_SIZE)
		if Vector2.ZERO.distance_to(Vector2(x, z)) <= GRASS_PATCH_SIZE:
			mm.set_instance_transform(i, Transform3D(Basis(), Vector3(x, 0.0, z)))
