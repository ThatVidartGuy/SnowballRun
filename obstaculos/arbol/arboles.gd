extends CharacterBody2D

var camera : Node2D

var rng = RandomNumberGenerator.new()
var velocidad := 1000.0
var setpos := false

const direccion := Vector2.DOWN

func _ready():
	if !setpos:
		var randomX = rng.randf_range(90, 780)
		position.x = randomX

func _physics_process(delta: float):
	velocidad = (Info.gameSpeed + Info.speedAdd) * 1000
	velocity = direccion * velocidad
	move_and_slide()
	
	if position.y >= 3000:
		queue_free()
	
func  _on_obstacle_body_entered(body: Node2D):
	if body.is_in_group("Snowball"):
		queue_free()
		camera.apply_shake()
		var pitch = rng.randf_range(.4, 1.6)
		body.choque.pitch_scale = pitch
		body.choque.play()
		if !body.rainbow:
			body.size -= .5
