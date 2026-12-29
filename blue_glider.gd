extends StaticBody2D
var bullets = []
var dead = false
var health = 0
var blasted = false
@onready var bulletScene = preload("res://bullet.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start(0.5)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	if !Helper.dead and !dead:
		var bulletInstance = bulletScene.instantiate()
		var spawn = $bulletSpawn.global_position
		bulletInstance.x = transform.y[0] * 10
		bulletInstance.y = transform.y[1] * 10
		bulletInstance.add_to_group("rivalBullets")
		bulletInstance.rotation_degrees = rotation_degrees
		$"../".add_child(bulletInstance)
		bulletInstance.global_position.x = spawn.x
		bulletInstance.global_position.y = spawn.y
		bullets.append(bulletInstance)
	


func _on_area_2d_area_entered(area: Area2D) -> void:
	
	if area.get_parent().is_in_group("bullets"):
		$health.value -= health
	if $health.value <= 0 and !blasted:
		$Sprite2D.visible = false
		$health.visible = false
		dead = true
		print(dead)
		$animate.visible = true
		$animate.play("default")
		blasted = true
	


func _on_animate_animation_finished() -> void:
	$animate.stop()
	$animate.visible = false
	
