extends Node2D

class_name Bloco


var GridOcupada:Dictionary

@export var fodao:int


var direção:int
var rotacionavel:bool
var substituivel:bool
var tamanho:Array
var ghost:bool
var armazenamento:Array[Item]
var time:Dictionary
var VidaMaxima:int
var VidaAtual:float
var corMudavel:bool = false

var cooldownParaAçãoLimite:float = 0
var cooldownAtual:float = 0

const Tamanhos:Dictionary = {
	"1x1": [0],
	"2x2": [-1,0],
	"3x3": [-1,0,1]
}
@export var ColisãoPropria:Area2D
@export var PreviewDoBloco:Sprite2D

var sprite_da_borda:Sprite2D


func _init() -> void:
	Utils.connect("liberar_orfãos",_liberar_se_orfão)
	
func quebrar_bloco() -> void:
	modulate = Color.BLUE_VIOLET
	await get_tree().create_timer(0.1).timeout
	for key in GridOcupada.keys():
		ManagerEstruturas.EspaçoJaOcupado.erase(key)
	GeneralInformation.hud.panel_container_do_minimap.criar_pixels_de_times()
	queue_free()

func pode_fazer_acao() -> bool:
	return cooldownAtual >= cooldownParaAçãoLimite

func tomar_dano(DanoTomado:int) -> void:
	#print("Tomei uma cacetada de:", DanoTomado)
	VidaAtual -= DanoTomado
	if VidaAtual <= 0:
		quebrar_bloco()
		return
	var Og:Color = modulate
	modulate = Color.RED
	await get_tree().create_timer(0.2).timeout
	modulate = Og
	
	
	
#region Settar Coisas Basicas
func _liberar_se_orfão() -> void:
	if not is_inside_tree():
		queue_free()

func setar_coisas_basicas() -> void:
	ghost = false
	for key in GridOcupada.keys():
		GridOcupada.set(key,self)

func pegar_posição() -> Array:
	return GridOcupada.keys()

func bloco_criado() -> void:
	PreviewDoBloco.visible = false
	VidaAtual = VidaMaxima
	TeamHandler.connect("time_mudou",atualizar_borda)
	atualizar_borda(TeamHandler.TimeAtual)
	atualizar_cores_relacionadas_a_times(TeamHandler.TimeAtual)

func pode_mudar_de_cor() -> bool:
	return corMudavel

func atualizar_cores_relacionadas_a_times(_Team:Dictionary) -> void:
	print("NN tenho nada a atualizar")

func atualizar_borda(_Time:Dictionary) -> void:
	if sprite_da_borda:
		sprite_da_borda.visible = _Time != time
	#print("Mudei poura")

func rotacionar(Direção:int) -> void:
	direção += 90 * Direção
	direção = int(fposmod(direção,360))
	#print("rodei")
	ManagerEstruturas.DireçãoSalva = direção

func criar_grid() -> void:
	GridOcupada.clear()
	for x in tamanho:
		for y in tamanho:
			GridOcupada.set(
				Vector2(x,y)+GeneralInformation.PosDoMouseConvertida,
				self)

const BLOCK_BUILD = preload("uid://bfjyncthdjhy3")
var badadum:BlockBuild

func criar_spawn() -> void:
	badadum = BLOCK_BUILD.instantiate()
	badadum.criar(
		ManagerEstruturas.estrutura_ghost.EstruturaAtual
	)
	badadum.connect("acabou_anim",ManagerEstruturas.adicionar_estrutura)
	ManagerEstruturas.estruturasNodes.add_child(badadum)


func colocar_bloco() -> void:
	criar_grid()
	if ManagerEstruturas.verificar_local_valido(GridOcupada.keys()):
		ManagerEstruturas.adicionar_estrutura()
	else:
		GridOcupada.clear()
		#print("Deu Merda")

func pode_rotacionar() -> bool:
	return rotacionavel

#endregion

#region Utilidades

func vec_para_graus(Vec:Vector2) -> int:
	return roundi(fposmod(rad_to_deg(Vec.angle()),360))

func graus_para_vec(Dir:int) -> Vector2i:
	return Vector2.from_angle(Dir).round()

func apontado_para_mim(Dire:int, ofsetdaqui:int) -> bool:
	return Dire == ofsetdaqui

func tem_vizinho(local:Vector2) -> bool:
	return ManagerEstruturas.EspaçoJaOcupado.has(local)

func pegar_vizinho(local:Vector2) -> Bloco:
	return ManagerEstruturas.EspaçoJaOcupado.get(local)
#endregion


func _physics_process(_delta: float) -> void: 
	if ManagerEstruturas.estruturaAtualInstanciada == null:
		if Input.is_action_just_pressed("m1") and ManagerEstruturas.EspaçoJaOcupado.has(
			GeneralInformation.PosDoMouseConvertida) and GridOcupada.has(
				GeneralInformation.PosDoMouseConvertida):
			#ManagerEstruturas.pegar_estrutura(GeneralInformation.PosDoMouseConvertida)
			pass
	else:
		rotation_degrees = direção
		
