extends Control

var main = preload("res://main.tscn")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	var scene = main.instantiate()
	Helper.dead = true
	get_tree().change_scene_to_node(scene)
