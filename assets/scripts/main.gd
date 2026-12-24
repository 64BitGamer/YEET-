extends Node2D

var zombie_scene = preload("res://assets/scenes/zombie.tscn")
var zombie_spawn_postion = Vector2(1000, 1000)

var timer_runs = 0
@export var timer_runs_needed = 10

func generate_position() -> void:
	zombie_spawn_postion = Vector2(randf_range(-1968.0, 1986.0), randf_range(-1968.0, 1986.0))

func _on_zombie_spawn_timer_timeout() -> void:
	var zombie = zombie_scene.instantiate()
	
	add_child(zombie)
	generate_position()
	zombie.global_position = zombie_spawn_postion

func _on_zombie_spawn_rate_timer_timeout() -> void:
	timer_runs += 1
	print("Timer runs: ", timer_runs)
	
	if timer_runs >= timer_runs_needed:
		$ZombieSpawnTimer.wait_time *= 0.9
		$ZombieSpawnRateTimer.wait_time *= 0.9
		timer_runs = 0
		timer_runs_needed += 10
		print("Spawn timer: ", $ZombieSpawnTimer.wait_time)
