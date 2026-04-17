extends Bloco

class_name _AbstractFactory

var MaterialDeOutput = "Grafite"

var MaterialDeInput:String
var Quantidade:int

var InformaçãoDeFabricação:Dictionary 

var fabricar:bool

var FabricarCooldown:float = 0
var FabricarTime:float

var ArmazenamentoDeProducao:Array[Item]

var ItemParaReceber:Item

var posDeInput:Vector2
var ExecutarAcao:bool
var BlocoParaPassarItem:Bloco
var fabricou:bool = false

func _init() -> void:
	InformaçãoDeFabricação = {
		"MaterialDeInput":MaterialDeInput,
		"Quantidade":Quantidade
	}

func bloco_criado() -> void:
	super()
	TickManager.TickPlanejamento.connect(atualizar_coisas_da_fabrica)
	TickManager.TickExecucao.connect(executar_acao)
	PreviewDoBloco.visible = true


func atualizar_coisas_da_fabrica() -> void:
	if armazenamento.size() >= 2:
		FabricarCooldown += get_physics_process_delta_time()
	if pode_fabricar():
		fabricar_item()
	if !ArmazenamentoDeProducao.is_empty():
		processar_armazenamento()

func pode_fabricar_item() -> bool:
	var itens:Array[String]
	
	for las in armazenamento:
		itens.append(las.TipoDeItem)
		
	var QuantDeItem:int = itens.count(InformaçãoDeFabricação.get("MaterialDeInput"))
	
	if QuantDeItem >= InformaçãoDeFabricação.get("Quantidade"):
		fabricar = true
	
	return false

func receber_item(_Item:Item) -> void:
	armazenamento.append(_Item)

func pode_receber_item(_Item:Item) -> bool:
	return (armazenamento.size() < 10 and
	 _Item != null and
	 _Item.TipoDeItem == InformaçãoDeFabricação.get("MaterialDeInput"))


func fabricar_item() -> void:
	armazenamento.pop_front()
	armazenamento.pop_front()
	ArmazenamentoDeProducao.append(Item.new(MaterialDeOutput,posDeInput))
	FabricarCooldown = 0

func pode_fabricar() -> bool:
	return FabricarCooldown >= FabricarTime and armazenamento.size() >= 2


func processar_armazenamento() -> void:
	var vizinhos:Array[Vector2] = [Vector2.RIGHT,Vector2.LEFT,Vector2.DOWN,Vector2.UP]
	vizinhos.shuffle()
	print("Processando")
	var GridUsada = GridOcupada.keys()
	GridUsada.shuffle()
	
	for pos in GridUsada:
		for vizin in vizinhos:
			var item:Bloco = ManagerEstruturas.pegar_estrutura(pos+vizin)
			if item:
				if item.has_method("pode_receber_item"):
					if item.pode_receber_item(ArmazenamentoDeProducao.back()):
						if item is AbstractConveyor:
							var posFinal = item.posição+item.LadoDaFrente
							if pegar_vizinho(posFinal) == self:
								continue
						posDeInput = vizin*-1
						var __Item:Item = ArmazenamentoDeProducao.pop_back()
						__Item.LadoDeOrigem = posDeInput
						ArmazenamentoDeProducao.append(__Item)
						ExecutarAcao = true
						BlocoParaPassarItem = item
						return




func executar_acao() -> void:
	if ExecutarAcao:
		BlocoParaPassarItem.receber_item(ArmazenamentoDeProducao.pop_back())
		ExecutarAcao = false
		BlocoParaPassarItem = null
