extends Componente

class_name ManagerDeEstruturas

var estruturasNodes: EstruturasPlaceHolder
var estrutura_ghost: EstruturaGhost
var estruturaSelecionada:PackedScene = null
var estruturaAtualInstanciada:Bloco = null

var EspaçoJaOcupado:Dictionary[Vector2,Bloco]
var DireçãoSalva:int
var ItemTrocado:bool
var idxDeBloco:int = 0

var novaInstancia:Bloco

var estruturasTeste:Dictionary[String, PackedScene]



func _ready() -> void:
	estruturasTeste = {
	"0": null,
	"1": BaseDeDados.pegar_bloco("Broca"), #broca
	"2": BaseDeDados.pegar_bloco("Esteira"), #esteira
	"3": BaseDeDados.pegar_bloco("Nucleo"), #nucleo
	"4": BaseDeDados.pegar_bloco("Duo"), #duo
	"5": BaseDeDados.pegar_bloco("PrensaDeGrafite")
}

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed():
		if event.as_text() in ["0","1","2","3","4","5","6","7","8","9"]:
			estruturaSelecionada = estruturasTeste.get(event.as_text())
			ItemTrocado = true
	
	
func bloco_pode_ser_substituido(Posição:Vector2) -> bool:
	var bloco:Bloco = EspaçoJaOcupado.get(Posição)
	return bloco.substituivel

const offset:Vector2i = Vector2i(85,76)

func verificar_local_valido(Posições:Array) -> bool:
	var background:TileMapLayer = GeneralInformation.NodeManagerDeMapa.background_layer
	var result:bool = false
	for posição in Posições:
		if EspaçoJaOcupado.has(posição):
			return false
		
		for x in estrutura_ghost.EstruturaAtual.tamanho:
			for y in estrutura_ghost.EstruturaAtual.tamanho:
				var pos:Vector2 = (background.local_to_map(
					to_local(get_global_mouse_position())
						) + offset + Vector2i(x,y)
					)
				var tileData:TileData = background.get_cell_tile_data(pos)
				if tileData == null:
					return false
				if tileData.get_custom_data("Solido"):
					return false
		if pegar_estrutura_atual() is AbstractDrill:
			if ManagerOre.GridDeMinerio.has(posição + Vector2(offset)):
				result = true
	if pegar_estrutura_atual() is AbstractDrill:
		return result
	return true

func substituir_bloco() -> void:
	push_error("Qual foi kct")
	return

func deletar_estrutura(Posição:Vector2) -> void:
	for criança:Bloco in estruturasNodes.get_children():
		if criança.GridOcupada.get(Posição,false):
			for pos in criança.GridOcupada.keys():
				EspaçoJaOcupado.erase(pos)
			criança.queue_free()
	GeneralInformation.hud.panel_container_do_minimap.criar_pixels_de_times()


var border = preload("uid://c7kbpwiwcc8vk")

func adicionar_estrutura() -> void:
	
	novaInstancia = estruturaSelecionada.instantiate()
	
	estruturaAtualInstanciada = estrutura_ghost.EstruturaAtual
	
	novaInstancia.name += str(idxDeBloco)
	idxDeBloco += 1
	
	novaInstancia.direção = estruturaAtualInstanciada.direção
	novaInstancia.GridOcupada = estruturaAtualInstanciada.GridOcupada.duplicate(true)
	novaInstancia.position = estruturaAtualInstanciada.position
	novaInstancia.rotation_degrees = estruturaAtualInstanciada.rotation_degrees
	novaInstancia.time = GeneralInformation.playerAtual.time.duplicate(true)
	novaInstancia.setar_coisas_basicas()
	if novaInstancia is AbstractCore:
		print("laskada ",novaInstancia.armazenamentoDoNucleo)
	novaInstancia.bloco_criado()
	EspaçoJaOcupado.merge(novaInstancia.GridOcupada)
	GeneralInformation.hud.panel_container_do_minimap.criar_pixels_de_times()
	novaInstancia.sprite_da_borda = Sprite2D.new()
	novaInstancia.sprite_da_borda.texture = border
	novaInstancia.sprite_da_borda.position = decidir_posição_da_borda(novaInstancia.tamanho)
	novaInstancia.sprite_da_borda.modulate = novaInstancia.time.get("CorDoTime")
	novaInstancia.sprite_da_borda.visible = false
	novaInstancia.add_child(novaInstancia.sprite_da_borda)
	estruturasNodes.add_child(novaInstancia)
	
	estrutura_ghost.trocar_item()
	print("Estrutura Adicionada")

func decidir_posição_da_borda(tamanho:Array) -> Vector2:
	var posição:Vector2
	if tamanho.size() == 1:
		posição = Vector2(0,0)
	if tamanho.size() == 2:
		posição = Vector2(-16,16)
	if tamanho.size() == 3:
		posição = Vector2(-16,48)
	return posição

func pegar_estrutura(posição:Vector2) -> Bloco:
	#print("peguei ", EspaçoJaOcupado.get(posição))
	return EspaçoJaOcupado.get(posição)

func limpar_todas_estruturas() -> void:
	EspaçoJaOcupado.clear()
	for child in estruturasNodes.get_children():
		child.queue_free()

func pegar_estrutura_atual() -> Bloco:
	return estrutura_ghost.EstruturaAtual
	
func tem_estrutura_atual() -> bool:
	if estruturaSelecionada == null:
		return false
	return true
