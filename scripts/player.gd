extends CharacterBody2D

const bullet = preload("uid://4vhwhort0pir")

const SPEED = 600.0
var can_shoot = true
var health = 100
@onready var health_progress_bar: ProgressBar = $"../GUI/ProgressBar"
@onready var health_label: Label = $"../GUI/Label"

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
