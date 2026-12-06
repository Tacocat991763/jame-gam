extends CharacterBody2D
var pos = position.x
var flip = false

@onready var sprite = $Sprite2D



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
	if get_global_mouse_position().x > position.x:
		sprite.flip_h = true
	else:
		sprite.flip_h = false
