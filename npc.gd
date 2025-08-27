extends CharacterBody2D
const DIALOGUE = preload("res://dialogos/dialogue.dialogue")
var close_player = false
var player
var dialogue_active = false
var leche_dada = false
func _ready() -> void:
	$TextureRect.visible = false
	DialogueManager.dialogue_started.connect(dialogo_Activo)
	DialogueManager.dialogue_ended.connect(dialofo_desactivo)
	
func _process(delta: float) -> void:
	if not leche_dada:
		if close_player and Input.is_action_just_pressed("ui_up") and not dialogue_active and player.is_on_floor():
			DialogueManager.show_dialogue_balloon(DIALOGUE,"inicio")
			player.can_move = false
			leche_dada = true
	if leche_dada:
		if close_player and Input.is_action_just_pressed("ui_up") and not dialogue_active and player.is_on_floor():
			DialogueManager.show_dialogue_balloon(DIALOGUE,"tienda")
			player.can_move = false
#mostrar boton
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		$AnimatedSprite2D.play("default")
		$TextureRect.visible = true
		close_player = true
		player = body
#ocultar boton
func _on_area_2d_body_exited(body: Node2D) -> void:
	$AnimatedSprite2D.stop()
	$TextureRect.visible = false
	close_player = false
	
func dialogo_Activo(dialogue):
	dialogue_active = true

func dialofo_desactivo(dialogue):
	dialogue_active = false
	player.can_move = true

func dar_leche():
	print("leche dada")
	
func tienda():
	print("aoarece la interfaz de la tienda")
