extends Node2D

@onready var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
@onready var revise_card_scene: PackedScene = preload("res://Scenes/cards/ReviseCard.tscn")

@onready var hand: Hand = $Hand
@onready var toplay: Hand = $ToPlay
@onready var opponent: Character = $Opponent

@export var current_cards: Hand 
@export var non_current_cards: Hand

func _make_card(scene: PackedScene) -> Card:
	var card := scene.instantiate() as Card
	return card
	
# Called when the node enters the scene tree for the first time.
func _ready():
	toplay.add_card(_make_card(hug_card_scene))
	toplay.add_card(_make_card(hug_card_scene))
	hand.add_card(_make_card(hug_card_scene))
	hand.add_card(_make_card(hug_card_scene))
	hand.add_card(_make_card(hug_card_scene))
	hand.add_card(_make_card(hug_card_scene))

	current_cards = hand
	non_current_cards = toplay
	current_cards.set_current(true)
	non_current_cards.set_current(false)
	

	
func _input(event):
	
	# change selected card
	if event.is_action_released("right_toggle"):
		current_cards.increment_selection("add")
	elif event.is_action_released("left_toggle"):
		current_cards.increment_selection("subtract")
		
	# move card between hands
	elif event.is_action_released("enter"):
		var tomove = current_cards.remove_card()
		non_current_cards.add_card(tomove)
		
	# change active hand
	elif event.is_action_pressed("toggle"):
		if current_cards == hand:
			current_cards = toplay
			non_current_cards = hand
			current_cards.set_current(true)
			hand.set_current(false)
		else:
			current_cards = hand
			non_current_cards = toplay
			current_cards.set_current(true)
			toplay.set_current(false)
			
	# move current card to front
	elif event.is_action_pressed("view") :
		current_cards.move_current_to_front()
	elif event.is_action_released("view"):
		current_cards.reset_ordering()
		
	# clear toplay cards
	elif event.is_action_pressed("submit"):
		var played_cards = toplay.clear()		
		var dmg = opponent.take_dmg(played_cards)
		print("damage done is ", dmg)
	
