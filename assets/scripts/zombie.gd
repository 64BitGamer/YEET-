extends CharacterBody2D

@onready var player_position = $"../Player"
@export var speed = 300.0
@onready var zombie_sprite = $ZombieSprite
@onready var is_ready = false
@onready var zombie = $"."
@onready var zombie_spawn_timer: Timer = $"../ZombieSpawnTimer"
var wait_time = 1
<<<<<<< HEAD:assets/scripts/zombie.gd

func _on_ready_up_timer_timeout() -> void:
=======
var timer_runs = 0
var timer_runs_needed = 10

func determine_wait_time():
	if timer_runs >= timer_runs_needed:
		wait_time *= .5
		timer_runs = 0
		timer_runs_needed += 10
		print("New spawn interval: ", wait_time)

func _on_ready_up_timer_timeout() -> void:
	determine_wait_time()
	zombie_spawn_timer.start(wait_time)
	timer_runs += 1
>>>>>>> parent of 1c9441b (1.0):scripts/zombie.gd
	
	if is_ready == false:
		is_ready = true
		zombie_sprite.play("run")

func _physics_process(_delta: float) -> void:
	var direction = (player_position.global_position - global_position).normalized()
	velocity = speed * direction
	
	if is_ready == true:
		move_and_slide()
	else:
		pass
