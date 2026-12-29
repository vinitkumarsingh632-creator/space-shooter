extends StaticBody2D
var x = 0
var y = 0 


func _ready() -> void:
	pass



func _process(delta: float) -> void:
	
		position.x += x
		position.y += y
