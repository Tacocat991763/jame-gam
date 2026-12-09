extends Node2D

const SPEED: int = 800
@export var enemy: CharacterBody2D


func _process(delta: float) -> void:
	position += transform.x * SPEED * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body == %Sprite2D:
		enemy.EnemyHealth -= 5
