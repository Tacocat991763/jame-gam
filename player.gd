extends CharacterBody2D
var pos = position.x
var flip = false
var speed = 10
@onready var sprite = $Sprite2D



func _process(delta: float) -> void:
	if Input.is_action_pressed("up"):
		position.y = position.y - speed 
		$Sprite2D/AnimatedSprite2D.play("walkBack")
	else: if Input.is_action_pressed("down"):
		position.y = position.y + speed 
		$Sprite2D/AnimatedSprite2D.play("walkFront")
	else: if Input.is_action_pressed("left"):
		position.x = position.x - speed 
		$Sprite2D/AnimatedSprite2D.play("walkLeft")
	else: if Input.is_action_pressed("right"):
		position.x = position.x + speed 
		$Sprite2D/AnimatedSprite2D.play("walkRight")
	else:
		$Sprite2D/AnimatedSprite2D.play("idle")
	move_and_slide()
	if get_global_mouse_position().x > position.x:
		sprite.flip_h = true
	else:
		sprite.flip_h = false
