@tool
class_name Card extends Node2D

signal mouse_entered(card: Card)
signal mouse_exited(card: Card)

@export var card_name: String = "Card Name"
@export var card_dice: Array[int] = [0]
@export var card_image: Sprite2D
@export var card_ability: String
@export var card_trait: String

#@onready var cost_lbl: Label = $CostDisplay/CostLbl
#@onready var name_lbl: Label = $CardName/NameLbl
#@onready var description_lbl: Label = $CardDescription 
#@onready var base_sprite: Sprite2D = $BaseCardSprite

func _ready():
	set_card_values(card_name, card_dice, card_ability, card_trait)
	
func set_card_values(_name: String, _dice: Array[int], _ability: String, _trait: String):
	card_name = _name
	card_dice = _dice
	card_ability = _ability
	card_trait = _trait
		
#func highlight():
	#base_sprite.set_modulate(Color(1, 0.5, 0.1, 1))
#
#func unhighlight():
	#base_sprite.set_modulate(Color(1,1,1,1))

func activate():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_area_2d_mouse_entered():
	mouse_entered.emit(self)


func _on_area_2d_mouse_exited():
	mouse_exited.emit(self)


func _on_area_2d_input_event(viewport, event, shape_idx):
	pass # Replace with function body.
