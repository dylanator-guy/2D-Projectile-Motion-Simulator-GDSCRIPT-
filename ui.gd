extends CanvasLayer

@onready var angInput = $root/inputs/angle/angleInput
@onready var magInput = $root/inputs/magnitude/magInput

signal newAngle(value)
signal newMag(value)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	angInput.value_changed.connect(angleChanged)
	
	magInput.value_changed.connect(magChanged)

func angleChanged(value):
	newAngle.emit(value)

func magChanged(value):
	newMag.emit(value)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if SimManager.paused == true:
		$root/inputs.visible = true
	else:
		$root/inputs.visible = false
