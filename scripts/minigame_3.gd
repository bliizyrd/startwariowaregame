extends Node2D

@export var fallingpear: PackedScene
@export var duration = 12.0
@export var target = 5

@onready var themedtimer: Node2D = $themedtimer
@onready var spawn_timer: Timer = $Timer
@onready var countlabel: Label = $countlabel

var caught_count = 0
var finished = false


func _ready() -> void:
	Transitionscreen.transition()
	spawn_timer.timeout.connect(_spawn_pear)
	_update_label()
	await themedtimer.Timer(duration)
	_end_minigame(false)

func _spawn_pear() -> void:
	if finished:
		return
	var pear = fallingpear.instantiate() 
	var width = get_viewport_rect().size.x
	pear.position = Vector2(randf_range(60.0, width - 60.0), -40.0) 
	pear.fall_speed = randf_range(250.0, 400.0)
	pear.caught.connect(_on_pear_caught)
	add_child(pear)


func _on_pear_caught() -> void: # logic for when the player catches a pear with then increases caught count and updates label
	caught_count += 1 
	_update_label()
	if caught_count >= target: # and if caught count reaches the target
		_end_minigame(true) # game ends

func _update_label() -> void:
	countlabel.text = "Caught: " + str(caught_count) + " / " + str(target)

func _end_minigame(won: bool) -> void:
	if finished:
		return
	finished = true
	if not won:
		Globalscript.lives -= 1
		Globalscript.minigames_done -= 1
	get_tree().change_scene_to_file.call_deferred("res://scenes/levelscene.tscn")
