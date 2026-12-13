extends CharacterBody2D

@export var player: CharacterBody2D

var speed = 200
var playerChase = false
var Player = null
<<<<<<< Updated upstream
var EnemyHealth = 3

func _process(delta: float) -> void:
	if playerChase:
		position += (player.position - position)/speed
	if EnemyHealth <= 0:
		hide()
=======
var EnemyHealth = 50
var EnemyDamage = 0
var killed = 0
@export var sprite_2d: AnimatedSprite2D



func _ready() -> void:
	Globals.kills = 0

func _process(delta: float) -> void:
	var movement = (player.position - position) / speed
	EnemyDamage = randi_range(1,11)
	if playerChase:
		position += movement
		if movement.x > 0:
			sprite_2d.play("Right")
		else: if movement.x < 0:
			sprite_2d.play("Left")
		else:
			sprite_2d.play("idle")

>>>>>>> Stashed changes

func _on_chase_area_body_entered(body: Node2D) -> void:
	player = body
	playerChase = true

func _on_chase_area_body_exited(body: Node2D) -> void:
	player = null
	playerChase = false


func _on_hitbox_body_entered(body: CharacterBody2D) -> void:
	$Timer.start()


func _on_timer_timeout() -> void:
	player.PlayerHealth -= 2
	$Timer.start()


func _on_hitbox_body_exited(body: Node2D) -> void:
	$Timer.stop()

func damage() -> void:
<<<<<<< Updated upstream
	EnemyHealth -= 1
=======
	EnemyHealth -= EnemyDamage
	if EnemyDamage == 11:
		Globals.speed = 20
	else:
		Globals.speed = 5
	var newDamage = DAMAGE_LABEL.instantiate() as Label
	newDamage.text = str(EnemyDamage)
	newDamage.global_position = $".".global_position + Vector2(-25,-70)
	get_tree().current_scene.call_deferred("add_child",newDamage)
>>>>>>> Stashed changes
	if EnemyHealth <= 0:
		queue_free()
