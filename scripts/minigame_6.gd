extends Node2D


const GRACE_TIME = 0.8
const WATCH_TIME = 4.0

@onready var message = $message

var watching = false
var finished = false

func _ready() -> void:
	message.text = "DON'T MOVE!!"
	await get_tree().create_timer(GRACE_TIME).timeout
	watching = true
	message.text = "The worm is watching...don't get eaten!"
	await get_tree().create_timer(WATCH_TIME).timeout
	if not finished:
		win()

func _input(event: InputEvent) -> void:
	if not watching or finished:
		return
	var is_button = event is InputEventKey or event is InputEventMouseButton or event is InputEventJoypadButton
	if is_button and event.is_pressed() and not event.is_echo():
		lose()

func win() -> void:
	finished = true
	message.text = "Phew, I won't be eaten today. You won!"
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_file("res://scenes/levelscene.tscn")

func lose() -> void:
	finished = true
	message.text = "Mmm Delicious Pear. You lost!"
	await get_tree().create_timer(1.5).timeout
	Globalscript.lives -= 1
	Globalscript.minigames_done -= 1
	get_tree().change_scene_to_file("res://scenes/levelscene.tscn")
