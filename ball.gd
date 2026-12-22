extends CharacterBody2D

@onready var sprite = $Sprite2D

const ay = 9.8 * SimManager.PIXELS_PER_METER

@export var magnitude: float = 0.0
@export var launchAngle: float = 0.0

var globalBallBottom: float

var vx: float
var vy: float

signal groundHit

func _ready() -> void:
	groundHit.connect(SimManager._on_ball_ground_hit)
	SimManager.resetSim.connect(reset)
	
	magnitude *= SimManager.PIXELS_PER_METER
	
	reset()

func _physics_process(delta: float) -> void:
	if not SimManager.paused:
		vy += ay * delta
		
		position.x += vx * delta
		position.y += vy * delta
		
		getBallBottom()
	
		if globalBallBottom >= 0.0:
			groundHit.emit()

func reset():
	global_position = Vector2(0.0, -(SimManager.camHeight) / 2.0)

	vx = magnitude * cos(deg_to_rad(-launchAngle))
	vy = magnitude * sin(deg_to_rad(-launchAngle))

func getBallBottom():
	globalBallBottom = sprite.global_position.y + (sprite.texture.get_height() * sprite.global_scale.y) / 2.0


func _on_ui_new_angle(value: Variant) -> void:
	launchAngle = value
	
	SimManager.unpausable = true
	reset()


func _on_ui_new_mag(value: Variant) -> void:
	magnitude = value
	
	magnitude *= SimManager.PIXELS_PER_METER
	
	SimManager.unpausable = true
	reset()
	
