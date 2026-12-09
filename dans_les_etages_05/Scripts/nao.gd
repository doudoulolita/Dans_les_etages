extends RigidBody3D

@onready var player = get_parent().get_node("Player")

func _ready():
	print("Nao script")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if(player.score < 0):
		print(player.score)
		print("perdu")
		set_linear_velocity(Vector3(10,0,0))
