extends StaticBody3D

@onready var player = get_parent().get_node("Player")
@onready var count = get_parent().get_node("GUI/MeshInstance3D/Compteur") as Label3D
@onready var carte_texte2 = get_parent().get_node("Carte/Carte2/Label_carte2") as Label3D
@onready var texte_robot = get_parent().get_node("Pepper/Pepper_model13_pose/MeshInstance3D/Label3D") as Label3D
@onready var pancarte_robot = get_parent().get_node("Pepper/Pepper_model13_pose/MeshInstance3D")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	if (Input.is_action_just_pressed("touch") and player.robot_touche == true):
		count.text = player.nom_robot_touche

func _unhandled_input(event):
	if (event is InputEventMouseButton and player.robot_touche == true):
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				count.text = player.nom_robot_touche
				pancarte_robot.scale *= 3
				
				if player.nom_robot_touche == "Pepper":
					count.text += " - gagné"
				else :
					count.text += " - perdu"
						
func _unhandled_input2(event):
	if (event is InputEventMouseButton and player.bonne_carte == true):
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				count.text = carte_texte2.text
