extends StaticBody2D
var bullets = []
var time = 0.0
@onready var bulletScene = preload("res://bullet.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start(0.3)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time = delta
	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if Input.is_action_pressed("ui_left"):
		position.x = move_toward(position.x,30,4)
	if Input.is_action_pressed("ui_right"):
		position.x = move_toward(position.x,1152-30,4)
	

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var relativeX = event.relative.x * time * 8.0
		rotation_degrees = clamp(rotation_degrees + relativeX,-60,60)

func _collided (area):
	print("ding")
func _on_timer_timeout() -> void:
	var bulletInstance = bulletScene.instantiate()
	var spawn = $bulletSpawn.global_position
	bulletInstance.x = -transform.y[0] * 10
	bulletInstance.y = -transform.y[1] * 10
	bulletInstance.get_node("Area2D").area_entered.connect(_collided.bind(bulletInstance))
	bulletInstance.rotation_degrees = rotation_degrees
	$"../".add_child(bulletInstance)
	bulletInstance.global_position.x = spawn.x
	bulletInstance.global_position.y = spawn.y
	
