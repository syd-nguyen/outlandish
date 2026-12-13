extends Node2D

@onready var dialog_box: Control = $Dialog/DialogBox
@onready var dialog_text: Label = $Dialog/DialogBox/DialogText
@onready var advance_icon: TextureRect = $Dialog/DialogBox/AdvanceIcon

var dialog_lines: Array[String] = []
var current_line_index: int = 0
var dialog_is_done: bool = false # used so that you can't advance the dialog when it isn't done yet

var typing_speed: float = 10
var typing_time: float

func _ready() -> void:
	dialog_box.visible = false
	start_dialog(["game over. restart ?"])

func start_dialog(lines: Array[String]):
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
		if dialog_is_done:
			get_tree().change_scene_to_file("res://Scenes/mainmenu.tscn")

func show_advance_icon_if_applicable():
	if dialog_is_done:
		advance_icon.visible = true
	else:
		advance_icon.visible = false

func _process (_delta):
	show_advance_icon_if_applicable()
	
		
		
		
