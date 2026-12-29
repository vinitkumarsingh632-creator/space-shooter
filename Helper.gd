extends Node
var x = 0
var y = 0
var wave = 0

var dead = false
var obstacles = [{
	"obs":2,
	"damage":2,
	"peerDamage":5,
	"config":[
		{
			"x":150,
			"y":60,
			"time":0.8
		},
		{
			"x":400,
			"y":60,
			"time":0.5
		}
	]
}]
var health = obstacles[wave].damage
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
