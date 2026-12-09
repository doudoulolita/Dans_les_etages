extends CharacterBody3D

var score = 0

const SPEED = 8
const JUMP_VELOCITY = 10

var target_velocity = Vector3(0, velocity.y, 0)

@onready var count = get_parent().get_node("Player/GUI/MeshInstance3D/Compteur") as Label3D

func _ready() -> void:
	print("début")
	
func _physics_process(_delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		target_velocity += get_gravity() * _delta
			
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Vector3.ZERO
	
	if Input.is_action_just_pressed("walk_left"):
		rotate_y(deg_to_rad(90))
	# if Input.is_action_pressed("walk_left"):
		# direction += transform.basis.x
	if Input.is_action_just_pressed("walk_right"):
		rotate_y(deg_to_rad(-90))
	# if Input.is_action_pressed("walk_right"):
		# direction -= transform.basis.x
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

func _on_pepper_body_entered(_body: Node) -> void:
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if(collision.get_collider().name != "Plateforme_sous_sol" and collision.get_collider().name != "Plateforme_etage_0"):
			print ("J'ai touché " + collision.get_collider().name)
			target_velocity.y = JUMP_VELOCITY * 0.5
			score +=1
			count.text = str(score) + " - Gagné !"			

func _on_nao_body_entered(_body: Node) -> void:
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if(collision.get_collider().name != "Plateforme_sous_sol" and collision.get_collider().name != "Plateforme_etage_0"):
			print ("J'ai touché " + collision.get_collider().name)
			score -=1
			count.text = str(score) + " - Perdu !"
			rotate_z(deg_to_rad(90))
			$GUI.rotate_z(deg_to_rad(270))
