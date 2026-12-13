extends Node

@onready var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
@onready var bribe_card_scene: PackedScene = preload("res://Scenes/cards/BribeCard.tscn")
var card_options = {
	"hug": hug_card_scene
}

var player_deck_owned: Array[String] = ["hug", "hug", "hug"]
