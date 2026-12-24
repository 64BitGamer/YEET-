extends CharacterBody2D

@export var speed: float = 350.0
@onready var bat_animation_player = $Bat/BatSprite/AnimationPlayer
var player_dead = false
var health = 3
var invincible = false
var survival_time: float = 0.0
@onready var health_bar = $HealthBar
@onready var canvas_layer = get_node("../CanvasLayer")
@onready var game_over = canvas_layer.get_node("GameOver")

func _process(delta: float) -> void:
	if player_dead == false:
		survival_time += delta
	
	if Input.is_action_just_pressed("reset") and player_dead == true:
			get_tree().reload_current_scene()
	
	if health == 3:
		health_bar.play("three")
	elif health == 2:
		health_bar.play("two")
	elif health == 1:
		health_bar.play("one")
	else:
		health_bar.play("zero")
		
	if player_dead == true:
		canvas_layer.layer = 1
		$"../CanvasLayer/GameOver".visible = true
		game_over.text = "Game Over! Press R to reset.\nSurvival Time: " + format_time(survival_time)

func _physics_process(_delta: float) -> void:
	if player_dead == false:
		var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")

		velocity = direction * speed
		move_and_slide()

		if direction == Vector2.ZERO:
			$PlayerSprite.play("idle")
		else:
			$PlayerSprite.play("run")


		var hit_direction = Vector2(
		int(Input.is_action_pressed("hit_right")) - int(Input.is_action_pressed("hit_left")),
		int(Input.is_action_pressed("hit_down")) - int(Input.is_action_pressed("hit_up")))

		if hit_direction == Vector2(1, -1):
			bat_animation_player.play("hit_up_right")
			await bat_animation_player.animation_finished
			bat_animation_player.play("RESET")
		elif hit_direction == Vector2(-1, -1):
			bat_animation_player.play("hit_up_left")
			await bat_animation_player.animation_finished
			bat_animation_player.play("RESET")
		elif hit_direction == Vector2(1, 1):
			bat_animation_player.play("hit_down_right")
			await bat_animation_player.animation_finished
			bat_animation_player.play("RESET")
		elif hit_direction == Vector2(-1, 1):
			bat_animation_player.play("hit_down_left")
			await bat_animation_player.animation_finished
			bat_animation_player.play("RESET")
		if Input.is_action_just_pressed("hit_up"):
			bat_animation_player.play("hit_up")
			await bat_animation_player.animation_finished
			bat_animation_player.play("RESET")
		elif Input.is_action_just_pressed("hit_down"):
			bat_animation_player.play("hit_down")
			await bat_animation_player.animation_finished
			bat_animation_player.play("RESET")
		elif Input.is_action_just_pressed("hit_right"):
			bat_animation_player.play("hit_right")
			await bat_animation_player.animation_finished
			bat_animation_player.play("RESET")
		elif Input.is_action_just_pressed("hit_left"):
			bat_animation_player.play("hit_left")
			await bat_animation_player.animation_finished
			bat_animation_player.play("RESET")
		

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("zombie"):
		body.queue_free()

func _on_hit_box_body_entered(body: Node2D) -> void:
	if body.is_in_group("zombie") and invincible == false:
		var zombie_animation = body.get_node("ZombieSprite")
		
		if zombie_animation.animation == "run":
			health -= 1
			invincible = true
			$HealthCooldown.start()
			if health <= 0:
				player_dead = true

func _on_health_cooldown_timeout() -> void:
	invincible = false

func format_time(time: float) -> String:
	var minutes = int(time) / 60
	var seconds = int(time) % 60

	return "%02d:%02d" % [minutes, seconds]
