extends Node
@export var lb : Label3D
@onready var timer: Timer = $"../Timer"
var zxa :int = 1
var zxc :int = 6
var shoot : int = 1
var player : bool = false
@onready var animation_player: AnimationPlayer = $"../dagun/AnimationPlayer2"

@onready var empty: AudioStreamPlayer2D = $"../../AudioStreamPlayer2D"
#@onready var theshot: AudioStreamPlayer2D = $"../../AudioStreamPlayer2D2"
var awit :bool = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_pressed("cheats open", true):
		print("\a")
		if Input.is_action_pressed("ui_accept")&&Input.is_action_pressed("pause"):
			get_tree().change_scene_to_file("res://scene/shiekh.tscn")
	#here we get random number to have a shot
	var  bullet :int = randi_range(zxa ,zxc )
	if Globa.lang == 1:
		lb.text = "you still have:  "+ str(zxc) +" Shots"
	else:
		lb.text = "لديك:  "+ str(zxc) +" طلقات"

	#geting input for shooting
	if Input.is_action_just_pressed("shoot") && awit == true && player == false:
		shoo(bullet);
	elif Input.is_action_just_pressed("shoot") && awit == true && player == true:
		shoo(bullet)

func shoo(bullet) -> void:
		awit = false
		#geting the number of   bulets we have
		#geting infor about the player shooting true 2 false 1
		if player == false  :
			animation_player.play("HOLD")
			player = true
		elif player == true :
			animation_player.play("player1")
			player = false
			#bullet counter
		if zxc == 1 :
				bullet = shoot
				#if the gun slot full it shoots
		if bullet == shoot :
			#player dies bad code i know 
			lb.text = "you died"
			print('you died')
			if player == false:
				get_tree().change_scene_to_file("res://scene/died0.tscn")
			else :
				get_tree().change_scene_to_file("res://scene/died.tscn")
		else :
				empty.play()
				print('ya miss')
				zxc -= 1
				print("zxa" + str(zxa)+ "zxc" + str(zxc) +"bullert"+ str(bullet) )

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	awit  = true
