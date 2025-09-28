extends Node2D
@onready var timer: Timer = $Timer

func _ready() -> void:
	timer.start()

func _meawo() -> void:
	get_tree().change_scene_to_file("res://scene/control.tscn")
