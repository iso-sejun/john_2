extends CharacterBody2D
@onready var player: CharacterBody2D = %Player
var rng = RandomNumberGenerator.new()
@onready var globals = get_node("/root/globals")
@onready var bullet = get_node("bullet")


const SPEED = 40
var vel = 0
@onready var down_cast: RayCast2D = $DownCast

func _process(delta: float) -> void:
	if !down_cast.is_colliding():
		vel += -10
		position.y -= vel * delta
	else:
		vel = 0
		
	if(globals.knight_damage):
		teleport()
		globals.knight_damage = false
	
	var target = player.position
	
	
	var direction  = (target.x - position.x)/(abs(target.x - position.x))
	if direction > 0: direction = 1
	if direction < 0: direction = -1
	position.x = move_toward(global_position.x, target.x, SPEED * delta)


func teleport():
	print("a")
	var num = rng.randi_range(0, 3)
	if num == 0:
		global_position.x = 850
		global_position.y = 850
	if num == 1:
		global_position.x = 1000 
		global_position.y = 900
	if num == 2:
		global_position.x = 1200
		global_position.y = 900
	if num == 3:
		global_position.x = 1300
		global_position.y = 850
