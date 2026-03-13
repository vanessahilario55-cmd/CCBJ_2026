extends CharacterBody3D

@onready var pivot = $pivot
@onready var anim = $pivot/buddybuddy/AnimationPlayer
@export var vida = 3
const SPEED = 5.0
@export var JUMP_VELOCITY = 10
@export var dir_vel = 7.5
@export var maxvida: int = 1
var atualv: int
var num_rotacao = deg_to_rad(0)

func _ready() -> void:
	atualv = maxvida

func _process(delta):

	animation(delta)

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("pular") and is_on_floor():
		anim.play("Jump")
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector( "direita", "esquerda","tras" , "frente")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

		
	if direction:
		
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		anim.play("Walk")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
func animation(delta):
	if is_on_floor():
		var andando = false
		if Input.is_action_pressed("frente"):
			andando = true
			
			num_rotacao = deg_to_rad(0)
			rotacionar(delta)
			if Input.is_action_pressed("esquerda"):
				num_rotacao = deg_to_rad(45)
				rotacionar(delta)
			if Input.is_action_pressed("direita"):
				num_rotacao = deg_to_rad(-45)
				rotacionar(delta)
			
		if  Input.is_action_pressed("tras"):
			
			andando = true
			
			num_rotacao = deg_to_rad(180)
			rotacionar(delta)
			if Input.is_action_pressed("esquerda"):
				
				num_rotacao = deg_to_rad(135)
				rotacionar(delta)
			if Input.is_action_pressed("direita"):
				num_rotacao = deg_to_rad(-135)
				rotacionar(delta)
		if  Input.is_action_pressed("esquerda"):
			andando = true
			num_rotacao  = deg_to_rad(90)
			rotacionar(delta)
			
		if Input.is_action_pressed("direita"):
			andando = true
			num_rotacao  = deg_to_rad(-90)
			rotacionar(delta)
		#else:
			#andando = false
			#anim.play("Idle")
func rotacionar(delta):
	pivot.rotation.y = lerp_angle(pivot.rotation.y, num_rotacao, dir_vel * delta)
	
func seve():
	var save_dict ={
		"filename" : get_scene_file_path(),
		"pos_x" : position.x,
		"pos_y" : position.y,
		"pos_z" : position.z,
		"current_health" : vida,
	}
	return save_dict


func vidaa(add: int)->void:
	atualv += add
	
	if atualv > maxvida:
		atualv = maxvida
		print(atualv)
	elif atualv <= 0:
		print("axçlaç")
		atualv = 0
		owner.hide()
	
	if owner.is_in_group("player"):
		GameManager.gameManagerInScene.AddLife(add)


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		vidaa(atualv)
