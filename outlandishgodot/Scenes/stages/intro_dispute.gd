extends Node2D

@onready var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
@onready var revise_card_scene: PackedScene = preload("res://Scenes/cards/ReviseCard.tscn")

@onready var hand: Hand = $Hand
@onready var toplay: Hand = $ToPlay

@export var current_cards: Hand 
@export var non_current_cards: Hand

# Called when the node enters the scene tree for the first time.
func _ready():
	toplay.add_card(hug_card_scene.instantiate())
	toplay.add_card(revise_card_scene.instantiate())
	hand.add_card(hug_card_scene.instantiate())
	hand.add_card(revise_card_scene.instantiate())
	hand.add_card(hug_card_scene.instantiate())
	hand.add_card(revise_card_scene.instantiate())
	current_cards = hand
	non_current_cards = toplay
	current_cards.set_current(true)
	non_current_cards.set_current(false)
	
func _input(event):
	if event.is_action_released("right_toggle"):
		current_cards.increment_selection("add")
	elif event.is_action_released("left_toggle"):
		current_cards.increment_selection("subtract")
	elif event.is_action_released("enter"):
		var tomove = current_cards.remove_card()
		non_current_cards.add_card(tomove)
	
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
			
		
		
		
	#elif event.is_action_pressed("view") and current_selected_card_index < hand.size() and current_selected_card_index >= 0:
		#hand[current_selected_card_index].z_index = 999
	#elif event.is_action_released("view") and hand[current_selected_card_index].z_index == 999:
		#for card_index in hand.size():
			#hand[card_index].z_index = card_index
	#print(current_selected_card_index)
