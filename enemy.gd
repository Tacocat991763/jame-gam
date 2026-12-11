extends CharacterBody2D

@export var player: CharacterBody2D

var speed = 200
var playerChase = false
var Player = null
var EnemyHealth = 3

func _process(delta: float) -> void:
	if playerChase:
		position += (player.position - position)/speed
	if EnemyHealth <= 0:
		hide()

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
	EnemyHealth -= 1
	if EnemyHealth <= 0:
		queue_free()
