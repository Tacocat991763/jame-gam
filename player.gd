extends CharacterBody2D


const SPEED = 300.0



func _process(delta: float) -> void:
	if Input.is_action_pressed("up"):
		position.y = position.y - 5 
	if Input.is_action_pressed("down"):
		position.y = position.y + 5 
	if Input.is_action_pressed("left"):
		position.x = position.x - 5 
	if Input.is_action_pressed("right"):
		position.x = position.x + 5 
	move_and_slide()
