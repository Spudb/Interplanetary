extends Node

@export var scenes: Array[PackedScene] = []
@export var player: Node2D
@export var min_speed = 80
@export var max_speed = 150
@export var max_spin = 2
@export var spawn_bounds = Rect2(Vector2(88, -53), Vector2(1069, -53))
@export var min_player_distance = 180

@onready var spawn_timer: Timer = $Timer

var is_on = false

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if is_on == true:
		start_spawning()

func start_spawning():
	if spawn_timer and spawn_timer.wait_time <= 0:
		spawn_timer.wait_time = randf_range(0.8, 1.8)
		spawn_timer.start()

func _on_spawn_timer_timeout():
	spawn_thingies()

func _pick_spawn_position():
	var candidate = Vector2.ZERO
	for _i in range(10):
		candidate = Vector2(
			randf_range(spawn_bounds.position.x, spawn_bounds.end.x),
			randf_range(spawn_bounds.position.y, spawn_bounds.end.y)
		)
		if player == null or candidate.distance_to(player.global_position) >= min_player_distance:
			return candidate
	return candidate

func spawn_thingies():
	if scenes.is_empty() or player == null:
		return
	
	var chosen_scene: PackedScene = scenes.pick_random()
	var instance = chosen_scene.instantiate()
	var spawn_postition = _pick_spawn_position()
	
	get_parent().add_child(instance)
	instance.global_position = spawn_postition
	
	var dir = (player.global_position - instance.global_position).normalized()
	var speed = randf_range(min_speed, max_speed)
	instance.velocity = dir * speed
	instance.spin_speed = randf_range(-max_spin, max_spin)
