extends Bloco

class_name AbstractDrill

var velocidadeDeMineração:float
var MinerioDetectado:String

@export var spriteTotal:Node2D

@export var DrillRotator:Sprite2D
@export var DrillTop1:Sprite2D
@export var DrillTop2:Sprite2D
@export var DrillBody:Sprite2D
@export var Fumaça:GPUParticles2D

var MiningCooldown:float
var MiningTime:float = 1.2
var Interagiveis:Array = [AbstractConveyor]
var MineriosDetectados:Array[String]

func _ready() -> void:
	DrillRotator.visible = true
	DrillTop1.visible = true
	DrillTop2.visible = true
	DrillBody.visible = true
	Fumaça.emitting = false

func bloco_criado() -> void:
	super()
	#print("EU SOU UMA BROCA FODASTICAAAAAAAAAAAAAAA")
	detectar_minerio()
	Fumaça.emitting = true
	var tween:Tween = DrillRotator.create_tween().set_loops(0)
	tween.tween_property(DrillRotator,"rotation",TAU,3).from(0)
	mudar_cor()
	Fumaça.amount_ratio = 0.1
	TickManager.TickPlanejamento.connect(atualizar_fisica_da_broca)
	TickManager.TickExecucao.connect(executar_acao)


func mudar_cor() -> void:
	if MinerioDetectado.is_empty():
		DrillTop2.modulate = Color.from_string("b28768",Color.WHITE)
	else:
		DrillTop2.modulate = ManagerOre.pegar_cor_do_minerio(MinerioDetectado)

const offset:Vector2 = Vector2i(85,76)

func detectar_minerio() -> void:
	MineriosDetectados.clear()
	var temp_dict:Dictionary
	for posição in GridOcupada.keys():
		if ManagerOre.tem_minerio(posição+offset):
			ManagerOre.pegar_minerio_na_posição(posição+offset)
			MineriosDetectados.append(ManagerOre.pegar_nome_do_minerio(posição+offset))
	if MineriosDetectados.is_empty():
		return
	for key in MineriosDetectados:
		#print(key)
		if temp_dict.has(key):
			temp_dict[key] += 1
		else:
			temp_dict[key] = 1
	
	temp_dict.sort()
	var item:String
	if temp_dict.values().max() == temp_dict.values().min():
		item = temp_dict.keys().get(0)
	else:
		item = temp_dict.find_key(temp_dict.values().max())
		
	MinerioDetectado = item.erase(0)
	mudar_cor()

func processar_armazenamento() -> void:
	var vizinhos:Array[Vector2] = [Vector2.RIGHT,Vector2.LEFT,Vector2.DOWN,Vector2.UP]
	vizinhos.shuffle()
	vizinhos.shuffle()
	vizinhos.shuffle()
	if armazenamento.size() < 10 and pode_minerar():
		var _Item:Item = Item.new(MinerioDetectado,Vector2.ZERO)
		armazenamento.append(_Item)
		MiningCooldown = 0
	#print("Minerou rou ras rar")
	for pos in GridOcupada.keys():
		for vizin in vizinhos:
			var item:Bloco = ManagerEstruturas.pegar_estrutura(pos+vizin)
			if item and !armazenamento.is_empty():
				if item.has_method("pode_receber_item"):
					if item.pode_receber_item(armazenamento.back()):
						var posDeInput = vizin*-1
						var __Item = armazenamento.pop_back()
						__Item.LadoDeOrigem = posDeInput
						armazenamento.append(__Item)
						ExecutarAcao = true
						BlocoParaPassarItem = item
						return

var ExecutarAcao:bool
var BlocoParaPassarItem:Bloco
var minerou:bool = false

func pode_minerar() -> bool:
	return MiningCooldown >= MiningTime

func executar_acao() -> void:
	if ExecutarAcao:
		BlocoParaPassarItem.receber_item(armazenamento.pop_back())
		ExecutarAcao = false
		BlocoParaPassarItem = null

func atualizar_fisica_da_broca() -> void:
	processar_armazenamento()
	MiningCooldown += get_physics_process_delta_time()
	
