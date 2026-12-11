extends CharacterBody2D

const SPEED = 100.0
@onready var deck_owned: aDeck = $DeckOwned

func get_input():
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_dir * SPEED

func _physics_process(delta):
	get_input()
	move_and_collide(velocity * delta)
