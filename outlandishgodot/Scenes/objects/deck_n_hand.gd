extends Node2D

@onready var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
@onready var revise_card_scene: PackedScene = preload("res://Scenes/cards/ReviseCard.tscn")

@onready var spawn_point = $CanvasLayer/SpawnPoint
# @onready var hand: Hand = $CanvasLayer/Hand

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func _on_button_pressed():
	var hug_card = hug_card_scene.instantiate()
	spawn_point.add_child(hug_card)

func _on_button_2_pressed():
	var revise_card = revise_card_scene.instantiate()
	spawn_point.add_child(revise_card)
