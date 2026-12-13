extends Node2D


@export var duration = 10.0
@export var target = 3
@export var marker_speed = 500.0

@onready var themedtimer = $themedtimer
@onready var bar: ColorRect = $bar
@onready var zone: ColorRect = $bar/zone
@onready var marker: ColorRect = $bar/marker
@onready var countlabel: Label = $countlabel


var direction  = 1
var hits = 0
var finished = false

func _ready() -> void:
	Transitionscreen.transition()
	_move_zone()
	_update_label()
	await themedtimer.Timer(duration)
	_end_minigame(false)


func _process(delta: float) -> void:
	if finished:
		return
	marker.position.x += direction * marker_speed * delta
	var max_x = bar.size.x - marker.size.x
	if marker.position.x >= max_x:
		marker.position.x = max_x
		direction = -1
	elif marker.position.x <= 0.0:
		marker.position.x = 0.0
		direction = 1


func _input(event: InputEvent) -> void:
	if finished:
		return
	if event.is_action_pressed("jump") or (event is InputEventMouseButton and event.pressed):
		print("pressed | marker x = ", marker.position.x, " | zone x = ", zone.position.x, " | zone width = ", zone.size.x)
		_check_hit()

func _check_hit() -> void:
	var center = marker.position.x + marker.size.x / 2.0
	print("center = ", center, " | zone = ", zone.position.x, " to ", zone.position.x + zone.size.x, " | marker width = ", marker.size.x)
	if center >= zone.position.x and center <= zone.position.x + zone.size.x:
		hits += 1
		marker_speed += 150.0
		_update_label()
		if hits >= target:
			_end_minigame(true)
		else:
			_move_zone()
	else:
		hits = 0
		countlabel.text = "MISS!!!"
		await get_tree().create_timer(0.3).timeout
		_update_label()

func _move_zone() -> void:
	zone.position.x = randf_range(0.0, bar.size.x - zone.size.x)

func _update_label() -> void:
	countlabel.text = "Hits: " + str(hits) + " / " + str(target)

func _end_minigame(won: bool) -> void:
	if finished: 
		return
	finished = true
	if not won:
		Globalscript.lives -= 1
		Globalscript.minigames_done -= 1
	get_tree().change_scene_to_file.call_deferred("res://scenes/levelscene.tscn")
