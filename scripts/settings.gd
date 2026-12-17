extends CanvasLayer

@onready var music_slider: HSlider = $settingscontainer/musicslider
@onready var sfx_slider: HSlider = $settingscontainer/sfxslider
@onready var close_button: Button = $settingscontainer/close


func _ready() -> void:
	visible = false
	music_slider.value = get_volume("Music")
	sfx_slider.value = get_volume("SFX")
	music_slider.value_changed.connect(func(v): _set_volume("Music", v))
	sfx_slider.value_changed.connect(func(v): _set_volume("SFX", v))
	close_button.pressed.connect(func(): visible = false)

func open() -> void:
	visible = true

func get_volume(bus_name: String) -> float:
	var idx = AudioServer.get_bus_index(bus_name)
	return db_to_linear(AudioServer.get_bus_volume_db(idx))


func _set_volume(bus_name: String, value: float) -> void:
	var idx = AudioServer.get_bus_index(bus_name)
	AudioServer.set_bus_volume_db(idx, linear_to_db(value))
	AudioServer.set_bus_mute(idx, value <= 0.001)
