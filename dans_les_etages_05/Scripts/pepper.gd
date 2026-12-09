extends RigidBody3D

@onready var player = get_parent().get_node("Player")

const JUMP_VELOCITY = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Pepper script")
	set_deferred("freeze", false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if(player.score > 0):
		print(player.score)
		print("gagné")
		set_deferred("freeze", true)
