extends CharacterBody2D

@export var velocidade_maxima: float = 400.0
@export var aceleracao: float = 300.0
@export var friccao: float = 200.0
@export var velocidade_rotacao: float = 3.0

var velocidade_atual: float = 0.0

func _physics_process(delta: float) -> void:
	var input_direcao = Input.get_axis("ui_left", "ui_right")
	var input_acelerar = Input.get_axis("ui_down", "ui_up")

	# Gira o carro apenas se estiver se movendo
	if abs(velocidade_atual) > 10.0:
		rotation += input_direcao * velocidade_rotacao * delta * (velocidade_atual / velocidade_maxima)

	# Acelera ou freia
	if input_acelerar != 0:
		velocidade_atual += input_acelerar * aceleracao * delta
		velocidade_atual = clamp(velocidade_atual, -velocidade_maxima / 2, velocidade_maxima)
	else:
		# Aplica fricção para o carro parar devagar
		velocidade_atual = move_toward(velocidade_atual, 0, friccao * delta)

	# Move o carro na direção para onde ele está olhando
	velocity = Vector2.UP.rotated(rotation) * velocidade_atual
	move_and_slide()

	# ... (código atual de movimento do seu jogador)
	move_and_slide()

	# ADICIONE ESTAS LINHAS EXATAMENTE ABAIXO DO MOVE_AND_SLIDE:
	for i in get_slide_collision_count():
		var colisao = get_slide_collision(i)
		var objeto_atingido = colisao.get_collider()
		
		# Verifica se o jogador bateu na bola e aplica o chute
		if objeto_atingido and objeto_atingido.has_method("tomar_chute"):
			objeto_atingido.tomar_chute(velocity)
