extends Control

var dy = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dy = $player.global_position.y - $obstacles.global_position.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var dx = $player.global_position.x - $obstacles.global_position.x
	$obstacles.rotation = -atan(dx/dy)
