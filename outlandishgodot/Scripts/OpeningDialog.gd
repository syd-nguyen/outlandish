extends CanvasLayer

@onready var dialog_box: Control = $DialogBox
@onready var dialog_text: Label = $DialogBox/DialogText
@onready var advance_icon: TextureRect = $DialogBox/AdvanceIcon
@onready var fade: CanvasLayer = $Fade
@onready var intro_scene: PackedScene = preload("res://Scenes/stages/intro_dispute.tscn")

var debug = true
var dialog_lines: Array[String] = []
var current_line_index: int = 0
var dialog_is_done: bool = false # used so that you can't advance the dialog when it isn't done yet

var typing_speed: float = 15
var typing_time: float

func _ready() -> void:
	dialog_box.visible = false
	start_dialog(["welcome to a world worn and weathered", "it's been some time"])
	#start_dialog(["welcome to a world worn and weathered",
					#"it's been an age or so since the end of times",
					#"the world as it was is gone",
					#"and you miss it oh so dearly",
					#"alas, the sheltered insist on staying in",
					#"any claims you make, they dismiss as outlandish",
					#"but the truth is that the outlands are calling",
					#"it is time to begin again"])

func start_dialog(lines: Array[String]):
	get_tree().paused = true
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
	
func _input(event):
	if event.is_action_pressed("enter"):
		if debug:
			advance_dialog()
		elif dialog_is_done:
			advance_dialog()
	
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
		get_tree().paused = false
		dialog_box.visible = false
		fade_to_next()
		
func fade_to_next():
	# not sure why this isn't working nicely
	await fade.fade(1.0, 2.0).finished
	var intro = intro_scene.instantiate()
	add_child(intro)
	await fade.fade(0.0, 2.0).finished
	get_tree().change_scene_to_file("res://Scenes/stages/intro_dispute.tscn")

func show_advance_icon_if_applicable():
	if dialog_is_done:
		advance_icon.visible = true
	else:
		advance_icon.visible = false

func _process (_delta):
	show_advance_icon_if_applicable()
	
		
		
		
