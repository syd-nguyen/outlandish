@tool
class_name Hand extends aDeck

@export var hand_radius: int = 1000
@export var card_angle: float = -90
@export var angle_limit: float = 25
@export var max_card_spread_angle: float = 5

@onready var collision_shape: CollisionShape2D = $DebugShape

var hand: Array[Card] = []
var current_selected_card_index: int = 0

# ---- called by other scripts ----

func add_card(card: Card):
	hand.push_back(card)
	add_child(card)
	reposition_cards()
	
func remove_card() -> Card:
	var removed_card = remove_card_by_index(current_selected_card_index)
	return removed_card
	
func increment_selection(change: String):
	if change == "add" and current_selected_card_index < hand.size() - 1:
		current_selected_card_index += 1
	elif change == "subtract" and current_selected_card_index > 0:
		current_selected_card_index -= 1
	reposition_cards()
	
func move_current_to_front():
	if hand.size() != 0:
		hand[current_selected_card_index].z_index = 999

func reset_ordering():
	if hand.size() != 0:
		for card_index in hand.size():
			hand[card_index].z_index = card_index
		
func clear() -> Array[Card]:
	var removed_cards: Array[Card] = [] 
	for num_cards in hand.size():
		var removed_card = remove_card_by_index(0)
		removed_cards.append(removed_card)
	return removed_cards
		
func is_not_empty() -> bool:
	return hand.size() != 0
	
func get_size() -> int:
	return hand.size()
	
# ---- used only within this script ----

func remove_card_by_index(index: int) -> Card:
	var removing_card = hand[index]
	hand.remove_at(index)
	remove_child(removing_card)
	if is_not_empty() and index - 1 != -1:
		current_selected_card_index = index - 1
	elif index - 1 == -1:
		current_selected_card_index = 0
	else:
		current_selected_card_index = -1
	reposition_cards()
	return removing_card
	
func reposition_cards():
	var card_spread = min(angle_limit / hand.size(), max_card_spread_angle)
	var current_angle = -(card_spread * (hand.size() - 1))/2 - 90
	for card_index in hand.size():
		_update_card_transform(hand[card_index], current_angle, card_index)
		current_angle += card_spread
		
func get_card_position(angle_in_deg: float, index: int) -> Vector2:
	var x: float = hand_radius * cos(deg_to_rad(angle_in_deg))
	var y: float = hand_radius * sin(deg_to_rad(angle_in_deg))
	if index == current_selected_card_index and is_current: # move current selected card upwards
		y -= 50
	return Vector2(int(x), int(y))
	
func _update_card_transform(card: Node2D, angle_in_drag: float, index: int):
	card.set_position(get_card_position(angle_in_drag, index))
	card.set_rotation(deg_to_rad(angle_in_drag + 90))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	reposition_cards()
	# tool logic
	if (collision_shape.shape as CircleShape2D).radius != hand_radius:
		(collision_shape.shape as CircleShape2D).set_radius(hand_radius)
	
