
extends Node2D

class_name ManagerDeMapa

var TipoDeMineros:Array[String] = ["Cobre","Chumbo","Carvão","Titanio","Torio","Sucata"]

@onready var ore_layer: TileMapLayer = %OreLayer
@onready var background_layer: TileMapLayer = %BackgroundLayer

@onready var height_map: Sprite2D = $HeightMap
@onready var heat_map: Sprite2D = $HeatMap
@onready var heat_map_2: Sprite2D = $HeatMap2


func _ready() -> void:
	GeneralInformation.backgroundlayer = background_layer
	gerar_mapa()

var width:int = 200
var height:int = 200
enum {
	NIVEL_DA_TERRA = 1,
	NIVEL_DA_GRAMA = 2,
	NIVEL_DA_PEDRA = 3,
	NIVEL_DA_PAREDE2 = 4,
}
var corDosBlocos:Dictionary[Vector2,Color] = {
	Vector2(0,0):Color.from_string("#623C35",Color.WHITE),
	Vector2(1,0):Color.from_string("#623C35",Color.WHITE),
	Vector2(2,0):Color.from_string("#895841",Color.WHITE),
	Vector2(3,0):Color.from_string("#895841",Color.WHITE),
	Vector2(4,0):Color.from_string("#895841",Color.WHITE),
	Vector2(5,0):Color.from_string("#6AA95E",Color.WHITE),
	Vector2(6,0):Color.from_string("#6AA95E",Color.WHITE),
	Vector2(7,0):Color.from_string("#6AA95E",Color.WHITE),
	
	Vector2(0,1):Color.from_string("#4E904F",Color.WHITE),
	Vector2(1,1):Color.from_string("#4E904F",Color.WHITE),
	Vector2(2,1):Color.from_string("#472D22",Color.WHITE),
	Vector2(3,1):Color.from_string("#472D22",Color.WHITE),
	Vector2(4,1):Color.from_string("#472D22",Color.WHITE),
	Vector2(5,1):Color.from_string("#8C8C8C",Color.WHITE),
	Vector2(6,1):Color.from_string("#8C8C8C",Color.WHITE),
	Vector2(7,1):Color.from_string("#8C8C8C",Color.WHITE),
	
	Vector2(0,2):Color.from_string("#6B4474",Color.WHITE),
	Vector2(1,2):Color.from_string("#6B4474",Color.WHITE),
	Vector2(2,2):Color.from_string("#6B4474",Color.WHITE),
	Vector2(3,2):Color.from_string("#BA914D",Color.WHITE),
	Vector2(4,2):Color.from_string("#BA914D",Color.WHITE),
	Vector2(5,2):Color.from_string("#706F74",Color.WHITE),
	Vector2(6,2):Color.from_string("#706F74",Color.WHITE),
	Vector2(7,2):Color.from_string("#675B53",Color.WHITE),
	
	Vector2(0,3):Color.from_string("#675B53",Color.WHITE),
	Vector2(1,3):Color.from_string("#3C3838",Color.WHITE),
	Vector2(2,3):Color.from_string("#3C3838",Color.WHITE),
	Vector2(3,3):Color.from_string("#3C4448",Color.WHITE),
	Vector2(4,3):Color.from_string("#3C4448",Color.WHITE),
	Vector2(5,3):Color.from_string("#567148",Color.WHITE),
	Vector2(6,3):Color.from_string("#567148",Color.WHITE),
	Vector2(7,3):Color.from_string("#567148",Color.WHITE),
}
const BlocosDoBioma1:Array[Array] = [
		[
			Vector2(5,0),
			Vector2(6,0),
			Vector2(7,0),
		],
		[
			Vector2(2,0),
			Vector2(3,0),
			Vector2(4,0),
		],
		[
			Vector2(5,1),
			Vector2(6,1),
			Vector2(7,1),
		],
		[
			Vector2(0,1),
			Vector2(1,1),
		],
		[
			Vector2(5,2),
			Vector2(6,2),
		],
		[
			Vector2(1,3),
			Vector2(2,3),
		],
		[
			Vector2(3,3),
			Vector2(4,3),
		],
		
	]

