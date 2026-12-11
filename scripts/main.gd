extends Node2D

var zombie_scene = preload("res://scenes/zombie.tscn")
var zombie_spawn_postion = Vector2(1000, 1000)

func generate_position() -> void:
	zombie_spawn_postion = Vector2(randf_range(-1968.0, 1986.0), randf_range(-1968.0, 1986.0))

func _on_zombie_spawn_timer_timeout() -> void:
	var zombie = zombie_scene.instantiate()
	
	add_child(zombie)
	generate_position()
	zombie.global_position = zombie_spawn_postion
