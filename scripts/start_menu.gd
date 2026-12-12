extends Node

@export var game_scene: PackedScene
@export var options_scene: PackedScene


func _on_new_game_pressed() -> void:
	get_tree().change_scene_to_packed(game_scene)


func _on_options_pressed() -> void:
	get_tree().change_scene_to_packed(options_scene)
