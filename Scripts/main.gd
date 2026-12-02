extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	while true:
		await get_tree().create_timer(randf_range(1,10)).timeout
		add_child(preload("res://Scenes/meteor.tscn").instantiate())


func _on_timer_timeout() -> void:
	$Timer.start()
	Autoload.time+=1
