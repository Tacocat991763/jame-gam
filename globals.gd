extends Node

signal killAdd(new_total)
var kills := 0
var speed = 5
func addKill():
	kills += 1 
	killAdd.emit(kills)
	if kills >= 8:
		get_tree().change_scene_to_file("res://win.tscn")
