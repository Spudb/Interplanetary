extends Node

@onready var dialogue: CanvasLayer = $Dialogue
@onready var spawner: Node = $Spawner

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.5).timeout
	dialogue.visible = true


func _on_panel_container_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MOUSE_BUTTON_LEFT:
				finish_dialogue()

func finish_dialogue():
	dialogue.visible = false
	spawner.is_on = true
	spawner.start_spawning()
