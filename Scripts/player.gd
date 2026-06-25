extends CharacterBody3D
# Velocidade de movimento do jogador
const VELOCIDADE = 7.0
# Puxa a força da gravidade configurada no projeto
var gravidade = ProjectSettings.get_setting("physics/3d/default_gravity")
func _physics_process(delta):
# Aplica a gravidade se o jogador estiver no ar
	if not is_on_floor():
		velocity.y -= gravidade * delta
# Captura os comandos das Setas do Teclado (pré-configuradas no Godot)
	var vetor_entrada = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
# Transforma o input do teclado em coordenadas 3D de direção (Eixos X e Z)
	var direcao = Vector3(vetor_entrada.x, 0, vetor_entrada.y)
# Se o aluno estiver pressionando alguma tecla, move o personagem
	if direcao != Vector3.ZERO:
		velocity.x = direcao.x * VELOCIDADE
		velocity.z = direcao.z * VELOCIDADE
	else:
# Se soltar as teclas, para a bola gradualmente
		velocity.x = move_toward(velocity.x, 0, VELOCIDADE)
		velocity.z = move_toward(velocity.z, 0, VELOCIDADE)
# Aplica o movimento calculando as físicas e as colisões
	move_and_slide()
