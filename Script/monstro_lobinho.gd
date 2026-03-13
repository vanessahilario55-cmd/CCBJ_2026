extends Node3D
var vida = 1
var speed = 2
enum estado {ANDANDO, ATAQUE, MORTO}
var state = estado.ANDANDO
var alvo
var cooldown = true
@onready var cooldown_attack: Timer = $cooldown
@onready var follow: PathFollow3D = $Path3D/PathFollow3D
@onready var anim: AnimationPlayer =$Path3D/PathFollow3D/SpringArm3D/pivot/lobaoo/AnimationPlayer
@onready var lobao: Node3D = $Path3D/PathFollow3D/SpringArm3D/pivot
var dano = 1

func _process(delta: float) -> void:
	match state:
		estado.ANDANDO:
			anim.play("Walk")
			anim.speed_scale = 1
			follow.progress += speed * delta
			lobao.rotation_degrees = Vector3(-90,0.0,0.0)
		estado.ATAQUE:
			lobao.look_at(alvo.global_transform.origin,Vector3.UP)
			anim.speed_scale = 0.4
			anim.play("Attack")
			
		estado.MORTO:
			pass


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and vida >= 1:
		state = estado.ATAQUE
		alvo = body
		GameManager.player["vida"] -= 1


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player") and vida >= 1:
		state = estado.ANDANDO
func attack():
	if cooldown:
		GameManager.player["vida"] -= 1
		alvo.Tremercontrole(0.2,0.3,0.3)
		state = estado.ANDANDO
		cooldown = false
		cooldown_attack.start()
		
func _on_cooldown_timeout() -> void:
	cooldown = true
	pass 
