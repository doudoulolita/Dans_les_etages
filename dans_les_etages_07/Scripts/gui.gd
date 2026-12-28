extends StaticBody3D

@onready var player = get_parent().get_node("Player")

@onready var pancarte = get_parent().get_node("GUI/MeshInstance3D/Pancarte") 
@onready var texte_pancarte = get_parent().get_node("GUI/MeshInstance3D/Pancarte") as Label3D

@onready var carte_texte_1 = get_parent().get_node("Carte/Carte/Label_carte") as Label3D
@onready var carte_texte_2 = get_parent().get_node("Carte/Carte2/Label_carte2") as Label3D
@onready var carte_texte_3 = get_parent().get_node("Carte/Carte3/Label_carte2") as Label3D

@onready var pancarte_robot = get_parent().get_node("Pepper/Pepper_model13_pose/Pancarte_robot_V")
@onready var texte_robot = get_parent().get_node("Pepper/Pepper_model13_pose/Pancarte_robot_V/Texte_robot_V") as Label3D

var couleur_texte = Color(0.0, 0.0, 0.0, 1.0)
var couleur_texte_V = Color(0.195, 0.419, 0.016, 1.0)
var couleur_texte_F = Color(0.6, 0.029, 0.162, 1.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texte_pancarte.modulate = couleur_texte
	pancarte.scale = Vector3 (1, 1, 1)
	texte_pancarte.scale = Vector3 (1, 1, 1)
	
func scale_objet(objet, x):
	var scale_obj = Vector3(x, x, x)
	objet.scale = scale_obj
	return
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	
	# affiche le nom du robot touché sur la pancarte
	if (Input.is_action_just_pressed("touch") and player.robot_touche == true):
		texte_pancarte.text = player.nom_robot_touche
	
	#gestion des cartes avaec la réponse	
	if(player.bonne_carte == true and player.carte_touchee_V == 1) :
		print(carte_texte_1.text)	
		texte_pancarte.text = "Bien, cest " + carte_texte_1.text
		texte_pancarte.modulate = couleur_texte_V
		scale_objet(pancarte, 1.5)
		scale_objet(texte_pancarte, 0.8)
		player.bonne_carte = false
		player.carte_touchee_V = 0
	
	if(player.mauvaise_carte == true and player.carte_touchee_F == 1) :	
		texte_pancarte.text = "Faux, ce n'est pas la bonne réponse"
		texte_pancarte.modulate = couleur_texte_F
		scale_objet(pancarte, 1.5)
		scale_objet(texte_pancarte, 0.8)
		player.mauvaise_carte = false
		player.carte_touchee_F = 0			
		
		
#Gestion du clic sur les robots
func _unhandled_input(event):
	if (event is InputEventMouseButton and player.robot_touche == true):
		if event.button_index == MOUSE_BUTTON_LEFT:
			#aggrandit la pancarte du robot et affiche son nom sur le grand panneau
			if event.pressed:				
				#si c'est le bon robot, on affiche "gagné"
				if player.nom_robot_touche == "Pepper":
					scale_objet(pancarte_robot, 3)
					texte_pancarte.text = " - Oui, c'est Pepper"
					texte_pancarte.modulate = couleur_texte_V
					player.robot_touche = false
					player.carte_touchee_V = 0	
				#si c'est le mauvais robot, on affiche "perdu"	
				else :
					texte_pancarte.text = " Non, c'est Nao"
					texte_pancarte.modulate = couleur_texte_F				
					player.robot_touche = false
					player.carte_touchee_F = 0						
