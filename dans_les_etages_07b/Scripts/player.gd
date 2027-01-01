extends CharacterBody3D

@onready var robot_V = get_parent().get_node("Pepper")
@onready var robot_F = get_parent().get_node("Nao")

@onready var gui = get_parent().get_node("GUI")

@onready var carte_texte_1 = get_parent().get_node("Carte/Carte/Label_carte") as Label3D
@onready var carte_texte_2 = get_parent().get_node("Carte/Carte2/Label_carte2") as Label3D
@onready var carte_texte_3 = get_parent().get_node("Carte/Carte3/Label_carte2") as Label3D

@onready var cartes = get_parent().get_node("Carte")

var score = 0

const SPEED = 8
const JUMP_VELOCITY = 10

var target_velocity = Vector3(0, velocity.y, 0)

var robot_touche : bool = false
var nom_robot_touche = ""

var nom_carte_touchee = ""
var bonne_carte : bool = false
var mauvaise_carte : bool = false

var carte_touchee_F = 0
var carte_touchee_V = 0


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
		print("nao")
		robot_touche = true
		nom_robot_touche = "Nao"
		return
		
func _on_area_pepper_body_entered(body: Node3D) -> void:
	if(body.name == "Player"):
		print("pepper")
		robot_touche = true
		nom_robot_touche = "Pepper"
		return
		
func _on_area_carte_body_entered(body: Node3D) -> void:
	if(body.name == "Player"):
		if(cartes.carte_texte_1.text == cartes.bonne_date):
			bonne_carte = true		
			carte_touchee_V += 1	
		else :
			mauvaise_carte = true
			carte_touchee_F += 1		


func _on_area_carte_2_body_entered(body: Node3D) -> void:
	if(body.name == "Player"):
		if(cartes.carte_texte_2.text == cartes.bonne_date):
			bonne_carte = true		
			carte_touchee_V += 1	
		else :
			mauvaise_carte = true
			carte_touchee_F += 1		

func _on_area_carte_3_body_entered(body: Node3D) -> void:
	print(cartes.bonne_date)
	if(body.name == "Player"):
		if(cartes.carte_texte_3.text == cartes.bonne_date):
			bonne_carte = true		
			carte_touchee_V += 1	
		else :
			mauvaise_carte = true
			carte_touchee_F += 1	
		
