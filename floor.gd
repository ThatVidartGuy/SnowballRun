extends Node2D

@onready var anim := $AnimationPlayer

func _process(delta: float):
	anim.speed_scale = (Info.gameSpeed + Info.speedAdd) * 0.35
