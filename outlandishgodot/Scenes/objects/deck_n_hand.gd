extends Node2D

@onready var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
@onready var revise_card_scene: PackedScene = preload("res://Scenes/cards/ReviseCard.tscn")

@onready var hand: Hand = $CanvasLayer/Hand

# Called when the node enters the scene tree for the first time.
func _ready():
	hand.add_card(hug_card_scene.instantiate())
	hand.add_card(revise_card_scene.instantiate())
	hand.add_card(hug_card_scene.instantiate())
	hand.add_card(revise_card_scene.instantiate())
	hand.add_card(hug_card_scene.instantiate())
	hand.add_card(revise_card_scene.instantiate())

func _on_button_pressed():
	var hug_card = hug_card_scene.instantiate()
	hand.add_card(hug_card)

func _on_button_2_pressed():
	var revise_card = revise_card_scene.instantiate()
	hand.add_card(revise_card)
