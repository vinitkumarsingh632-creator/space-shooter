extends Control

var obstacles = []
var destroyed = []
var dy = null
@onready var glider = preload("res://blue_glider.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$health.value = 100
	for i in Helper.obstacles[Helper.wave].config:
		var glide = glider.instantiate()
		glide.position.x = i.x
		$player.get_node("Timer").start(Helper.obstacles[Helper.wave].speed)
		glide.health = Helper.obstacles[Helper.wave].peerDamage
		glide.position.y = i.y
		add_child(glide)
		glide.get_node("Timer").start(i.time)
		obstacles.append(glide)
		
	#dy = $player.global_position.y - $obstacles.global_position.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pass
	for i in obstacles:
			if !i.dead:
				var dy = $player.global_position.y - i.global_position.y
				var dx = $player.global_position.x - i.global_position.x
				i.rotation = -atan(dx/dy)
			else:
				if destroyed.has(i):
					continue
				else:
					destroyed.append(i)
			if destroyed.size() == obstacles.size():
				Helper.win = true
				Helper.wave += 1
				get_tree().create_timer(2.0).timeout.connect(_timeout)
				

func _timeout():
	get_tree().reload_current_scene()
	Helper.win = false
func _on_area_2d_area_entered(area: Area2D) -> void:
	$health.value -= Helper.health
	if $health.value <= 0 and !Helper.dead:
		Helper.dead = true
		$player/Sprite2D.visible = false
		$player/animate.visible = true
		$player/animate.play("default")
		await $player/animate.animation_finished
		$player/animate.pause()
		$player.visible = false
