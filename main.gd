extends Node2D

@export var ball: CharacterBody2D
@onready var cam = $Camera2D

@export var UI: CanvasLayer
@onready var angleInput = $root/inputs/angle/angleInput
@onready var magInput = $root/inputs/magnitude/magInput

const positionMarker = preload("res://scenes/position_marker.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cam.position.y -= SimManager.camHeight
	
	SimManager.resetSim.connect(clearMarkers)

func spawnMarker():
	var instance = positionMarker.instantiate()
	instance.add_to_group("positionMarkers")
	instance.position.x = ball.position.x
	instance.position.y = ball.position.y
	add_child(instance)

func clearMarkers():
	get_tree().call_group("positionMarkers", "queue_free")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	spawnMarker()


func _on_ui_new_angle(value: Variant) -> void:
	clearMarkers()


func _on_ui_new_mag(value: Variant) -> void:
	clearMarkers()
