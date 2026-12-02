extends Area2D

@export var meshes: Array[Texture2D]
var direction
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = meshes.pick_random()
	direction = Vector2(randf_range(-1,1),randf_range(-1,1))
	scale = scale * randi_range(1,5)


func _physics_process(delta: float) -> void:
	position += direction * 5
	position.x = wrap(position.x,0,get_viewport_rect().size.x)
	position.y = wrap(position.y,0,get_viewport_rect().size.y)



func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("weapon"):
		scale = scale - Vector2(Autoload.fire_power,Autoload.fire_power)
		area.queue_free()
	if scale.x < 1 and scale.y < 1:
		var i = randi_range(1,5)
		if i == 1:
			var power_up = preload("res://Scenes/powerup.tscn").instantiate()
			power_up.global_position = global_position
			get_parent().add_child(power_up)
		queue_free()
