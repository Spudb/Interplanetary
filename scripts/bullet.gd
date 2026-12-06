extends Area2D

var speed = 750


func _physics_process(delta: float) -> void:
	position += Vector2.UP.rotated(rotation) * speed * delta


func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if is_in_group("entity"):
		queue_free()
	queue_free()
