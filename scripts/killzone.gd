extends Area2D
@onready var timer: Timer = $Timer
@onready var hearts_1: Node2D = $"../../Player/Hearts1"
@onready var hearts_1_animation: Node2D = $"../../Player/Hearts1/AnimatedSprite2D"
@onready var hearts_2: Node2D = $"../../Player/Hearts2"
@onready var hearts_2_animation: Node2D = $"../../Player/Hearts2/AnimatedSprite2D"
@onready var hearts_3: Node2D = $"../../Player/Hearts3"
@onready var timer_2: Timer = $Timer2
@onready var hearts_3_animation: Node2D = $"../../Player/Hearts3/AnimatedSprite2D"
@onready var parent_node = get_node("../")
@onready var globals = get_node("/root/globals")
var rng = RandomNumberGenerator.new()

func _on_body_entered(body: Node2D) -> void:
	print("a")
	if body.get_class() == "CharacterBody2D":
		if globals.counter == 1:
			hearts_1_animation.play()
			globals.counter += 1
		elif globals.counter == 2:
			hearts_2_animation.play()
			globals.counter += 1
		elif globals.counter == 3:
			hearts_3_animation.play()
			print("u died")
			timer.start(0.4)
	elif body.get_class() == "TileMapLayer" and parent_node.is_in_group("swords"):
		timer_2.start(3)
		globals.sword_dict[str(parent_node.name)] = false

		
		
func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
	globals.sword_dict["sword1"] = true
	globals.sword_dict["sword2"] = true
	globals.counter = 1


func _on_timer_2_timeout() -> void:
	globals.sword_dict[str(parent_node.name)] = true
