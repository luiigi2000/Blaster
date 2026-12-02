extends Area2D


func _on_area_entered(area: Area2D) -> void:
	print(area.is_in_group("Player"))
	if area.is_in_group("Player"):
		var powerups = ["speed","fire_power"]
		get_tree().get_first_node_in_group("Player").powerup(powerups.pick_random())
		queue_free()
