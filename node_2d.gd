extends Node2D
@onready var timer: Timer = $Camera2D/Timer

func _ready() -> void:
	timer.start()

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scene/control.tscn")
