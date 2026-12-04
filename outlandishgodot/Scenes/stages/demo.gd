extends Node2D

var area_active = false

func _input(event):
	if event.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file('res://Scenes/stages/dispute_stage.tscn')

func _on_area_2d_area_entered(_area: Area2D) -> void:
	area_active = true # Replace with function body.


func _on_area_2d_area_exited(_area: Area2D) -> void:
	area_active = false # Replace with function body.
