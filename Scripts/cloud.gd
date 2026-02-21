extends MeshInstance3D

@export var forward_speed := 20.0
@export var drift_amount := 10.0
@export var noise_speed := 0.5

var noise := FastNoiseLite.new()
var t := 0.0

func _ready():
	noise.seed = randi()
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.frequency = 0.2

func _process(delta):
	t += delta * noise_speed
	
	var aaa = abs(noise.get_noise_1d(t));

	var forward = -transform.basis.z * forward_speed * aaa
	var sideways = transform.basis.x * aaa * drift_amount

	translate((forward + sideways) * delta)
