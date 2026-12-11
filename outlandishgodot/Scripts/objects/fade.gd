extends CanvasLayer

@onready var black_screen: ColorRect = $BlackScreen

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	black_screen.color.a = 0

func fade(target_alpha: float, duration: float):
	var tween = create_tween()
	tween.tween_property(black_screen, "color:a", target_alpha, duration)
	return tween
