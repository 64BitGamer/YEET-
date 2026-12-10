extends CharacterBody2D

var player_running = false
@export var speed: float = 350.0
@onready var animation_player = $Bat/BatSprite/AnimationPlayer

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
		animation_player.play("hit_up")
		await animation_player.animation_finished
		animation_player.play("RESET")
	elif Input.is_action_just_pressed("hit_down"):
		animation_player.play("hit_down")
		await animation_player.animation_finished
		animation_player.play("RESET")
	elif Input.is_action_just_pressed("hit_right"):
		animation_player.play("hit_right")
		await animation_player.animation_finished
		animation_player.play("RESET")
	elif Input.is_action_just_pressed("hit_left"):
		animation_player.play("hit_left")
		await animation_player.animation_finished
		animation_player.play("RESET")
