extends Bloco

class_name AbstractFactory

#TERMINAR DE FAZER A FABRICA SUPORTAR MAIS DE UM MATERIAL DE INPUT E OUTPUT

var MaterialDeOutput:String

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
		"MaterialDeInput":{
			"Carvão":2,
			"Chumbo":2
		},
		"MaterialDeOutput":{
			"Grafite":1,
			"Vidro":1
		}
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
	var _fabrica:bool = false
	for las in armazenamento:
		itens.append(las.TipoDeItem)
	
	var Informação:Dictionary[String,int] = InformaçãoDeFabricação.get("MaterialDeInput")
	var QuantDeItem:int
	
	for MaterialInput:String in Informação.keys():
		QuantDeItem = itens.count(
			MaterialDeInput
		)
		if QuantDeItem >= Informação.get(MaterialDeInput):
			_fabrica = true
		else:
			_fabrica = false
	
	return _fabrica

func receber_item(_Item:Item) -> void:
	armazenamento.append(_Item)

func pode_receber_item(_Item:Item) -> bool:
	var QuantDeMateriais:Dictionary[String,int]
	var NomeDosItens:Array[String]
	for item in armazenamento:
		NomeDosItens.append(item.TipoDeItem)
	
	for _material:String in InformaçãoDeFabricação.get("MaterialDeInput").keys():
		QuantDeMateriais.set(_material,NomeDosItens.count(_material))
	
	var podeReceber:bool = false
	#var TipoDeItemParaNaoReceber:Array[String]
	if _Item != null:
		print(_Item.TipoDeItem)
		if QuantDeMateriais.get(_Item.TipoDeItem) < 10:
			podeReceber = true
		else:
			podeReceber = false
	else:
		podeReceber = false
	
	return (podeReceber and
	 _Item.TipoDeItem in InformaçãoDeFabricação.get("MaterialDeInput").keys())


func fabricar_item() -> void:
	armazenamento.pop_front()
	armazenamento.pop_front()
		#InformaçãoDeFabricação = {
		#"MaterialDeInput":{
			#"Carvão":2
		#},
		#"MaterialDeOutput":{
			#"Grafite":1
		#}
	#}
	for _Material in InformaçãoDeFabricação.get("MaterialDeOutput").keys():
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
			
			if item and item != self:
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
