extends CharacterBody2D

@onready var anim := $AnimatedSprite2D
@onready var nieve := $Nieve
@onready var raycast_izq := $RaycastIzq
@onready var raycast_der := $RaycastDer
@onready var camera := $"../Camera2D"
@onready var timer := $Rainbow
@onready var choque := $Choque
@onready var regalo := $Regalo
@onready var pared := $Pared

var aceleracion := 0.3
var maxSpeed := 10.0
var direction := 1.0
var speed := 0.0
var buttonPressing := 0

@onready var scaleTimer := $ScaleTimer
var size := 1.0

const rotateSpeed := .1

#rainbow
var rainbow := false
var color := "red"
var rainbowSpeed := .05

func _ready():
	anim.play("Rodar")

func _rainbow():
	if(rainbow):
		Info.speedAdd = 1
		
		if(color == "red"):
			modulate.r = lerpf(modulate.r, 1, rainbowSpeed)
			modulate.b = lerpf(modulate.b, 0, rainbowSpeed)
			modulate.g = lerpf(modulate.g, 0, rainbowSpeed)
			if(modulate.r >= .9):
				color = "blue"
		elif(color == "blue"):
			modulate.r = lerpf(modulate.r, 0, rainbowSpeed)
			modulate.b = lerpf(modulate.b, 1, rainbowSpeed)
			modulate.g = lerpf(modulate.g, 0, rainbowSpeed)
			if(modulate.b >= .9):
				color = "green"
		elif(color == "green"):
			modulate.r = lerpf(modulate.r, 0, rainbowSpeed)
			modulate.b = lerpf(modulate.b, 0, rainbowSpeed)
			modulate.g = lerpf(modulate.g, 1, rainbowSpeed)
			if(modulate.g >= .9):
				color = "red"
	else:
		Info.speedAdd = 0
		
		modulate.r = lerpf(modulate.r, 1, rainbowSpeed)
		modulate.b = lerpf(modulate.b, 1, rainbowSpeed)
		modulate.g = lerpf(modulate.g, 1, rainbowSpeed)

func _end_rainbow():
	rainbow = false
	timer.stop()

func _physics_process(delta: float):
	if(!Info.started):
		return
	
	aceleracion = (Info.gameSpeed + Info.speedAdd) * .3
	scaleTimer.wait_time = 1.0 / (Info.gameSpeed + Info.speedAdd)
	
	scale = lerp(scale, Vector2(size,size), .08)
	
	if(size <= .1):
		get_tree().quit()
	
	_rainbow()
	
	movement()
	if raycast_izq.is_colliding():	
		if speed < 0:
			speed = 0
	if raycast_der.is_colliding():	
		if speed > 0:
			speed = 0

func _scale():
	size += .1

func movement():
	if (Input.is_action_pressed("Left") or buttonPressing == 1) and canMove(raycast_izq, 1):
		direction = -1
	if (Input.is_action_pressed("Right") or buttonPressing == 0) and canMove(raycast_der, -1):
		direction = 1
	
	if direction == 1:
		rotation = lerp(rotation, 0.5, rotateSpeed)
		if canMove(raycast_der, -1) and speed < maxSpeed:
			speed += aceleracion
	elif direction == -1:
		rotation = lerp(rotation, -0.5, rotateSpeed)
		if canMove(raycast_izq, 1) and speed > -maxSpeed:
			speed -= aceleracion
	
	position.x += speed

func canMove(ray, dir) -> bool:
	if ray.is_colliding():	
		direction = dir
		if !pared.playing:
			pared.play()
		return false
	else: 
		return true

func goLeft():
	buttonPressing = 1

func goRight():
	buttonPressing = 0
