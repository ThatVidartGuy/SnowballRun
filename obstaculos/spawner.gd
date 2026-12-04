extends Node2D

var started = false
@onready var timer := $Timer
@export var cam : Camera2D
var rng = RandomNumberGenerator.new()

#Obstaculos
@export var roca : PackedScene
var rocaChance := 60

@export var arbol : PackedScene
var arbolChance := 90

var frenesiChance := 95
var currentFrenesi := 0
var lastXPos := 450.0
var arbolFrenesi := false

#Regalos
var regaloChange := 100
@export var regalo : PackedScene

func _process(delta: float):
	if(Info.started and !started):
		timer.start()
		started = true

func spawn_rock():
	if !arbolFrenesi:
		var obstaculo = rng.randi_range(0, 100)
		if obstaculo <= rocaChance:
			var rock = roca.instantiate()
			rock.camera = cam
			add_child(rock)
		elif obstaculo <= arbolChance:
			var arboles = arbol.instantiate()
			arboles.camera = cam
			add_child(arboles)
		elif obstaculo <= frenesiChance:
			arbolFrenesi = true
			var randomX = rng.randf_range(90, 780)
			lastXPos = randomX
		else:
			var gift = regalo.instantiate()
			add_child(gift)
	else:
		timer.wait_time = (1.0 / (Info.gameSpeed + Info.speedAdd)) * .7
		currentFrenesi += 1
		
		var newX = rng.randi_range(-125, 125)

		lastXPos += newX
		if lastXPos < 90:
			lastXPos = 90
		if lastXPos > 780:
			lastXPos = 780
		
		var arboles = arbol.instantiate()
		arboles.camera = cam
		arboles.setpos = true
		arboles.position.x = lastXPos
		add_child(arboles)
		
		if currentFrenesi >= 10:
			timer.wait_time = 1.0 / (Info.gameSpeed + Info.speedAdd)
			currentFrenesi = 0
			arbolFrenesi = false