const BlocoDoBioma2:Array[Array] = [
	[
		Vector2(2,1),
		Vector2(3,1),
		Vector2(4,1),
	],
	[
		Vector2(0,2),
		Vector2(1,2),
		Vector2(2,2),
	],
	[
		Vector2(5,1),
		Vector2(6,1),
		Vector2(7,1),
	],
	[
		Vector2(5,3),
		Vector2(6,3),
		Vector2(7,3)
	],
	[
		Vector2(7,2),
		Vector2(0,3)
	],
	[
		Vector2(1,3),
		Vector2(2,3),
	],
	[
		Vector2(3,3),
		Vector2(4,3),
	],
]
var texturasDosBlocos:Array[Array] = [
	
]

var HeightLevels:int = 8


var quantidadeDeMineriosParaColocar:int = 200
const offset:Vector2i = Vector2i(85,76)
 
func _init() -> void:
	texturasDosBlocos.append(BlocosDoBioma1)
	texturasDosBlocos.append(BlocoDoBioma2)

func pode_minerio(posione:Vector2i) -> bool:
	var pos:Vector2 = posione + offset
	var tileData:TileData = background_layer.get_cell_tile_data(pos)
	if tileData == null:
		return false
	return tileData.get_custom_data("Solido")

var TilesValidos:Array[Vector2i]
var BiomeLevels:int = 3

var valorOffsetBioma:float = 0.4
var valorOffsetHeight:float = 0.6
var normalizadorBioma:float = 0.5
var normalizadorHeight:float = 0.5
var TexturaHeightMap:NoiseTexture2D
var BiomeHeightMap:NoiseTexture2D


func abrir_planeta() -> void:
	GeneralInformation.SceneHandlerNode.mudar_cena()


func pegar_valor_height_transformado(x:float,y:float) -> int:
	var ValorHeight:float = (
		TexturaHeightMap.noise.get_noise_2d(x,y)
		 + valorOffsetHeight) * normalizadorHeight
	ValorHeight = pow(snappedf(abs(ValorHeight),0.1),0.8) * HeightLevels
	if ValorHeight >= 8:
		ValorHeight = 7
	return int(ValorHeight)

func pegar_valor_bioma_transformado(x:float,y:float) -> int:
	var ValorBiome:float = (
		BiomeHeightMap.noise.get_noise_2d(x,y) 
		+ valorOffsetBioma) * normalizadorBioma
	ValorBiome = (pow(snappedf(abs(ValorBiome),0.1),2) * 10) -1
	ValorBiome = clamp(ValorBiome,0,1)
	return int(ValorBiome)

func criar_informações(x:int, y:int) -> void:
	if not background_layer.get_cell_tile_data(Vector2i(x,y)).get_custom_data("Solido"):
		TilesValidos.append(Vector2i(x,y))

func criar_tile(x:int,y:int) -> void:
	var texturas:Array = texturasDosBlocos\
	[pegar_valor_bioma_transformado(x,y)][pegar_valor_height_transformado(x,y)]
	var Variação:int = randi_range(0,texturas.size()-1)
	var Posição:Vector2 = texturas.get(Variação)
	background_layer.set_cell(Vector2(x,y),3,Posição,0)
	criar_informações(int(x),int(y))

func criar_sombra(_x:int,_y:int) -> void:
	pass

func gerar_mapa() -> void:
	TilesValidos.clear()
	ore_layer.clear()
	ManagerOre.GridDeMinerio.clear()
	background_layer.clear()
	ManagerEstruturas.limpar_todas_estruturas()
	TexturaHeightMap = height_map.texture
	BiomeHeightMap = heat_map_2.texture
	for x in range(width):
		for y in range(height):
			criar_tile(x,y)
	GeneralInformation.settar_manager_de_mapa(self)
	criar_minerios()
	if GeneralInformation.hud:
		GeneralInformation.hud.panel_container_do_minimap.atualizar_minimap()

func criar_minerios() -> void:
	for i in range(quantidadeDeMineriosParaColocar):
		var SpawnDeMinerio:Vector2i = TilesValidos.pick_random()
		ManagerOre.colocar_minerio(SpawnDeMinerio,TipoDeMineros.pick_random())
		
