extends TextureButton

@onready var game_manager: Node = %GameManager
@onready var point_label: Label = %"Point label"

func _on_pressed() -> void:
	game_manager.addpoint()
	point_label.text = "points: " + str(game_manager.points)
