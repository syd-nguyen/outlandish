extends Node2D

@export var winscene: String = "res://Scenes/stages/markus_victory.tscn"
@export var onwin: Array[String] = []
@export var lines_for_dialog: Array[String] = []
@export var oppmaxhealth: int = 40
@export var oppdmg: int = 10
@export var hand_limit: int = 3
@export var toplay_limit: int = 2

@onready var notifs = $Notif
@onready var dialog_box = $CanvasLayer/DialogBox

@onready var hand: Hand = $Hand
@onready var toplay: Hand = $ToPlay
@onready var drawDeck: aDeck = $DrawDeck
@onready var discardDeck: aDeck = $DiscardDeck

@onready var opponent: Character = $Opponent
@onready var opponent_sprite: AnimatedSprite2D = $Opponent/AnimatedSprite2D
@onready var player: Character = $Player
@onready var player_sprite: AnimatedSprite2D = $Player/AnimatedSprite2D

@onready var current_deck_text: Label = $CurrentDeckText
@onready var current_turn_text: Label = $CurrentTurnText

@onready var game_controller: GameController = $GameController

var current_cards: aDeck 
var non_current_cards: aDeck

# ----- ready, process, and input -----

func _ready():
	dialog_box.set_active(true)
	dialog_box.start_dialog(lines_for_dialog)
	dialog_box.grab_focus()	
	player_sprite.flip_h = true
	opponent.set_health_values(oppmaxhealth, oppmaxhealth)
	
	for card_name in Global.player_deck_owned:
		var card_scene = Global.card_options[card_name]
		drawDeck.add_card(make_card(card_scene))
	for i in range(hand_limit):
		move_card(drawDeck, hand)

	current_cards = hand
	non_current_cards = toplay
	current_cards.set_current(true)
	non_current_cards.set_current(false)
	
	game_controller.current_state = GameController.GameState.PLAYER_TURN
	
func _process(_delta):	
	if dialog_box.not_active():
		player_sprite.play("default")
		opponent_sprite.play("default")
	
func _input(event):
	
	# change selected card
	if event.is_action_released("right_toggle") and is_player_turn():
		if current_cards.is_not_empty():
			current_cards.increment_selection("add")
	elif event.is_action_released("left_toggle") and is_player_turn():
		if current_cards.is_not_empty():
			current_cards.increment_selection("subtract")
		
	# move card between hands with A
	elif event.is_action_released("enter") and is_player_turn():
		if current_cards == hand and current_cards.hand.size() != 0:
			# move from hand to toplay if not at limit
				if toplay.get_size() < toplay_limit:
					move_card(hand, toplay)
				else:
					var notif = "at limit of " + str(toplay_limit) + " cards"
					notifs.show_notif(notif)
			# otherwise move from to play to hand
		elif current_cards.hand.size() != 0:
			move_card(toplay, hand)
		
		
	# change active hand with X
	elif event.is_action_pressed("toggle") and is_player_turn():
		var was_current = current_cards
		current_cards = non_current_cards
		non_current_cards = was_current
		current_cards.set_current(true)
		non_current_cards.set_current(false)
		if current_cards == hand:
			notifs.show_notif("changed to hand")
		else:
			notifs.show_notif("changed to cards to play")
			
	# move current card to front with Y
	elif event.is_action_pressed("view") and is_player_turn():
		if current_cards.get_size() != 0:
			current_cards.move_current_to_front()
	elif event.is_action_released("view") and is_player_turn():
		if current_cards.get_size() != 0:
			current_cards.reset_ordering()
		
	# clear toplay cards with B
	elif event.is_action_pressed("submit"):
		if is_player_turn():

			if toplay.hand.size() == 0:
				notifs.show_notif("must play at least 1 card")
			else:
				# clear played cards
				var played_cards = toplay.clear()		
				var dmg = opponent.take_dmg(played_cards)
				for card in played_cards:
					discardDeck.add_card(card)
				# display damage info
				print("damage done is ", dmg)
				var notif = "player does " + str(dmg) + " damage"
				notifs.show_notif(notif)
				# end game or switch to opponent turn
				if opponent.health <= 0:
					handle_victory()
				else:
					game_controller.current_state = GameController.GameState.ENEMY_TURN
					notifs.show_notif("opponent turn now")
					await get_tree().create_timer(2.0).timeout
					player.take_dmg_amt(oppdmg)
					notifs.show_notif("opponent does 5 damage")
					if player.health <= 0:
						handle_defeat()
					else:
						game_controller.current_state = GameController.GameState.PLAYER_TURN
						notifs.show_notif("player turn now")
						var drew = 0
						while hand.get_size() < hand_limit:
							if drawDeck.get_size() != 0:
								# draw up to hand size
								move_card(drawDeck, hand)
							else:
								# reshuffle the discard pile if necessary
								discardDeck.shuffle()
								while discardDeck.get_size() > 0:
									move_card(discardDeck, drawDeck)
								notifs.show_notif("reshuffled discard into draw")
								# then redraw
								move_card(drawDeck, hand)
							drew += 1
						# show notification
						if drew != 0:
							if drew == 1:
								notifs.show_notif("player drew 1 card")
							else:
								var notif2 = "player drew " + str(drew) + " cards"
								notifs.show_notif(notif2)
			
			
			

# ----- helper methods in this class only -----

func is_player_turn() -> bool:
	return 	game_controller.current_state == GameController.GameState.PLAYER_TURN

func is_enemy_turn() -> bool:
	return 	game_controller.current_state == GameController.GameState.ENEMY_TURN
	
func make_card(scene: PackedScene) -> Card:
	var card := scene.instantiate() as Card
	return card
	
func move_card(from, to):
	var tomove = from.remove_card()
	to.add_card(tomove)

func handle_victory():
	game_controller.current_state = GameController.GameState.VICTORY
	notifs.show_notif("VICTORY!!")
	Global.player_deck_owned += onwin
	if not Global.disputes_won.has("danny"):
		Global.disputes_won.append("danny")
	get_tree().change_scene_to_file(winscene)
	
	
func handle_defeat():
	game_controller.current_state = GameController.GameState.GAMEOVER
	notifs.show_notif("GAME OVER.")
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://Scenes/stages/gameover.tscn")
	
	
