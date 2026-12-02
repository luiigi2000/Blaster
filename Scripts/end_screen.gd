extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$RichTextLabel.text = "[wave] " + "You survived " + str(Autoload.time) + " Seconds![/wave]"


func _on_button_pressed() -> void:
	Autoload.total_reset()
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
	
