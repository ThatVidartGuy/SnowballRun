extends CharacterBody2D

var rng = RandomNumberGenerator.new()
var velocidad := 1000.0

const direccion := Vector2.DOWN

func _ready():
	var randomX = rng.randf_range(90, 780)
	position.x = randomX

func _physics_process(delta: float):
	velocidad = (Info.gameSpeed + Info.speedAdd) * 1000
	velocity = direccion * velocidad
	move_and_slide()
	
	if position.y >= 2700:
		queue_free()
	
func  _body_entered(body: Node2D):
	if body.is_in_group("Snowball"):
		queue_free()
		body.regalo.play()
		body.rainbow = true
		body.timer.start()
