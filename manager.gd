extends Node2D

@onready var text := $Label
@onready var timer := $Timer
var started = false

var meters := 0
var lastMeter : int
var meterStep := 10

@onready var panel := $Panel

func _ready():
	lastMeter = meterStep
	
func _process(delta: float):
	if(Input.is_action_just_pressed("Click") and !started):
		started = true
		Info.started = true
		timer.start()
		panel.queue_free()
	
	timer.wait_time = 1.0 / Info.gameSpeed
	text.text = str(meters) + " Meters"

func on_timer_time():
	meters += 1
	
	if(meters >= lastMeter):
		Info.gameSpeed += .1
		lastMeter += meterStep
