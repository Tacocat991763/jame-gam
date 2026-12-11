extends Node2D

const SPEED: int = 800
@export var enemy: CharacterBody2D


func _process(delta: float) -> void:
	position += transform.x * SPEED * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.name == "Hitbox":
		var enemy = area.get_parent()

		if enemy.has_method("damage"):
			enemy.damage()
			queue_free()
