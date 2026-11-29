extends Camera2D

@onready var player: CharacterBody2D = %Player

func _process(delta: float) -> void:
	if (player.global_position.x - global_position.x) > 576.0 and Input.get_axis("move_left", "move_right") == 1:
		position.x = position.x + 1152
	elif (player.global_position.x - global_position.x) < -576.0 and Input.get_axis("move_left", "move_right") == -1:
		position.x = position.x - 1152
		
	if (player.global_position.y - global_position.y) < -324.0 and player.velocity.y < 0:
		position.y = position.y - 648.0
	elif (player.global_position.y - global_position.y) > 324.0 and player.velocity.y > 0:
		position.y = position.y + 648.0
