extends StaticBody2D

@onready var game_manager: Node = %GameManager

@onready var ray_cast_right: RayCast2D = $RightCollide
@onready var ray_cast_left: RayCast2D = $LeftCollide
@onready var up_collide: Area2D = $UpCollide

@export var knockback_force = 300
@export var knockback_time = 0.5

@export var speed = 60
var direction = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (ray_cast_right.is_colliding()):
		direction = -1
		#animated_sprite.flip_h = true
	if (ray_cast_left.is_colliding()):
		direction = 1
		#animated_sprite.flip_h = false
	
	position.x += direction * speed * delta

func _on_up_collide_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.jump()
		game_manager.dec_enemies()
		queue_free()
		
func _on_collide_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		var knockback_direction = (body.global_position - global_position).normalized()
		body.apply_knockback(knockback_direction, knockback_force, knockback_time)
		body.take_damage(1.0)
