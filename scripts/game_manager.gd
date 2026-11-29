extends Node

@onready var player: CharacterBody2D = %Player
@onready var door: StaticBody2D = %Door

@export var enemies = 0
var enemies_left = 0

@export var door_pos = Vector2.ZERO

func _ready():
	enemies_left = enemies

func dec_enemies():
	enemies_left -= 1

func check_enemies():
	if (enemies_left == 0):
		door.position = door_pos

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
		
	if Input.is_action_just_pressed("exit"):
		get_tree().quit()
		
	check_enemies()
