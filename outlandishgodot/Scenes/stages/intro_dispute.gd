extends Node2D

#to do:
	#- add max hand limit and max to play limit
	#- add tutorial prompts for intro dispute
	#// add visual feedback for things ( ie. damage ) happening
	#- add pathos/logos/ethos into code
	#- code player inventory / deck
	#// code shuffle of discard and put into draw
	#// make drawing happen automatically
	#- make cards with abilities do their abiltiies
@onready var hug_card_scene: PackedScene = preload("res://Scenes/cards/HugCard.tscn")
@onready var revise_card_scene: PackedScene = preload("res://Scenes/cards/ReviseCard.tscn")

@onready var notifs = $Notif

@onready var hand: Hand = $Hand
@onready var toplay: Hand = $ToPlay
@onready var drawDeck: aDeck = $DrawDeck
@onready var discardDeck: aDeck = $DiscardDeck

@onready var dialog_box: Control = $Dialog/DialogBox
@onready var dialog_text: Label = $Dialog/DialogBox/DialogText
@onready var advance_icon: TextureRect = $Dialog/DialogBox/AdvanceIcon
@onready var dialog_dimmer: ColorRect = $Dialog/DialogDimmer

@onready var opponent: Character = $Opponent
@onready var player: Character = $Player

@onready var current_deck_text: Label = $CurrentDeckText
@onready var current_turn_text: Label = $CurrentTurnText

@onready var game_controller: GameController = $GameController

@export var current_cards: aDeck 
@export var non_current_cards: aDeck
@export var non_current_cards_2: aDeck

var in_dialog: bool = true
var dialog_lines: Array[String] = []
var current_line_index: int = 0
var dialog_is_done: bool = false
var typing_speed: float = 15
var typing_time: float

var hand_limit = 2 
var toplay_limit = 1

func _make_card(scene: PackedScene) -> Card:
	var card := scene.instantiate() as Card
	return card
	

func start_dialog(lines: Array[String]):
	dialog_dimmer.visible = true
	dialog_lines = lines
	current_line_index = 0
	dialog_box.visible = true
	dialog_text.visible_characters = 0
	typing_time = 0
	dialog_text.text = dialog_lines[current_line_index]
	dialog_is_done = false
	while dialog_text.visible_characters < dialog_text.get_total_character_count():
		typing_time += get_process_delta_time()
		dialog_text.visible_characters = typing_speed * typing_time as int
		await get_tree().process_frame
	dialog_is_done = true
	
func advance_dialog():
	if current_line_index < dialog_lines.size() - 1:
		current_line_index += 1
		dialog_text.visible_characters = 0
		typing_time = 0
		dialog_text.text = dialog_lines[current_line_index]
		dialog_is_done = false
		while dialog_text.visible_characters < dialog_text.get_total_character_count():
			typing_time += get_process_delta_time()
			dialog_text.visible_characters = typing_speed * typing_time as int
			await get_tree().process_frame
		dialog_is_done = true
	else:
		dialog_dimmer.visible = false
		dialog_box.visible = false
		in_dialog = false
	
# Called when the node enters the scene tree for the first time.
func _ready():
	
	in_dialog = true
	
	start_dialog(['you have entered a dispute !',
				'your goal is to convince Markus',
				'that The Outlands are worth adventuring into',
				'using your stratgies, you have to wear down his skeptibility',
				'but ! you have to do so before he wears down your credibility',
				'the cards below are your hand',
				"and the cards above are the cards you're about to play",
				'the cards to the left are your draw pile',
				'and the discard pile will be on the right',
				'the controls are along the top',
				"and the top right tells you what's going on as it happens",
				"at the beginning of each turn, you'll draw up to three cards",
				'that should be enough to get you started !',
				'good luck and godspeed !!'])
	toplay.add_card(_make_card(hug_card_scene))
	toplay.add_card(_make_card(hug_card_scene))
	hand.add_card(_make_card(hug_card_scene))
	drawDeck.add_card(_make_card(hug_card_scene))

	current_cards = hand
	non_current_cards = toplay
	non_current_cards_2 = drawDeck
	current_cards.set_current(true)
	non_current_cards.set_current(false)
	
	game_controller.current_state = GameController.GameState.PLAYER_TURN
	
