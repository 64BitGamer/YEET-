extends CharacterBody2D

@onready var player_position = $"../Player"
@export var speed = 300.0


func _physics_process(_delta: float) -> void:
	var direction = (player_position.global_position - global_position).normalized()
	velocity = speed * direction
	
	move_and_slide()
