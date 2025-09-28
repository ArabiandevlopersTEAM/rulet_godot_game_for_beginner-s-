extends Control


@onready var label: Label = $Camera2D/Label
@onready var button: Button = $Camera2D/Button
@onready var button_3: Button = $Camera2D/Button3


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globa.lang == 0:
		button_3.text = "القائمه الرئيسيه"
		button.text = "إعاده اللعب"
		label.text = "مات اللاعب الثاني"
