
extends Node3D

var rng = RandomNumberGenerator.new()

func _ready():
    rng.randomize()
    setup_environment()
    setup_lighting()
    create_forest()
    create_rocks()

func setup_environment():
    var world = get_node_or_null("WorldEnvironment")

    if world == null:
        world = WorldEnvironment.new()
        world.name = "WorldEnvironment"
        add_child(world)

    var env = Environment.new()
    env.background_mode = Environment.BG_SKY

    var sky = Sky.new()
    var sky_material = ProceduralSkyMaterial.new()

    sky_material.sky_top_color = Color(0.12, 0.25, 0.48)
    sky_material.sky_horizon_color = Color(0.65, 0.76, 0.88)
    sky_material.ground_bottom_color = Color(0.12, 0.15, 0.13)
    sky_material.ground_horizon_color = Color(0.55, 0.62, 0.60)

    sky.sky_material = sky_material
    env.sky = sky
    env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
    env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
    env.tonemap_exposure = 1.0

    env.fog_enabled = true
    env.fog_light_color = Color(0.65, 0.72, 0.78)
    env.fog_density = 0.002

    world.environment = env

func setup_lighting():
    var sun = get_node_or_null("Sun")

    if sun == null:
        sun = DirectionalLight3D.new()
        sun.name = "Sun"
        add_child(sun)

    sun.rotation_degrees = Vector3(-48, -35, 0)
    sun.light_energy = 1.2
    sun.shadow_enabled = true

func create_forest():
    for i in range(35):
        var x = rng.randf_range(-26.0, 26.0)
        var z = rng.randf_range(-26.0, 26.0)

        if Vector2(x, z).length() < 8.0:
            continue

        create_tree(Vector3(x, 0, z))

func create_tree(pos: Vector3):
    var tree = Node3D.new()
    tree.position = pos
    add_child(tree)

    var trunk = MeshInstance3D.new()
    var trunk_mesh = CylinderMesh.new()
    trunk_mesh.top_radius = 0.18
    trunk_mesh.bottom_radius = 0.28
    trunk_mesh.height = 2.2
    trunk.mesh = trunk_mesh

    var trunk_mat = StandardMaterial3D.new()
    trunk_mat.albedo_color = Color(0.24, 0.12, 0.06)
    trunk_mat.roughness = 1.0
    trunk.material_override = trunk_mat
    trunk.position.y = 1.1
    tree.add_child(trunk)

    var leaves = MeshInstance3D.new()
    var leaf_mesh = SphereMesh.new()
    leaf_mesh.radius = 1.2
    leaf_mesh.height = 2.4
    leaves.mesh = leaf_mesh

    var leaf_mat = StandardMaterial3D.new()
    leaf_mat.albedo_color = Color(
        rng.randf_range(0.04, 0.12),
        rng.randf_range(0.22, 0.38),
        rng.randf_range(0.06, 0.16)
    )
    leaf_mat.roughness = 0.9

    leaves.material_override = leaf_mat
    leaves.position.y = 2.8
    leaves.scale = Vector3(1.0, 1.2, 1.0)
    tree.add_child(leaves)

func create_rocks():
    for i in range(28):
        var rock = MeshInstance3D.new()
        var mesh = SphereMesh.new()

        mesh.radius = 0.8
        mesh.height = 1.2
        rock.mesh = mesh

        var material = StandardMaterial3D.new()
        material.albedo_color = Color(0.24, 0.27, 0.28)
        material.roughness = 1.0
        rock.material_override = material

        rock.position = Vector3(
            rng.randf_range(-28.0, 28.0),
            -0.1,
            rng.randf_range(-28.0, 28.0)
        )

        rock.scale = Vector3(
            rng.randf_range(0.7, 1.5),
            rng.randf_range(0.5, 1.0),
            rng.randf_range(0.7, 1.5)
        )

        add_child(rock)
