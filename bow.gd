extends Node2D
@export var player: CharacterBody2D
const arrow = preload("res://arrow.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
@onready var arrowStart = $Marker2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees = wrap(rotation_degrees,0,360)
	if rotation_degrees > 90 and rotation_degrees < 270:
		scale.y = -1
	else:
		scale.y = 1
	
	if Input.is_action_just_pressed("shoot"):
		var arrow_instance = arrow.instantiate()
		get_tree().root.add_child(arrow_instance)
		arrow_instance.global_position = arrowStart.global_position
		arrow_instance.rotation = rotation
		
