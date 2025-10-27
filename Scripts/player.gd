extends CharacterBody2D

@export var speed: float = 200.0
var can_move: bool = true

func _physics_process(delta: float) -> void:
	if not can_move:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	# Pega o input do jogador
	var input_direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed
	
	move_and_slide()
