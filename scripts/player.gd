extends CharacterBody2D

var player_running = false
@export var speed: float = 350.0

func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")

	velocity = direction * speed
	move_and_slide()

	if direction == Vector2.ZERO:
		$PlayerSprite.play("idle")
		var player_running = false
	else:
		$PlayerSprite.play("run")
		var player_running = true
		
	if Input.is_action_just_pressed("hit_up"):
		pass #CHANGE THIS
