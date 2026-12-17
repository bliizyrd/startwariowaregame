extends Node2D

const WORM_FRONT = preload("res://assets/minigame6wormfront.png")
const WORM_BACK = preload("res://assets/minigame6wormback.png")

@onready var message = $message
@onready var player = $player
@onready var goal = $platform6/goal
@onready var themedtimer = $themedtimer
@onready var killzone = $killzone
@onready var spawn_position = player.global_position
@onready var worm = $worm


var watching = false
var finished = false

func _ready() -> void:
	goal.body_entered.connect(_on_goal_entered)
	worm_loop()
	start_timer()
	killzone.body_entered.connect(_on_killzone_entered)
	
	

func _on_killzone_entered(body: Node2D) -> void:
	if body == player and not finished:
		player.velocity = Vector2.ZERO
		player.global_position = spawn_position
		themedtimer.time = 20.0 

func start_timer() -> void:
	await themedtimer.Timer(20.0)
	if not finished:
		lose()

func worm_loop() -> void:
	while not finished:
		watching = false
		worm.texture = WORM_BACK
		message.text = "GO! The worm is distracted!!"
		await get_tree().create_timer(randf_range(2.5, 4.0)).timeout
		if finished:
			return
		message.text = "the worm is turning..."
		await get_tree().create_timer(1.0).timeout
		if finished:
			return
		worm.texture = WORM_FRONT
		watching = true
		message.text = "DON'T MOVE!!"
		await get_tree().create_timer(randf_range(2.0, 3.5)).timeout


func _physics_process(delta: float) -> void:
	if finished:
		return
	var moving = Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right") or Input.is_action_pressed("jump")
	if watching and moving:
		lose()

func _on_goal_entered(body: Node2D) -> void:
	if body == player and not finished:
		win()

func win() -> void:
	_end_minigame("Phew, I won't be eaten today. You won!!")

func lose() -> void:
	Globalscript.lives -= 1
	Globalscript.minigames_done -= 1
	_end_minigame("Mmm Delicious pear. You lost!")
	await get_tree().create_timer(1.5).timeout

func _end_minigame(text: String) -> void:
	finished = true
	player.set_physics_process(false)
	message.text = text
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_file("res://scenes/levelscene.tscn")
