extends Control
var retry = false
var obstacles = []
var destroyed = []
var dy = null
@onready var glider = preload("res://blue_glider.tscn")
@onready var green = preload("res://green_obstacles.tscn")
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$health.value = 100
	$Label.text = Helper.obstacles[Helper.wave].text
	for i in Helper.obstacles[Helper.wave].config:
		var glide = null
		if Helper.wave != 3:
			glide = glider.instantiate()
		else:
			glide = green.instantiate()
		glide.position.x = i.x

		$player.get_node("Timer").start(Helper.obstacles[Helper.wave].speed)
		glide.health = Helper.obstacles[Helper.wave].peerDamage
		glide.position.y = i.y
		add_child(glide)
		glide.get_node("Timer").start(i.time)
		obstacles.append(glide)
		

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
	if Helper.wave < 4:
		get_tree().reload_current_scene()
		Helper.win = false
		Helper.dead = true
	else:
		$Label.text ="You have completed all levels."
		$Label.visible = true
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
		$Label.text = "You can retry"
		$Button.text = "RETRY"
		$Button.visible = true
		$Label.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		retry = true
		


func _on_button_pressed() -> void:
	if !retry:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		Helper.dead = false
		$Label.visible = false
		$Button.visible = false
	else:
		get_tree().reload_current_scene()
	
