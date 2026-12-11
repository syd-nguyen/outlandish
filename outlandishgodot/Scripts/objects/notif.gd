extends Node2D

@onready var notifs: VBoxContainer = $Notifs
@export var notif_scene: PackedScene = preload("res://Scenes/objects/notification.tscn")

func show_notif(message):
	var notif : Label = notif_scene.instantiate()
	notif.text = message
	notifs.add_child(notif)
 
	var tween : Tween = notif.create_tween()
	tween.tween_interval(2.5)
	tween.tween_callback(notif.queue_free)
