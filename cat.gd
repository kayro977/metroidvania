extends CharacterBody2D
var vida := 3
var speed = 200
var jump = -300
var dash_speed = 700
var gravedad = true
var dash_lock = true
var can_move = true
var dash = false	
func _physics_process(delta: float) -> void:
	# Gravedad
	if not is_on_floor() and gravedad:
			velocity += get_gravity() * delta
	var direction = Input.get_axis("ui_left", "ui_right")
	#dejar moverse
	if not can_move:
		velocity = Vector2.ZERO
		return
	# Salto
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump
	#dash
	if Input.is_action_just_pressed("ui_down")and dash_lock :
		$Timer.wait_time = 0.3
		$Timer.start()
		dash = true
		dash_lock = false
		gravedad = false
	
	if dash and can_move:
		velocity.y = 0
		if $AnimatedSprite2D.flip_h:
			velocity.x = - dash_speed
			$AnimatedSprite2D.play("dash")
			
		else:
			velocity.x = dash_speed
			$AnimatedSprite2D.play("dash")
			
		

	# Movimiento horizontal
	if direction and not dash:
		velocity.x = direction * speed
		$AnimatedSprite2D.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	# Aplicar movimiento
	move_and_slide()

	# Animaciones
	animaciones()
#maquina de estado
func animaciones():
	if not is_on_floor():
		if velocity.y < 0 and $AnimatedSprite2D.animation != "jump":
			$AnimatedSprite2D.play("jump")
		elif velocity.y > 0 and $AnimatedSprite2D.animation != "fall":
			$AnimatedSprite2D.play("fall")
	elif abs(velocity.x) > 0 and not dash:
		if $AnimatedSprite2D.animation != "run":
			$AnimatedSprite2D.play("run")
	else:
		if $AnimatedSprite2D.animation != "idle":
			$AnimatedSprite2D.play("idle")
	if dash:
		$AnimatedSprite2D.play("dash")

#coldow y reseteo de variables
func _on_timer_timeout() -> void:
	if dash:
		dash = false
		gravedad = true
		$Timer.wait_time = 1.0
		$Timer.start()
	else:
		dash_lock = true
