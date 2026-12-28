extends StaticBody2D

var time = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time = delta
	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var relativeX = event.relative.x * time * 8.0
		rotation_degrees = clamp(rotation_degrees + relativeX,-90,90)
