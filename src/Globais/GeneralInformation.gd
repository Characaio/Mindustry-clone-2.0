extends Node2D

var PosDoMouseBase:Vector2
var PosDoMouseConvertida:Vector2
var PosDoMouseConvertidaParaMouse:Vector2
var backgroundlayer:TileMapLayer

var FrameAtual_da_esteira:int = 0
var QuantidadeDeFrames_da_esteira:int = 4
var delay_da_esteira:float = 0
var tempo_da_esteira: float = 0.1
var progresso:float = 0
var VelocidadeDaEsteira:float
var id:Array[Vector2]

var hud:Hud

var CoresDoPlayer:Array[AbstractCore]
var armazenamentoTotal:int
var playerAtual:Player
var NodeDoManagerDeProjeteis:Node2D
var NodeManagerDeMapa:ManagerDeMapa
var SceneHandlerNode:SceneHandler

const debug:bool = false

func settar_player(player:Player) -> void:
	playerAtual = player

func settar_manager_de_mapa(mapa:ManagerDeMapa) -> void:
	NodeManagerDeMapa = mapa

func settar_scene_handler(handler:SceneHandler) -> void:
	SceneHandlerNode = handler

func settar_hud(hudNova:Hud ) -> void:
	hud = hudNova



func settar_manager_de_projeteis(node:Node2D) -> void:
	NodeDoManagerDeProjeteis = node

func adicionar_nucleo(nucleo:AbstractCore) -> void:
	print("pias ",nucleo.armazenamentoDoNucleo)
	CoresDoPlayer.append(nucleo)
	atualizar_armazem()

var Times:Array[String] = [
	"Crux",
	"Sharded",
]
var TimeAtual:String = "Crux"

var ArmazemDosTimes:Dictionary[String,Dictionary] = {
	"Crux": {},
	"Sharded": {},
	"Malis": {},
	"Green": {},
	"Blue": {},
	"Derelict": {},
}

func atualizar_armazem() -> void:
	armazenamentoTotal = 0
	var coresin:Array[AbstractCore]
	for core:AbstractCore in CoresDoPlayer:
		if core:
			coresin.append(core)
			if core.time == playerAtual.time:
				print("HHHHHHHHHH ", core.armazenamentoDoNucleo)
				armazenamentoTotal += core.armazenamentoDoNucleo
	CoresDoPlayer = coresin
	hud.atualizar_armazenamento(armazenamentoTotal)

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Abrir Planeta"):
		print("Fudido")
		HandlerScene.mudar_cena()
	if not backgroundlayer:
		return
	
	delay_da_esteira += delta
	#print('frame atual: ',FrameAtual)
	if delay_da_esteira >= tempo_da_esteira:
		delay_da_esteira = 0
		FrameAtual_da_esteira = (FrameAtual_da_esteira+1) % QuantidadeDeFrames_da_esteira
	
	PosDoMouseBase = get_global_mouse_position()
	if PosDoMouseConvertida != Vector2(backgroundlayer.local_to_map(PosDoMouseBase)):
		PosDoMouseConvertida = floor(PosDoMouseBase/32)
		#print(PosDoMouseConvertida)
	PosDoMouseConvertidaParaMouse = PosDoMouseConvertida * 32
