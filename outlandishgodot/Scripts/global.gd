extends Node

var disputes_won: Array[String] = []

var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
var bribe_card_scene: PackedScene = preload("res://Scenes/cards/BribeCard.tscn")
var roast_card_scene: PackedScene = preload("res://Scenes/cards/RoastCard.tscn")
var testify_card_scene: PackedScene = preload("res://Scenes/cards/TestifyCard.tscn")

var card_options = {
	"hug": hug_card_scene,
	"bribe": bribe_card_scene,
	"roast": roast_card_scene,
	"testify": testify_card_scene
}

var player_deck_owned: Array[String] = ["hug", "hug", "hug"]
