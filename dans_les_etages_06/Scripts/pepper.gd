extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var count = get_parent().get_node("GUI/MeshInstance3D/Compteur") as Label3D


func _ready():
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	pass
