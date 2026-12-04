extends CanvasLayer

@onready var dialog_box: Control = $DialogBox
@onready var dialog_text: Label = $DialogBox/DialogText

var dialog_lines: Array[String] = []
var current_line_index: int = 0
var is_dialog_active: bool = false

var typing_speed: float = 15
var typing_time: float

func _ready() -> void:
	dialog_box.visible = false
	start_dialog(["welcome to a world worn and weathered [space]",
					"it's been an age or so since the end of times",
					"the world as it was is gone",
					"and you miss it",
					"alas, the sheltered insist on staying in",
					"any claims you make, they dismiss as outlandish",
					"but the truth is that the outlands are calling",
					"it is time to begin again"])

func start_dialog(lines: Array[String]):
	get_tree().paused = true
	dialog_lines = lines
	current_line_index = 0
	is_dialog_active = true
	dialog_box.visible = true
	dialog_text.visible_characters = 0
	typing_time = 0
	dialog_text.text = dialog_lines[current_line_index]
	while dialog_text.visible_characters < dialog_text.get_total_character_count():
		typing_time += get_process_delta_time()
		dialog_text.visible_characters = typing_speed * typing_time as int
		await get_tree().process_frame
	
func _input(event):
	if not is_dialog_active:
		return
	if event.is_action_pressed("ui_accept"):
		advance_dialog()
	
func advance_dialog():
	if current_line_index < dialog_lines.size() - 1:
		current_line_index += 1
		dialog_text.visible_characters = 0
		typing_time = 0
		dialog_text.text = dialog_lines[current_line_index]
		while dialog_text.visible_characters < dialog_text.get_total_character_count():
			typing_time += get_process_delta_time()
			dialog_text.visible_characters = typing_speed * typing_time as int
			await get_tree().process_frame
	else:
		get_tree().paused = false
		is_dialog_active = false
		dialog_box.visible = false
		get_tree().change_scene_to_file("res://Scenes/stages/demo.tscn")

		
		
		
