extends Node

@onready var fade: CanvasLayer = $Fade
@onready var opening_dialog_scene: PackedScene = preload("res://Scenes/stages/opening_dialog_2.tscn")

func _on_start_pressed() -> void:
	fade.fade(1.0, 1.0)
	get_tree().change_scene_to_file("res://Scenes/stages/opening_dialog_2.tscn")

func _input(event):
	if event.is_action_pressed("enter"):
		#await fade.fade(1.0, 2.0).finished
		#var opening_dialog = opening_dialog_scene.instantiate()
		#add_child(opening_dialog)
		#await fade.fade(0.0, 2.0).finished
		#print("got here")
		get_tree().change_scene_to_file("res://Scenes/stages/opening_dialog_2.tscn")
	
