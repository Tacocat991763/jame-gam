extends CharacterBody2D


var speed = 25
var playerChase = false
var player = null

func _process(delta: float) -> void:
	if playerChase:
		position += (player.position - position)/speed

func _on_chase_area_body_entered(body: Node2D) -> void:
	player = body
	playerChase = true

func _on_chase_area_body_exited(body: Node2D) -> void:
	player = null
	playerChase = false
