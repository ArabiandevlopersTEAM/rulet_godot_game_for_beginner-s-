extends Button
@onready var button: Button = $"../Button"
@onready var button_2: Button = $"../Button2"
@onready var label: Label = $"../Label"



@export var lang :int = 0
func _on_button_4_pressed() -> void:
	Globa.lang = 1

func _on_pressed() -> void:
	Globa.lang = 0
func _process(_delta: float) -> void:
	if Globa.lang == 0 :
		button.text = "العب"
		button_2.text = "الخروج"
	else :
		button.text = "Try not to die"
		button_2.text = "Are you sure\a\t chicken"
