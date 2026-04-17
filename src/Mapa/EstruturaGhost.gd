extends Node2D

class_name EstruturaGhost

var EstruturaAtual:Bloco
var direçãoDaRotação:int = 0
var arrow = preload("uid://cc3seuusm6tnm")

func _ready() -> void:
	ManagerEstruturas.estrutura_ghost = self
	TeamHandler.connect("time_mudou",mudar_cor)

func _input(event: InputEvent) -> void:
	if not ManagerEstruturas.tem_estrutura_atual():
		return
	if event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			direçãoDaRotação = -1
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			direçãoDaRotação = 1
	if Input.is_action_just_pressed("Rotacionar"):
		direçãoDaRotação = 1
	if Input.is_action_just_pressed("Reverse Rotacionar"):
		direçãoDaRotação = -1

	if direçãoDaRotação != 0 and EstruturaAtual.pode_rotacionar():
		EstruturaAtual.rotacionar(direçãoDaRotação)
		EstruturaAtual.direção = ManagerEstruturas.DireçãoSalva
		EstruturaAtual.rotation_degrees = EstruturaAtual.direção
		direçãoDaRotação = 0

func _process(_delta: float) -> void:
	if EstruturaAtual:
		if Input.is_action_pressed("m1") or Input.is_action_just_pressed("Colocar Bloco"):
			EstruturaAtual.colocar_bloco()
	if Input.is_action_pressed("m2"):
		if ManagerEstruturas.pegar_estrutura(GeneralInformation.PosDoMouseConvertida):
			ManagerEstruturas.deletar_estrutura(GeneralInformation.PosDoMouseConvertida)



func trocar_item() -> void:
	print("Troquei")
	print("aaaaa")
	if EstruturaAtual:
		EstruturaAtual.queue_free()
	EstruturaAtual = ManagerEstruturas.estruturaSelecionada.instantiate()
	print("Salvo ", ManagerEstruturas.DireçãoSalva)
	if EstruturaAtual.pode_rotacionar():
		print("Troquei")
		EstruturaAtual.direção = ManagerEstruturas.DireçãoSalva
	EstruturaAtual.ghost = true
	
	if EstruturaAtual.pode_rotacionar():
		var Sprite:Sprite2D = Sprite2D.new()
		Sprite.texture = arrow
		Sprite.z_index = -1
		Sprite.rotate(deg_to_rad(90))
		EstruturaAtual.add_child(Sprite)
	if EstruturaAtual.has_method("mudar_cor"):
		EstruturaAtual.mudar_cor()
		
	EstruturaAtual.atualizar_cores_relacionadas_a_times(TeamHandler.TimeAtual)
	EstruturaAtual.rotation_degrees = EstruturaAtual.direção
	EstruturaAtual.position = GeneralInformation.PosDoMouseConvertidaParaMouse
	add_child(EstruturaAtual)

	ManagerEstruturas.ItemTrocado = false

func mudar_cor(_Time) -> void:
	if EstruturaAtual == null:
		return
	EstruturaAtual.atualizar_cores_relacionadas_a_times(_Time)

func _physics_process(_delta: float) -> void:
	if not ManagerEstruturas.tem_estrutura_atual():
		if not get_children().is_empty():
			var filho:Node2D = get_children().get(0)
			filho.queue_free()
		return
	
	if ManagerEstruturas.ItemTrocado:
		trocar_item()
	
	EstruturaAtual.criar_grid()
	EstruturaAtual.rotation_degrees = EstruturaAtual.direção
	EstruturaAtual.position = GeneralInformation.PosDoMouseConvertidaParaMouse
	
	if ManagerEstruturas.verificar_local_valido(EstruturaAtual.GridOcupada.keys()):
		EstruturaAtual.modulate = Color(1.5,1.5,1.5,0.6)
	else:
		EstruturaAtual.modulate = Color.from_string("ff9999",Color.WHITE)
		
	if EstruturaAtual is AbstractDrill:
		EstruturaAtual.detectar_minerio()
	if EstruturaAtual.tamanho == EstruturaAtual.Tamanhos.get("1x1"):
		EstruturaAtual.position += Vector2(16,16)

	
