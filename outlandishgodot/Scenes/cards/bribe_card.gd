@tool
extends Card

func get_dmg():
	var total_roll = roll_dice()
	if total_roll >= card_dice_check:
		return 10
	else:
		return -5
