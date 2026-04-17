extends Bloco

class_name AbstractConveyor

var Informação:Dictionary = {
	"Lado Da Frente": Vector2.ZERO,
	"Lado De Tras": Vector2.ZERO
}

var LadoDaFrente:Vector2
var LadoDeTras:Vector2

var LadoDeOutput:Vector2
var LadoDeInput:Vector2

var limite:int 
var passado:bool

@export var Conveyor:AnimatedSprite2D
@export var SpriteMaster:Node2D
var ladosDetectados:int = 0
var DirInput:Array[int]
var DirOutput:int

#lado do vizinho, direção do vizinho, nome do lado
var Lados:Array = [
	{"offset": Vector2.LEFT,  "dir": 0, },
	{"offset": Vector2.RIGHT, "dir": 180},
	{"offset": Vector2.UP,    "dir": 90,},
	{"offset": Vector2.DOWN,  "dir": 270},
]

var Interagiveis:Array = [AbstractDrill,AbstractFactory]
var posição:Vector2
var minerioteste:Sprite2D
@export var organizadorDeMinerios:Node2D
var mineriostestes:Array[Item]


	#region Basicos
func bloco_criado() -> void:
	super()
	print("EU SOU UMA ESTEIRA FODASTICAAAAAAAAAAAAAAA")
	setar_lados()
	Conveyor.visible = true
	Conveyor.speed_scale = 0.5
	TickManager.TickPlanejamento.connect(atualizar_fisica_da_esteira)
	TickManager.TickExecucao.connect(executar_acao)
	SpriteMaster.rotation = rotation
	rotation = 0

func tem_vizinho_na_frente() -> bool:
	return tem_vizinho(posição + LadoDaFrente)

func setar_lados() -> void:
	posição = pegar_posição().get(0).round()
	LadoDaFrente = Vector2.from_angle(deg_to_rad(direção)).round()
	LadoDeTras = LadoDaFrente * -1
	
	print("eae ",LadoDaFrente,"uiui",LadoDeTras)

func detectar_lados() -> void:
	DirInput.clear()
	#print("PORRAAAAAAAAAAAA")
	for Lado:Dictionary in Lados:
		var offset:Vector2 = Lado.get("offset")
		var offsetApontaPara:int = Lado.get("dir")
		var PosiçãoChecada:Vector2 = posição + offset
		
		if tem_vizinho(PosiçãoChecada):
			var BlocoVizinho:Bloco = pegar_vizinho(PosiçãoChecada)
			if BlocoVizinho is AbstractConveyor:
				if apontado_para_mim(BlocoVizinho.direção,offsetApontaPara):
					DirInput.append(offsetApontaPara)
			else:
				if vizinho_interagivel(posição+offset) and !vizinho_interagivel(posição+LadoDaFrente):
					DirInput.append(offsetApontaPara)

func vizinho_interagivel(VizinhoPos:Vector2) -> bool:
	var a:Bloco = ManagerEstruturas.pegar_estrutura(VizinhoPos)
	return a is AbstractDrill or a is AbstractFactory

func decidir_sprite() -> void:
	var quantidadeDeLadosDetectados:int = DirInput.size()
	match quantidadeDeLadosDetectados:
		0:
			Conveyor.play("anim1_1")
		1:
			if DirInput.get(0) == vec_para_graus(LadoDaFrente):
				Conveyor.play("anim1_1")
			else:
				Conveyor.play("anim1_2")
				Conveyor.flip_v = DirInput.get(0) == fposmod(direção-90,360)
		2:
			if DirInput.has(vec_para_graus(LadoDaFrente)):
				Conveyor.play("anim1_3")
				Conveyor.flip_v = DirInput.has(int(fposmod(vec_para_graus(LadoDaFrente)+90,360)))
			else:
				Conveyor.play("anim1_4")
		3:
			Conveyor.play("anim1_5")
	Conveyor.frame = GeneralInformation.FrameAtual_da_esteira

	#endregion

func passar_item() -> void:
	var bloco:Bloco = ManagerEstruturas.pegar_estrutura(posição + LadoDaFrente)
	if bloco:
		if bloco.has_method("pode_receber_item"):
			if bloco.pode_receber_item(armazenamento.back()) and pode_fazer_acao():
				if !armazenamento.is_empty():
					var _ItemVelho:Item = armazenamento.pop_at(0)
					var _Item:Item = Item.new(_ItemVelho.TipoDeItem,LadoDaFrente*-1)
					remove_child(_ItemVelho)
					bloco.receber_item(_Item)
					cooldownAtual = 0

func receber_item(_Item:Item) -> void:
	armazenamento.append((_Item))
	add_child(_Item)

func pode_receber_item(_Item:Item) -> bool:
	return armazenamento.size() < limite

func atualizar_esteira() -> void:
	detectar_lados()
	decidir_sprite()

func pode_passar_item() -> bool:
	var _Item:Bloco = ManagerEstruturas.pegar_estrutura(posição + LadoDaFrente)
	if _Item:
		if _Item.has_method("pode_receber_item"):
			return tem_vizinho_na_frente() && _Item.pode_receber_item(armazenamento.back())
	return false


func atualizar_fisica_da_esteira() -> void:
	cooldownAtual += get_physics_process_delta_time()
	atualizar_esteira()
	if armazenamento.is_empty():
		return
	else:
		atualizar_itens()

const speed:float = 0.1
const spacing:float = 0.33

var ExecutarAcao:bool

func executar_acao() -> void:
	if ExecutarAcao:
		passar_item()
		ExecutarAcao = false

func atualizar_itens() -> void:
	for i in range(armazenamento.size()):
		armazenamento[i].progresso += speed
		
	for i in range(1, armazenamento.size()):
		var max_progress = armazenamento[i-1].progresso - spacing
		if armazenamento[i].progresso > max_progress:
			armazenamento[i].progresso = max_progress
			
	if armazenamento.size() > 0 and armazenamento[0].progresso >= 1.0:
		ExecutarAcao = pode_passar_item()

func _process(_delta: float) -> void:
	for i in armazenamento.size():
		var _Item:Item = armazenamento[i]
		var blocoResultado:Bloco = pegar_vizinho(pegar_posição().get(0)+LadoDaFrente)
		var posiçãoResultado:Vector2 = LadoDaFrente
		if blocoResultado is AbstractConveyor:
			posiçãoResultado = blocoResultado.LadoDaFrente
		_Item.position = _Item.LadoDeOrigem.lerp(
			(
			(LadoDaFrente*64) - 
			(0.33 * i *64 * 3 * LadoDaFrente)
			),
			_delta*10
		)
		
		
