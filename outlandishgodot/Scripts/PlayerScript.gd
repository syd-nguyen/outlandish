extends CharacterBody2D

const SPEED = 120.0
@onready var deck_owned: aDeck = $DeckOwned
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	animated_sprite.play("idle")
	
func get_input():
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * SPEED
	play_animation(input_dir)

func _physics_process(delta):
	get_input()
	move_and_collide(velocity * delta)
	
func play_animation(dir: Vector2):
	if dir.x > 0:
		animated_sprite.play("walk")
		animated_sprite.flip_h = false
	elif dir.x < 0:
		animated_sprite.play("walk")
		animated_sprite.flip_h = true
	else:
		animated_sprite.play("idle")
