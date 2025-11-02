extends CharacterBody2D
@onready var player: CharacterBody2D = %Player
@onready var globals = get_node("/root/globals")
@onready var sword = $".".name
@onready var timer: Timer = $Timer
@onready var ray_cast_2d: RayCast2D = $RayCast2D
var rng = RandomNumberGenerator.new()

const SPEED = 30
const direction = 1

func _physics_process(delta: float) -> void:
	if globals.sword_dict[str(sword)]:

		var target = player.position
		var angle = (global_position - target).angle()+45
		self.rotation = angle
		global_position += (target - global_position)/abs((target - global_position)) * rng.randi_range(1,2) * SPEED * delta

			
		
