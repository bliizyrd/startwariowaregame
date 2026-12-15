extends Node2D


@export var normal_texture = Texture2D
@export var odd_texture = Texture2D
@export var duration = 10.0
@export var rounds = 5
@export var columns = 5
@export var rows = 3
@export var  cell_size = 140.0


@onready var themedtimer = $themedtimer
@onready var grid: GridContainer = $grid
@onready var countlabel: Label = $countlabel

var round_number = 0
var finished = false

func _ready() -> void:
	Transitionscreen.transition()
	_build_grid() # builds grid
	_update_label() # updates round label
	await themedtimer.Timer(duration)
	_end_minigame(false)


func _build_grid() -> void:
	for child in grid.get_children():
		grid.remove_child(child)
		child.queue_free()

	grid.columns = columns
	var total = columns * rows 
	var odd_index = randi() % total # generates odd pear randomly 
	
	
	for i in total:
		var is_odd = (i == odd_index)
		var b = TextureButton.new() # creates a texture button for normal and odd pears
		b.texture_normal = normal_texture
		if is_odd:
			if  odd_texture != null:
				b.texture_normal = odd_texture
			else:
				b.pivot_offset = Vector2(cell_size, cell_size) / 2.0
				b.rotation_degrees = 40.0 #an odd pear would be tilted slightly
		b.ignore_texture_size = true
		b.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
		b.custom_minimum_size = Vector2(cell_size, cell_size)
		b.pressed.connect(_on_button_pressed.bind(is_odd, b))
		grid.add_child(b)
	
	
	var sep = 4.0 # all of this works out the grid's width and height and moves it to the centre of the screen
	var w = columns * cell_size + (columns - 1) * sep
	var h = rows * cell_size + (rows - 1) * sep
	grid.position = (get_viewport_rect().size - Vector2(w, h)) / 2.0

func _on_button_pressed(is_odd: bool, button: TextureButton) -> void:
	if finished:
		return
	if is_odd:
		if round_number >= rounds:
			_end_minigame(true) # if you complete all rounds, you win.
		else:
			round_number += 1 # this creates the next round
			_update_label()
			_build_grid() # this creates a new grid
	else:
		button.disabled = true      # so you cant click the wrong one again
		button.modulate.a = 0.3     # wrong clicked pear becomes less visible
		themedtimer.time -= 1.5     # wrong clicks will cost 1.5 of themedtimer time


func _update_label() -> void:
	countlabel.text = "Round" + str(round_number) + " / " + str(rounds) # updates the score

func _end_minigame(won: bool) -> void:
	if finished:
		return 
	finished = true
	if not won:
		Globalscript.lives -= 1
		Globalscript.minigames_done -= 1
	get_tree().change_scene_to_file("res://scenes/levelscene.tscn")
