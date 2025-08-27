extends CharacterBody2D
var close_player = false
var player
var gravedad = true
var jump = -300
var jump_again = true
func _ready() -> void:
	$AnimatedSprite2D.play("idle")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		close_player = true
		


func _physics_process(delta: float) -> void:
	if not is_on_floor() and gravedad:
		velocity += get_gravity() * delta
	if close_player and player.is_on_floor() and is_on_floor():
		$AnimatedSprite2D.play("empezar_accion")
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * 50
	if jump_again and is_on_floor() and close_player:
		velocity.y = jump
		jump_again = false	
		$Timer.wait_time = 2.0
		$Timer.start()
		
	if not close_player:
		jump_again = true
		$AnimatedSprite2D.play("idle")

	move_and_slide()


func _on_area_2d_body_exited(body: Node2D) -> void:
	close_player = false
	velocity = Vector2.ZERO
	



func _on_timer_timeout() -> void:
	jump_again = true
	
