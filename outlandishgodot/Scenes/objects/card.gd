@tool
class_name Card extends Node2D

@export var card_name: String = "Card Name"
@export var card_dice: Array[int] = [0]
@export var card_dice_check: int = 2
@export var card_dice_dmg: Array[int] = [0]
@export var card_image: Sprite2D
@export var card_ability: String
@export var card_trait: String

func _ready():
	set_card_values(card_name, card_dice, card_dice_check, card_dice_dmg, card_ability, card_trait)
	
func set_card_values(_name: String, _dice: Array[int], _dice_check: int, _dice_dmg: Array[int], _ability: String, _trait: String):
	card_name = _name
	card_dice = _dice
	card_dice_check = _dice_check
	card_dice_dmg = _dice_dmg
	card_ability = _ability
	card_trait = _trait
	
func roll_dice() -> int:
	var dice_total = 0
	for die in card_dice:
		dice_total += randi() % (die + 1) + 1
	return dice_total
	
func get_dmg() -> int:
	if card_ability == "none":
		var total_roll = roll_dice()
		print("total roll is ", total_roll)
		if total_roll >= card_dice_check:
			return total_roll * card_dice_dmg[0]
		else:
			return total_roll * card_dice_dmg[1]
	else:
		return 0
