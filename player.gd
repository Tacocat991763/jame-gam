extends CharacterBody2D
var pos = position.x
var flip = false
var speed = 5
var PlayerHealth = 10
@onready var sprite = $Sprite2D

func _ready() -> void:
	if get_tree().current_scene.scene_file_path == "res://Player_area.tscn":
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _process(delta: float) -> void:
	$Wheel/AnimationPlayer.play("spin")
	if get_tree().current_scene.scene_file_path == "res://death_screen.tscn":
		$AudioStreamPlayer2D.play()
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
		
	if PlayerHealth <= 0:
		get_tree().change_scene_to_file("res://death_screen.tscn")
