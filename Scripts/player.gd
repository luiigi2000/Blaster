extends Area2D

@export var SPEED: float
var orig_speed
var power_speed 
var rocket_positions = [Vector2(-28,13),Vector2(-20,6),Vector2(-12,-1),Vector2(14,-1),Vector2(22,6),Vector2(30,14)]
var death_debounce = false
var fire_power = 1
@onready var camera = get_tree().get_first_node_in_group("camera")
var zoom = Vector2(1.005,1.005)
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	power_speed = SPEED * 2
	orig_speed = SPEED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if not death_debounce:
		position.x = wrap(position.x,0,get_viewport_rect().size.x)
		position.y = wrap(position.y,0,get_viewport_rect().size.y)
		if Input.is_action_pressed("forward") and position.distance_to(get_global_mouse_position()) >= 15 :
			position += -transform.y * SPEED * delta
		if Input.is_action_pressed("shoot"):
			$AnimatedSprite2D.play("shoot")
		rotation = rotate_toward(rotation,(get_global_mouse_position()-global_position).angle()+PI/2,2)
	else:
		camera.zoom = lerp(camera.zoom,zoom,2)


func _on_animated_sprite_2d_frame_changed() -> void:
	if $AnimatedSprite2D.frame < 7 :
		var bullet = preload("res://Scenes/bullet.tscn").instantiate()
		bullet.position = rocket_positions[$AnimatedSprite2D.frame-2]
		add_child(bullet)
		bullet.reparent(get_tree().get_first_node_in_group("main"))


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("meteor"):
		explode()

func explode():
	print(Autoload.lives)
	if Autoload.lives <= 1:
		Autoload.reset()
		get_tree().change_scene_to_file("res://Scenes/end_screen.tscn")
	if not death_debounce and get_tree():
		death_debounce = true		
		var up = get_tree().create_tween()
		up.tween_property(self, "global_rotation", 0.0, .3)
		await up.finished
		for i in range(6):
			var shake = get_tree().create_tween()
			shake.tween_property(self, "global_rotation", .2, .05)
			shake.tween_property(self, "global_rotation", -.2, .05)
			await shake.finished
			var back = get_tree().create_tween()
			back.tween_property(self, "global_rotation", 0.0, .1)
			await back.finished
			zoom += Vector2(.01,.01)
		var out = get_tree().create_tween()
		out.tween_property(camera, "zoom", Vector2(1,1), .2)
		await out.finished
		$Explosion.play("Explode")
		zoom = Vector2(1.005,1.005)
		Autoload.lives -= 1
		await $Explosion.animation_finished
		get_tree().reload_current_scene()
		death_debounce = false
		
func powerup(power: String):
	if power == "speed":
		SPEED = power_speed
		await get_tree().create_timer(5).timeout
		SPEED = orig_speed
	if power == "fire_power":
		Autoload.fire_power = 2
		await get_tree().create_timer(7.5).timeout
		Autoload.fire_power = 1
