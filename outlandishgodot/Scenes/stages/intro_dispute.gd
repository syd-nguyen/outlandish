extends Node2D

@onready var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
@onready var revise_card_scene: PackedScene = preload("res://Scenes/cards/ReviseCard.tscn")

@onready var hand: Hand = $Hand
@onready var toplay: Hand = $ToPlay
@onready var opponent: Character = $Opponent
@onready var drawDeck: aDeck = $DrawDeck
@onready var current_text: Label = $CurrentText

@export var current_cards: aDeck 
@export var non_current_cards: aDeck
@export var non_current_cards_2: aDeck


func _make_card(scene: PackedScene) -> Card:
	var card := scene.instantiate() as Card
	return card
	
# Called when the node enters the scene tree for the first time.
func _ready():
	toplay.add_card(_make_card(hug_card_scene))
	toplay.add_card(_make_card(hug_card_scene))
	hand.add_card(_make_card(hug_card_scene))
	hand.add_card(_make_card(revise_card_scene))
	hand.add_card(_make_card(hug_card_scene))
	hand.add_card(_make_card(revise_card_scene))
	drawDeck.add_card(_make_card(hug_card_scene))
	drawDeck.add_card(_make_card(revise_card_scene))
	drawDeck.add_card(_make_card(hug_card_scene))

	current_cards = hand
	non_current_cards = toplay
	non_current_cards_2 = drawDeck
	current_cards.set_current(true)
	non_current_cards.set_current(false)
	

	
func _input(event):
	
	# change selected card
	if event.is_action_released("right_toggle"):
		if current_cards.is_not_empty():
			current_cards.increment_selection("add")
	elif event.is_action_released("left_toggle"):
		if current_cards.is_not_empty():
			current_cards.increment_selection("subtract")
		
	# move card between hands with A
	elif event.is_action_released("enter"):
		if current_cards == drawDeck:
			var tomove = drawDeck.remove_card()
			hand.add_card(tomove)
		elif current_cards == hand:
			var tomove = hand.remove_card()
			toplay.add_card(tomove)
		else:
			var tomove = toplay.remove_card()
			hand.add_card(tomove)
		
		
	# change active hand with X
	elif event.is_action_pressed("toggle"):
		var was_current = current_cards
		current_cards = non_current_cards
		non_current_cards = non_current_cards_2
		non_current_cards_2 = was_current
		current_cards.set_current(true)
		non_current_cards.set_current(false)
		non_current_cards.set_current(false)
			
	# move current card to front with Y
	elif event.is_action_pressed("view") :
		if current_cards != drawDeck:
			current_cards.move_current_to_front()
	elif event.is_action_released("view"):
		if current_cards != drawDeck:
			current_cards.reset_ordering()
		
	# clear toplay cards with B
	elif event.is_action_pressed("submit"):
		if current_cards == toplay:
			var played_cards = toplay.clear()		
			var dmg = opponent.take_dmg(played_cards)
			print("damage done is ", dmg)
		
func _process(_delta):
	if current_cards == hand:
		current_text.set_text("hand")
	elif current_cards == toplay:
		current_text.set_text("to play")
	else:
		current_text.set_text("draw")
		
	
