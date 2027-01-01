extends CharacterBody3D

@onready var carte_texte_1 = get_parent().get_node("Carte/Carte/Label_carte") as Label3D
@onready var carte_texte_2 = get_parent().get_node("Carte/Carte2/Label_carte2") as Label3D
@onready var carte_texte_3 = get_parent().get_node("Carte/Carte3/Label_carte2") as Label3D

var dates =["2014", "2018", "2022"]
var bonne_date = "2014"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	carte_texte_1.text = dates[0]
	carte_texte_2.text = dates[1]
	carte_texte_3.text = dates[2]
