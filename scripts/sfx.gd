extends AudioStreamPlayer


func _ready() -> void:
	get_tree().node_added.connect(_on_node_added)

func _on_node_added(node: Node) -> void:
	if node is BaseButton:
		if not node.pressed.is_connected(play_click):
			node.pressed.connect(play_click)

func play_click() -> void:
	play()
