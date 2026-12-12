@tool
class_name Character extends Node2D

@export var max_health: int = 50
var health: int = 20

func set_health_values(_health: int, _max_health: int):
	max_health = _max_health
	health = _health

func update_health_bar():
	if ($HealthBar as ProgressBar).max_value != max_health:
		($HealthBar as ProgressBar).max_value = max_health
	if ($HealthBar as ProgressBar).value != health:
		($HealthBar as ProgressBar).value = health
		
func take_dmg(cards) -> int:
	var total_dmg = 0
	for card in cards:
		var dmg = card.get_dmg()
		total_dmg += dmg
	health -= total_dmg
	return total_dmg
	
func take_dmg_amt(amt: int) -> int:
	health -= amt
	return amt
	
func reset():
	health = max_health

# Called when the node enters the scene tree for the first time.
func _ready():
	reset()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	update_health_bar()
