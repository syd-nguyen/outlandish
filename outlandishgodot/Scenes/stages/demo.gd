extends Node2D

var area_active = false

func _input(event):
#	if event.is_action_pressed("ui_accept"):
#		$clickaudio.play()
#		get_tree().change_scene_to_file('res://Scenes/stages/dispute_stage.tscn')
	if event.is_action_pressed("dpad"):
		$clickaudio.play()
		get_tree().change_scene_to_file("res://Scenes/cards/cardviewer.tscn")

func _on_area_2d_area_entered(_area: Area2D) -> void:
	area_active = true # Replace with function body.


func _on_area_2d_area_exited(_area: Area2D) -> void:
	area_active = false # Replace with function body.

func _ready() -> void:
	# Connect NPC interaction signals
	for npc in get_tree().get_nodes_in_group("npcs"):
		npc.interacted.connect(_on_npc_interacted)


func _on_npc_interacted(npc: NPC) -> void:
	$clickaudio.play()
	if npc.npc_data:
		if npc.npc_data.threshold <= Global.disputes_won.size():
			get_tree().change_scene_to_file(npc.npc_data.dispute_scene)
	#var player := get_tree().get_first_node_in_group("player")
	#if player and player.has_method("start_interaction"):
	#	player.start_interaction()

	#if npc.npc_data:
	#	for line in npc.npc_data.dialogue_lines:
	#		print(npc.npc_data.display_name + ": " + line)

	# End interaction after a short delay (placeholder)
	#await get_tree().create_timer(0.5).timeout
	#if player and player.has_method("end_interaction"):
	#	player.end_interaction()
