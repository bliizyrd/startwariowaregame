extends Area2D

const SPEED = 500.0

func _ready() -> void:
	add_to_group("basket")



func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("move_left", "move_right")
	position.x += direction * SPEED * delta
	position.x = clamp(position.x, 50.0, get_viewport_rect().size.x - 50.0)
 
