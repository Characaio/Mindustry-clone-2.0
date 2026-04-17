extends PanelContainer

class_name MinimapaContainer

var texturaDoMinimapaLowRes:ImageTexture
var texturaDoMinimapaHighRes:ImageTexture
@onready var panel_container_do_minimap: PanelContainer = $"."
@onready var mini_mapa: TextureRect = %MiniMapa
@onready var playerMini: Sprite2D = $MiniMapa/Icon2

var HighResMapImg:Image
var LowResMapImg:Image

func _ready() -> void:
	mandagermapa = GeneralInformation.NodeManagerDeMapa
	TeamHandler.connect("time_mudou",mudar_cor)

func mudar_cor(time:Dictionary) -> void:
	var cor:Color = time.get("CorDoTime") 
	playerMini.modulate = cor

##eu nn faço ideia pq os valores q essa variavel podem ter funcionam, só confia na magia
var EscalaDoMiniPlayer:int = 32
##eu nn faço ideia pq os valores q essa variavel podem ter funcionam, só confia na magia
var EscalaDeMiniMap:float = 1

func atualizar_mini_player(playerAtual:Player) -> void:
	playerMini.position = playerAtual.position/EscalaDoMiniPlayer + offset * EscalaDeMiniMap
	playerMini.rotation = playerAtual.rotation + deg_to_rad(90)
	playerMini.modulate = playerAtual.time.get("CorDoTime")

var minimapaAberto:bool = false

func toogle_minimapa() -> void:
	print("Mudei o mapinha")
	var view := get_window().size
	print(view)
	minimapaAberto = not minimapaAberto
	if minimapaAberto:
		panel_container_do_minimap.set_anchors_preset(Control.PRESET_CENTER)
		panel_container_do_minimap.set_position(Vector2(0,0))
		mini_mapa.texture = texturaDoMinimapaHighRes
		
		playerMini.scale = Vector2(0.25,0.25)
		EscalaDeMiniMap = 2
		EscalaDoMiniPlayer = 16
		panel_container_do_minimap.size = view
	else:
		panel_container_do_minimap.set_anchors_preset(Control.PRESET_TOP_RIGHT)
		panel_container_do_minimap.set_position(Vector2(view.x - 200,0))
		mini_mapa.texture = texturaDoMinimapaLowRes
		
		playerMini.scale = Vector2(0.15,0.15)
		EscalaDeMiniMap = 1
		EscalaDoMiniPlayer = 32
		panel_container_do_minimap.size = Vector2(200,200)

const offset:Vector2 = Vector2i(85,76)
var mandagermapa:ManagerDeMapa

func atualizar_minimap() -> void:
	var backgroundlayer:TileMapLayer = mandagermapa.background_layer
	
	HighResMapImg = Image.create_empty(
		mandagermapa.width*2,
		mandagermapa.height*2,
		false,
		Image.FORMAT_RGBA8
	)
	LowResMapImg = Image.create_empty(
		mandagermapa.width,
		mandagermapa.height,
		false,
		Image.FORMAT_RGBA8
	)
	
	for x in range(mandagermapa.width*2):
		for y in range(mandagermapa.height*2):
			var posVec2:Vector2 = backgroundlayer.get_cell_atlas_coords(
				Vector2i(
					int(x/2.0),
					int(y/2.0),
					)
				)
			LowResMapImg.set_pixel(
				int(x/2.0),
				int(y/2.0),
				mandagermapa.corDosBlocos.get(posVec2),
			)
			HighResMapImg.set_pixel(
				x,
				y,
				mandagermapa.corDosBlocos.get(posVec2),
			)
	criar_pixels_de_times()

func criar_pixels_de_times() -> void:
	#print("Oi?")
	var HighResImgWithTeamData:Image = Image.create_from_data(
		mandagermapa.width*2,
		mandagermapa.height*2,
		false,
		Image.FORMAT_RGBA8,
		HighResMapImg.get_data()
	)
	var LowResImgWithTeamData:Image = Image.create_from_data(
		mandagermapa.width,
		mandagermapa.height,
		false,
		Image.FORMAT_RGBA8,
		LowResMapImg.get_data()
	)

	for poze:Vector2 in ManagerEstruturas.EspaçoJaOcupado.keys():
		#print(ManagerEstruturas.pegar_estrutura(poze))
		#print(ManagerEstruturas.pegar_estrutura(poze).time)
		#print(ManagerEstruturas.pegar_estrutura(poze).time.get("CorDoTime"))
		var x:int = int((poze.x + offset.x) * 2);
		var y:int = int((poze.y + offset.y) * 2);
		LowResImgWithTeamData.set_pixel(
			int(x/2.0),
			int(y/2.0),
			ManagerEstruturas.pegar_estrutura(poze).time.get("CorDoTime"),
		)
		for j in range(2):
			for i in range(2):
				HighResImgWithTeamData.set_pixel(
					x+i,
					y+j,
					ManagerEstruturas.pegar_estrutura(poze).time.get("CorDoTime"),
				)
				
	print("YABADABADO")

	texturaDoMinimapaHighRes = ImageTexture.create_from_image(HighResImgWithTeamData)
	texturaDoMinimapaLowRes =  ImageTexture.create_from_image(LowResImgWithTeamData)
	
	mini_mapa.texture = texturaDoMinimapaLowRes
