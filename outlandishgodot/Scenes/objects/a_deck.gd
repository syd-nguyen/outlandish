@tool
class_name aDeck extends Node2D

# 0 is the top of the deck
@export var deck: Array[Card] = []
var is_current: bool = false

# ---- called by other scripts ----

func add_card(card: Card):
	deck.append(card)
	add_child(card)

	
func remove_card() -> Card:
	var removed_card = remove_card_by_index(0)
	return removed_card
		
func clear() -> Array[Card]:
	var removed_cards: Array[Card] = [] 
	for num_cards in deck.size():
		var removed_card = remove_card_by_index(0)
		removed_cards.append(removed_card)
	return removed_cards
		
func is_not_empty() -> bool:
	return deck.size() != 0
	
func shuffle():
	deck.shuffle()
	
func get_size() -> int:
	return deck.size()
	
# ---- used only within this script ----

func remove_card_by_index(index: int) -> Card:
	var removing_card = deck[index]
	deck.remove_at(index)
	remove_child(removing_card)
	return removing_card
	
func set_current(val: bool):
	is_current = val
	
func redraw_cards():
	for card in deck:
		card.set_position(Vector2(0,0))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	redraw_cards()
	
# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	
