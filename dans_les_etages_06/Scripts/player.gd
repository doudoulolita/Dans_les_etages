extends CharacterBody3D

var score = 0

const SPEED = 8
const JUMP_VELOCITY = 10

var target_velocity = Vector3(0, velocity.y, 0)

@onready var panneau_count = get_parent().get_node("GUI/MeshInstance3D/Compteur") 
@onready var count = get_parent().get_node("GUI/MeshInstance3D/Compteur") as Label3D
@onready var nao = get_parent().get_node("Nao")
@onready var pepper = get_parent().get_node("Pepper")
@onready var carte = get_parent().get_node("Carte")
@onready var carte_texte = get_parent().get_node("Carte/Carte/Label_carte") as Label3D
@onready var carte_texte2 = get_parent().get_node("Carte/Carte2/Label_carte2") as Label3D
@onready var pancarte_robot = get_parent().get_node("Player/Label3D") as Label3D

var robot_touche : bool = false
var nom_robot_touche = ""
var nom_carte_touchee = ""
var bonne_carte : bool = false

func _ready() -> void:
	print("début")
	
func _physics_process(_delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		target_velocity += get_gravity() * _delta
			
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Vector3.ZERO
	
	if Input.is_action_pressed("walk_left"):
		direction += transform.basis.x
	if Input.is_action_pressed("walk_right"):
		direction -= transform.basis.x
	if Input.is_action_pressed("walk_up"):
		direction += transform.basis.z
	if Input.is_action_pressed("walk_down"):
		direction -= transform.basis.z
		
	if direction != Vector3.ZERO :
		direction = direction.normalized()
		# $Pivot.basis = Basis.looking_at(-direction)
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		target_velocity.y = JUMP_VELOCITY
		
	target_velocity.x = direction.x * SPEED
	target_velocity.z = direction.z * SPEED
	
	velocity = target_velocity
	
	move_and_slide()

func _on_area_nao_body_entered(body: Node3D) -> void:
	if(body.name == "Player"):
		print("nao - " + body.name)
		robot_touche = true
		nom_robot_touche = "Nao"
		return

func _on_area_pepper_body_entered(body: Node3D) -> void:
	if(body.name == "Player"):
		print("pepper - " + body.name)
		robot_touche = true
		nom_robot_touche = "Pepper"
		return

func _on_area_carte_body_entered(body: Node3D) -> void:
	if(body.name == "Player"):
		print(carte_texte.text)	
		count.text = "Faux, ce n'est pas " + carte_texte.text
		panneau_count.scale *=1.5 
		count.scale *= 0.8
		var Couleur_victoire = Color(0.6, 0.029, 0.162, 1.0)
		count.modulate = Couleur_victoire
		bonne_carte = false

func _on_area_carte_2_body_entered(body: Node3D) -> void:
	if(body.name == "Player"):
		print(carte_texte2.text)	
		count.text = "Bien, cest " + carte_texte2.text
		panneau_count.scale *=1.5 
		count.scale *= 0.8
		var Couleur_victoire = Color(0.195, 0.419, 0.016, 1.0)
		count.modulate = Couleur_victoire
		bonne_carte = true
