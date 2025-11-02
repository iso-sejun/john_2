extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var globals = get_node("/root/globals")
@onready var sword = preload("res://scenes/sword.tscn")
@onready var level_1 = get_tree().get_root().get_node("Level 1")
@onready var timer: Timer = $Timer
var animPlayer = AnimationPlayer.new()

const SPEED = 110
var direction = 1
signal k_damage



func set_direction(x):
	direction = x
func _physics_process(delta):
	position.x += direction * SPEED * delta
	if direction == 1:
		animated_sprite_2d.flip_h = false
	if direction == -1:
		animated_sprite_2d.flip_h = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		animPlayer.play("explosion")
		globals.knight_damage = true
		print("b")
		k_damage.emit()
		var heart_list = []
		for node in body.get_children():
			if node.is_in_group("knight_hearts"):
				heart_list.append(node)
		if heart_list:
			heart_list[-1].queue_free()
			heart_list.remove_at(-1)
		else:
			body.queue_free()
			globals.knight_life = false
		timer.start(1)
		queue_free() # Replace with function body.


func sword_summon():
	var instance1 = sword.instantiate()
	instance1.position.x = 1000
	instance1.position.y = 800
	level_1.add_child(instance1)
