extends Node2D

class_name ManagerDeOre

var GridDeMinerio:Dictionary[Vector2,Dictionary]

var DataBaseDeMinerio:Dictionary[String,Dictionary] = {
	"Cobre":{
		"nome": "4Cobre",
		"Nivel de Mineração": 0,
		"prioridade": 0,
		"Cor": Color.from_rgba8(200,164,117),
		"Dureza": 1,
		"Sprite": preload("uid://ca85icp2stg38"),
		"sprite1": Vector2i(0,2),
		"sprite2": Vector2i(1,2),
		"sprite3": Vector2i(2,2)},
	"Chumbo":{
		"nome": "5Chumbo",
		"Nivel de Mineração": 0,
		"prioridade": 0,
		"Cor": Color.from_rgba8(142,133,162),
		"Dureza": 1.2,
		"Sprite": preload("uid://dmsvxu5ayfkdk"),
		"sprite1": Vector2i(0,4),
		"sprite2": Vector2i(1,4),
		"sprite3": Vector2i(2,4)},
	"Carvão":{
		"nome": "3Carvão",
		"Nivel de Mineração": 0,
		"prioridade": 0,
		"Cor": Color.from_rgba8(53,53,53),
		"Dureza": 1.1,
		"Sprite": preload("uid://cfn3diu54htut"),
		"sprite1": Vector2i(0,1),
		"sprite2": Vector2i(1,1),
		"sprite3": Vector2i(2,1)},
	"Titanio":{
		"nome": "2Titanio",
		"Nivel de Mineração": 0,
		"prioridade": 1,
		"Cor": Color.from_rgba8(120,141,207),
		"Dureza": 1.6,
		"Sprite": preload("uid://csqopmtcq5k8b"),
		"sprite1": Vector2i(0,7),
		"sprite2": Vector2i(1,7),
		"sprite3": Vector2i(2,7)},
	"Torio":{
		"nome": "1Torio",
		"Nivel de Mineração": 0,
		"prioridade": 2,
		"Cor": Color.from_rgba8(205,159,207),
		"Dureza": 2,
		"Sprite": preload("uid://r7jv6liqol1v"),
		"sprite1": Vector2i(0,3),
		"sprite2": Vector2i(1,3),
		"sprite3": Vector2i(2,3)},
	"Sucata":{
		"nome":"6Sucata",
		"Nivel de Mineração": 0,
		"prioridade": -1,
		"Cor": Color.from_rgba8(224,178,141),
		"Dureza": 0,
		"Sprite": preload("uid://c6yn545w5s1ce"),
		"sprite1": Vector2i(0,5),
		"sprite2": Vector2i(1,5),
		"sprite3": Vector2i(2,5)},
	"Grafite":{
		"Sprite": preload("uid://ccwawimvmnwl3")
	},
	"Vidro":{
		"Sprite":preload("uid://b8h8cygsvlcpt")
	}
	}
	#cor da sucata é RGB(224,178,141) Vector2i(x,5)
func tem_minerio(Posição:Vector2) -> bool:
	return GridDeMinerio.has(Posição)

func pegar_minerio_na_posição(Posição:Vector2) -> Dictionary:
	return GridDeMinerio.get(Posição).duplicate(true)
	
func pegar_nome_do_minerio(Posição:Vector2) -> String:
	return GridDeMinerio.get(Posição).get("nome")
	
func pegar_minerio_do_DB(Minerio:String) -> Dictionary:
	return DataBaseDeMinerio.get(Minerio).duplicate(true)

func tile_valido_para_colocar_minerio(PosFinal:Vector2i) -> bool:
	var resultado: bool = false
	if GeneralInformation.NodeManagerDeMapa.TilesValidos.has(PosFinal):
		resultado = true
	if GridDeMinerio.has(Vector2(PosFinal)):
		resultado = false
	
	return resultado


#IMPLEMENTAR---
#NoiseMap para ter areas com e sem minerio
#Implementar nivel de chance de aparição com base no minerio, essa chance vai estar em
#DatabaseDeMinerio, ele sera um atributo
func colocar_minerio(Posição:Vector2,Minerio:String) -> void:
	var BaseChance:float = 0.4
	var limitex:int = 4
	var limitey:int = 4
	
	var limitexDaInterferencia:int = 2
	var limiteyDaInterferencia:int = 2
	
	limitex += randi_range(-2,2)
	limitey += randi_range(-2,2)
	
	for x in range(-limitex,limitex):
		for y in range(-limitey,limitey):
			var _Pos:Vector2 = Vector2(x,y)
			var Interferencia:Vector2 = Vector2(
				randi_range(-limitexDaInterferencia,limitexDaInterferencia),
				randi_range(-limiteyDaInterferencia,limiteyDaInterferencia)
			)
			var _PosFinal:Vector2 = Vector2(Posição) + _Pos + Interferencia
			if randf() > BaseChance and tile_valido_para_colocar_minerio(Vector2i(_PosFinal)):
				GridDeMinerio.set(_PosFinal,pegar_minerio_do_DB(Minerio))
				GeneralInformation.NodeManagerDeMapa.ore_layer.set_cell(_PosFinal,
				1,
				ManagerOre.pegar_sprite(_PosFinal))

func pegar_cor_do_minerio(Minerio:String) -> Color:
	#print("Minaetzgbh: ", Minerio)
	var CorBase:Color = DataBaseDeMinerio.get(Minerio).get("Cor")
	return CorBase
	
func pegar_sprite_via_string(NomeDoMinerio:String) -> Sprite2D:
	var Sprite:Sprite2D = Sprite2D.new()
	
	Sprite.texture = DataBaseDeMinerio.get(NomeDoMinerio).get("Sprite")
	return Sprite

func pegar_sprite(Posição:Vector2) -> Vector2i:
	var SpriteDecidido:String = "sprite" + str(randi_range(1,3))
	return pegar_minerio_na_posição(Posição).get(SpriteDecidido)
