extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var level_1 = get_tree().get_root().get_node("Level 1")
@onready var bullet = preload("res://scenes/bullet.tscn")
@onready var globals = get_node("/root/globals")
@onready var timer: Timer = $Timer
const SPEED = 120.0
const JUMP_VELOCITY = -345.0
var shoot_status = true

func shoot(shoot_status):
	if shoot_status:
		var instance = bullet.instantiate()
		instance.position.x = position.x
		instance.position.y = position.y
		instance.set_direction(globals.direction)
		level_1.add_child(instance)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction > 0:
		animated_sprite_2d.flip_h = false
		globals.direction = 1
	elif direction < 0:
		animated_sprite_2d.flip_h = true
		globals.direction = -1
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if Input.is_action_just_pressed("shoot"):
		shoot(shoot_status)
		if shoot_status:
			timer.start(1)
		shoot_status = false

	if not globals.knight_life:
		#get_tree().change_scene_to_file("res://scenes/level_3.tscn")
		pass
func _on_timer_timeout() -> void:
	shoot_status = true # Replace with function body.
