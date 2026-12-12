extends CharacterBody2D

@export var player: CharacterBody2D
const DAMAGE_LABEL = preload("res://damage_label.tscn")
signal kill
var speed = 50
var playerChase = false
var Player = null
var EnemyHealth = 50
var EnemyDamage = 0
var killed = 0

func _ready() -> void:
	Globals.kills = 0

func _process(delta: float) -> void:
	EnemyDamage = randi_range(1,11)
	if playerChase:
		position += (player.position - position)/speed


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
	EnemyHealth -= EnemyDamage
	if EnemyDamage == 11:
		player.speed = 20
	else:
		player.speed = 5
	var newDamage = DAMAGE_LABEL.instantiate() as Label
	newDamage.text = str(EnemyDamage)
	newDamage.global_position = $".".global_position + Vector2(-25,-70)
	get_tree().current_scene.call_deferred("add_child",newDamage)
	if EnemyHealth <= 0:
		kill.emit()
		Globals.addKill()
		queue_free()
	
