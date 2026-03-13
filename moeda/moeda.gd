extends RigidBody3D

signal coletado

@export var addValue:int =1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var area3Dhere = $moeda_area
	area3Dhere.area_entered.connect(_coletar)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _coletar(entroNode:Area3D)-> void:
	if !entroNode.owner.is_in_group("player"):
		return
	coletado.emit()
	queue_free()
	# Called every frame. 'delta' is the elapsed time since the previous frame.
func AddScore() -> void:
	GameManager.AddScore(addValue)
