extends StaticBody2D
var bullets = []
@onready var bulletScene = preload("res://bullet.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start(0.5)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var bulletInstance = bulletScene.instantiate()
	var spawn = $bulletSpawn.global_position
	bulletInstance.x = transform.y[0] * 10
	bulletInstance.y = transform.y[1] * 10
	bulletInstance.rotation_degrees = rotation_degrees
	$"../".add_child(bulletInstance)
	bulletInstance.global_position.x = spawn.x
	bulletInstance.global_position.y = spawn.y
	bullets.append(bulletInstance)
	
