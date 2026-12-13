extends Node2D

@onready var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
@onready var hand: Hand = $Hand

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hand.add_card(make_card(hug_card_scene)) # Replace with function body.
	hand.add_card(make_card(hug_card_scene))
	hand.add_card(make_card(hug_card_scene))
	hand.add_card(make_card(hug_card_scene))
	hand.add_card(make_card(hug_card_scene))
	hand.add_card(make_card(hug_card_scene))
	hand.add_card(make_card(hug_card_scene))
	hand.add_card(make_card(hug_card_scene))
	hand.add_card(make_card(hug_card_scene))
	hand.add_card(make_card(hug_card_scene))
	hand.set_current(true)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func make_card(scene: PackedScene) -> Card:
	var card := scene.instantiate() as Card
	return card
	
func _input(event):
	if event.is_action_pressed("dpad"):
		get_tree().change_scene_to_file("res://Scenes/stages/demo.tscn")
	elif event.is_action_released("right_toggle"):
		hand.increment_selection("add")
	elif event.is_action_released("left_toggle"):
		hand.increment_selection("subtract")
	elif event.is_action_pressed("view"):
		hand.move_current_to_front()
	elif event.is_action_released("view"):
		hand.reset_ordering()
