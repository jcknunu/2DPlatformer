extends CharacterBody2D

@export var speed = 350.0
@export var gravity_speed = 1.25
#const ACCEL = 900
@export var jump_velocity = -600.0
#var jumps = 0

var health = 3.0
var can_take_damage = true

var sprint: Vector2 = Vector2.ZERO
var sprint_force = 0.0
var sprint_timer = 0.0

var knockback: Vector2 = Vector2.ZERO
var knockback_smooth = 0.0
var knockback_timer = 0.0
var taking_damage_left = false
var taking_damage_right = false

@onready var coyote: Timer = $CoyoteTimer
@onready var input_buffer: Timer = $InputBufferTimer
@onready var damage_timer: Timer = $DamageTimer
@onready var sprint_timer_object: Timer = $SprintTimer

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var collider: CollisionShape2D = $CollisionShape2D

func handle_animations(direction):
	# Flip the sprite to correct direction
	if (direction > 0):
		animated_sprite.flip_h = false
	elif (direction < 0):
		animated_sprite.flip_h = true
		
	# Play animations
	if (is_on_floor()):
		if (direction == 0):
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")

func jump():
	velocity.y = jump_velocity
	
func sprint_func(direction: Vector2, force: float, sprint_duration: float) -> void:
	sprint = direction * force
	sprint_timer = sprint_duration

func apply_knockback(direction: Vector2, force: float, knockback_duration: float) -> void:
	if !can_take_damage:
		return
		
	knockback = direction * force
	knockback_timer = knockback_duration

func take_damage(damage_amt: float, ignore_invincible: bool = false) -> void:
	if !can_take_damage and !ignore_invincible:
		return
			
	health -= damage_amt
	print(health)
	if health <= 0:
		print("yoda scream")
		Engine.time_scale = 0.5
		collider.queue_free()
		
	damage_timer.start()
		
	if !damage_timer.is_stopped():
		can_take_damage = false
		animation_player.play("hurt")

func _on_damage_timer_timeout() -> void:
	if health <= 0:
		Engine.time_scale = 1
		get_tree().reload_current_scene()
		
	can_take_damage = true

func _physics_process(delta: float) -> void:
	# Apply gravity
	velocity += get_gravity() * gravity_speed * delta
	
	if is_on_floor():
		coyote.start()
	
	if Input.is_action_just_pressed("jump"):
		input_buffer.start()
	
	# Handle jump.
	if not input_buffer.is_stopped() and not coyote.is_stopped():
		jump()
		coyote.stop()
		input_buffer.stop()

	# Get the input direction: -1, 0, or 1
	var direction := Input.get_axis("move_left", "move_right")
	
	handle_animations(direction)
		
	# Handle sprint
	if Input.is_action_just_pressed("sprint") and direction != 0 and sprint_timer_object.is_stopped():
		sprint_func(Vector2(direction, 0), 900, 0.25)
		sprint_timer_object.start()
	
	if knockback_timer > 0.0:
		velocity = knockback
		knockback_timer -= delta
		if knockback_timer <= 0.0:
			knockback = Vector2.ZERO
	elif sprint_timer > 0.0:
		velocity = sprint
		sprint_timer -= delta
		if sprint_timer <= 0.0:
			sprint = Vector2.ZERO
	else:
		if direction:
			velocity.x = direction * speed
		else:
			velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
