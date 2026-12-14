extends Control

@export var textlines: Array[String] = ['this is dialogue']
@export var changeto: String = "res://Scenes/stages/demo.tscn"
@export var auto_start: bool = true
@onready var dialog_text: Label = $DialogText
@onready var advance_icon: TextureRect = $AdvanceIcon

@export var is_skippable = false

var active = false
var dialog_lines: Array[String] = []
var current_line_index: int = 0
var dialog_is_done: bool = false

var typing_speed: float = 15
var typing_time: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if auto_start:
		start_dialog(textlines)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	show_advance_icon_if_applicable()
	
func set_active(val: bool):
	active = val


func start_dialog(lines: Array[String]):
	get_tree().paused = true
	dialog_lines = lines
	current_line_index = 0
	self.visible = true
	dialog_text.visible_characters = 0
	typing_time = 0
	dialog_text.text = dialog_lines[current_line_index]
	dialog_is_done = false
	while dialog_text.visible_characters < dialog_text.get_total_character_count():
		typing_time += get_process_delta_time()
		dialog_text.visible_characters = typing_speed * typing_time as int
		if get_tree() != null:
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
			if get_tree() != null:
				await get_tree().process_frame
		dialog_is_done = true
	else:
		get_tree().paused = false
		self.visible = false
		set_active(false)
		if changeto != "":
			get_tree().change_scene_to_file(changeto)

func not_active():
	return not active
	
func set_textlines(lines: Array[String]):
	self.textlines = lines
	
func show_advance_icon_if_applicable():
	if dialog_is_done:
		advance_icon.visible = true
	else:
		advance_icon.visible = false
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("enter"):
		if dialog_is_done or is_skippable:
			advance_dialog()
	
