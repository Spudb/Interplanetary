extends CharacterBody2D

const bullet = preload("uid://4vhwhort0pir")

const SPEED = 600.0
var can_shoot = true
var health = 100
var score_num = 0
var game_ended = false
@onready var health_progress_bar: ProgressBar = $"../GUI/ProgressBar"
@onready var health_label: Label = $"../GUI/Label"
@onready var score: Label = $"../GUI/score"
@onready var win: TextureRect = $"../winlose/win"
@onready var lose: TextureRect = $"../winlose/lose"

signal thingy_destroyed


func _physics_process(delta: float) -> void:
	#Movement
	var direction := Input.get_vector("Left", "Right", "Up", "Down")
	if direction:
		velocity = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, 100)
		velocity.y = move_toward(velocity.y, 0, 100)
	
	#Health
	health_progress_bar.value = health
	health_label.text = str(health) + "/100"
	
	
	#Win/Lose
	if score_num >= 30:
		winn()
	if health <= 0:
		losee()

	move_and_slide()
	
	if Input.is_action_pressed("Shoot"):
		if can_shoot == true:
			shoot()
			can_shoot = false
			await get_tree().create_timer(0.3).timeout
			can_shoot = true

func shoot():
	var b = bullet.instantiate()
	b.global_position = $Marker2D.global_position
	get_parent().add_child(b)
	b.rotation = $".".global_rotation

func damage():
	health -= 25
	if health <=0:
		game_ended = true


func _on_thingy_destroyed() -> void:
	score_num += 1
	score.text = "Score:" + str(score_num)
	if score_num >= 30:
		game_ended = true

func winn():
	if game_ended == true:
		win.visible = true
		game_ended = false
		await get_tree().create_timer(0.7).timeout
		get_tree().change_scene_to_file("res://scenes/start_menu.tscn")

func losee():
	if game_ended == true:
		lose.visible = true
		game_ended = false
		await get_tree().create_timer(0.7).timeout
		get_tree().change_scene_to_file("res://scenes/start_menu.tscn")