func is_player_turn() -> bool:
	return 	game_controller.current_state == GameController.GameState.PLAYER_TURN

func is_enemy_turn() -> bool:
	return 	game_controller.current_state == GameController.GameState.ENEMY_TURN


func move_card(from, to):
	var tomove = from.remove_card()
	to.add_card(tomove)
	
func _input(event):
	
	# change selected card
	if event.is_action_released("right_toggle") and is_player_turn():
		if current_cards.is_not_empty() and current_cards != drawDeck:
			current_cards.increment_selection("add")
	elif event.is_action_released("left_toggle") and is_player_turn():
		if current_cards.is_not_empty() and current_cards != drawDeck:
			current_cards.increment_selection("subtract")
		
	# move card between hands with A
	elif event.is_action_released("enter") and in_dialog:
		advance_dialog()
	elif event.is_action_released("enter") and is_player_turn():
		if current_cards == drawDeck:
			if current_cards.deck.size() != 0:
				move_card(drawDeck, hand)
		elif current_cards == hand and current_cards.hand.size() != 0:
				if toplay.get_size() < toplay_limit:
					move_card(hand, toplay)
				else:
					notifs.show_notif("at limit for stage")
		elif current_cards.hand.size() != 0:
			var tomove = toplay.remove_card()
			hand.add_card(tomove)
		
		
	# change active hand with X
	elif event.is_action_pressed("toggle") and is_player_turn():
		var was_current = current_cards
		current_cards = non_current_cards
		non_current_cards = non_current_cards_2
		non_current_cards_2 = was_current
		current_cards.set_current(true)
		non_current_cards.set_current(false)
		non_current_cards_2.set_current(false)
		if current_cards == drawDeck:
			notifs.show_notif("changed to draw deck")
		elif current_cards == hand:
			notifs.show_notif("changed to hand")
		else:
			notifs.show_notif("changed to cards to play")
			
	# move current card to front with Y
	elif event.is_action_pressed("view") and is_player_turn():
		if current_cards != drawDeck:
			current_cards.move_current_to_front()
	elif event.is_action_released("view") and is_player_turn():
		if current_cards != drawDeck:
			current_cards.reset_ordering()
		
	# clear toplay cards with B
	elif event.is_action_pressed("submit"):
		if is_player_turn():

			if toplay.hand.size() != 0:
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
					game_controller.current_state = GameController.GameState.VICTORY
					notifs.show_notif("VICTORY!!")
				else:
					game_controller.current_state = GameController.GameState.ENEMY_TURN
					notifs.show_notif("opponent turn now")
			else:
				notifs.show_notif("must play at least one card")
			
		elif is_enemy_turn():
			
			player.take_dmg_amt(20)
			notifs.show_notif("opponent does 20 damage")
			if player.health <= 0:
				game_controller.current_state = GameController.GameState.GAMEOVER
				notifs.show_notif("GAME OVER.")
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
						var notif = "player drew " + str(drew) + " cards"
						notifs.show_notif(notif)
	
func show_advance_icon_if_applicable():
	if dialog_is_done and in_dialog:
		advance_icon.visible = true
	else:
		advance_icon.visible = false

func _process(_delta):	
	show_advance_icon_if_applicable()
	# show player selected hand
	if current_cards == hand:
		current_deck_text.set_text("hand")
	elif current_cards == toplay:
		current_deck_text.set_text("to play")
	else:
		current_deck_text.set_text("draw")
		
	
	# show player selected hand
	if is_player_turn():
		current_turn_text.set_text("player")
	elif is_enemy_turn():
		current_turn_text.set_text("opponent")
	elif game_controller.current_state == GameController.GameState.VICTORY:
		current_turn_text.set_text("victory")
	elif player.health <= 0:
		game_controller.current_state = GameController.GameState.GAMEOVER
		current_turn_text.set_text("defeat")
		
		
		
	
