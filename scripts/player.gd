extends CharacterBody2D

var is_walking = false
@export var speed: float = 350.0

func _ready() -> void:
	return

func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	velocity = direction * speed
	move_and_slide()
