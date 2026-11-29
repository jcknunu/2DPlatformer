extends StaticBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var on_door = false
@export var level = "res://scenes/levels/"

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("enter") and on_door:
		get_tree().change_scene_to_file(level)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.name == "Player"):
		animated_sprite.play("open")
		on_door = true
		
func _on_area_2d_body_exited(body: Node2D) -> void:
	if (body.name == "Player"):
		animated_sprite.play("closed")
		on_door = false
