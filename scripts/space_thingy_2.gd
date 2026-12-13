extends Area2D

var health = 2
var velocity = Vector2.ZERO
var spin_speed = 0
var player: CharacterBody2D

func _physics_process(delta: float) -> void:
	position += velocity * delta
	rotation += spin_speed * delta

func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	health -= 1
	if health == 0:
		queue_free()
		if player:
			player.thingy_destroyed.emit()

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.damage()
		queue_free()
