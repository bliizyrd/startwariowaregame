extends Node2D

signal caught

var fall_speed = 300.0

func _ready() -> void:
	$peararea.area_entered.connect(_on_area_entered)


func _physics_process(delta: float) -> void:
	position.y += fall_speed * delta
	if position.y > get_viewport_rect().size.y + 50.0:
		queue_free() #u missed the pear

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("basket"):
		caught.emit()
		queue_free()
