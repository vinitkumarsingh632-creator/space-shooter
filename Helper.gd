extends Node
var x = 0
var y = 0
var wave = 0
var win = false
var dead = false
var obstacles = [{
	"obs":2,
	"text":"Welcome to Level 1",
	"damage":2,
	"peerDamage":5,
	"speed":0.3,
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
}
,
{
	"obs":4,
	"damage":2,
	"text":"Welcome to Level 2",
	"peerDamage":5,
	"speed":0.25,
	"config":[
		{
			"x":150,
			"y":60,
			"time":0.8
		},
		{
			"x":300,
			"y":60,
			"time":1
		},
		{
			"x":500,
			"y":60,
			"time":0.5
		},
		{
			"x":800,
			"y":60,
			"time":1
		}
	],
	
	
},
{
	
	"obs":4,
	"damage":2,
	"text":"Welcome to Level 3",
	"peerDamage":5,
	"speed":0.15,
	"config":[
		{
			"x":100,
			"y":60,
			"time":0.8
		},
		{
			"x":400,
			"y":60,
			"time":0.3
		},
		{
			"x":700,
			"y":60,
			"time":0.5
		},
		{
			"x":1000,
			"y":60,
			"time":1
		}
	],
},
{
	
	"obs":1,
	"damage":1,
	"text":"Welcome to Boss Level",
	"peerDamage":2,
	"speed":0.19,
	"config":[
		{
			"x":50,
			"y":60,
			"time":0.1
		}]
		
}]
var health = obstacles[wave].damage

func _ready() -> void:
	pass 



func _process(delta: float) -> void:
	pass
