extends Area2D

var health = 3

func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	health -= 1
	if health == 0:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	queue_free()
