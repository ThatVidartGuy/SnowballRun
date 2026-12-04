extends CharacterBody2D

@onready var roca := $Area2D/Sprite2D
@onready var sombra := $Area2D/Shadow
var camera : Node2D

var rng = RandomNumberGenerator.new()
var velocidad := 1000.0

const direccion := Vector2.DOWN

func _ready():
	resetRock()

func _physics_process(delta: float):
	velocidad = (Info.gameSpeed + Info.speedAdd) * 1000
	velocity = direccion * velocidad
	move_and_slide()
	
	if position.y >= 2700:
		queue_free()
	
func  _on_obstacle_body_entered(body: Node2D):
	if body.is_in_group("Snowball"):
		queue_free()
		camera.apply_shake()
		var pitch = rng.randf_range(.8, 1.2)
		body.choque.pitch_scale = pitch
		body.choque.play()
		if !body.rainbow:
			body.size -= .5

func resetRock():
	var randomX = rng.randf_range(90, 780)
	position.x = randomX
	
	var randomSprite = rng.randi_range(0, 2)
	roca.frame = randomSprite
	sombra.frame = randomSprite
