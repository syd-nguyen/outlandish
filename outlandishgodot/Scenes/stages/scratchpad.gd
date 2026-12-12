extends Node2D

@onready var fade: CanvasLayer = $Fade

func _input(event):
	if event.is_action_pressed("enter"):
		fade.fade(1.0, 1.0)
