extends Node

@onready  var camHeight = get_viewport().get_visible_rect().size.y
@onready var ui: CanvasLayer = $ui

var paused = true
var unpausable = true

const PIXELS_PER_METER: float = 100.0 # scaled to pixels/s^2

signal resetSim

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and unpausable:
		paused = not paused
	if event.is_action_pressed("reset"):
		paused = true
		unpausable = true
		resetSim.emit()

func _on_ball_ground_hit():
	paused = true
	unpausable = false
