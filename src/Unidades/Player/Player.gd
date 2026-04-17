extends AbstractUnit

class_name Player

const SPEED:int = 800
var fricção:float = 0

@export var SpriteCelula:Sprite2D
@export var ArmaDireita:Sprite2D
@export var ArmaEsquerda:Sprite2D
@onready var camera_2d: Camera2D = $Camera2D

var ZoomDaCamera:Vector2
var DirDaRotação:Vector2
var PosOgArmaEsquerda:Vector2
var PosOgArmaDireta:Vector2
var limiteMaior:Vector2 = Vector2(1.8,1.8)
var limiteMenor:Vector2 = Vector2(0.4,0.4)
var VidaMaxima:int = 20
var VidaAtual:float
var target:float
var time:Dictionary

func _ready() -> void:
	print("Layer ",get_collision_layer_value(1))
	PosOgArmaDireta = ArmaDireita.position
	PosOgArmaEsquerda = ArmaEsquerda.position
	ZoomDaCamera = camera_2d.zoom
	GeneralInformation.settar_player(self)
	VidaAtual = VidaMaxima
	time = TeamHandler.TimeAtual.duplicate(true)
	atualizar_coisas_do_time()
	
func cuidar_do_zoom(event:InputEvent) -> void:
	if (event is InputEventMouseButton and event.is_pressed() and ManagerEstruturas.estruturaSelecionada == null):
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and ZoomDaCamera < limiteMaior:
			ZoomDaCamera += Vector2(0.1,0.1)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and ZoomDaCamera > limiteMenor:
			ZoomDaCamera -= Vector2(0.1,0.1)
		camera_2d.create_tween().tween_property(camera_2d,"zoom",ZoomDaCamera,0.5).set_ease(Tween.EASE_IN_OUT)

func atualizar_coisas_do_time() -> void:
	SpriteCelula.modulate = time.get("CorDoTime")
	SpriteCelula.set_instance_shader_parameter("CorHighlight",
	time.get("CorBase"))
	SpriteCelula.set_instance_shader_parameter("CorBase",
	time.get("CorSombra"))

func _unhandled_input(event: InputEvent) -> void:
	cuidar_do_zoom(event)
	if event.is_action_pressed("Mudar De Mapa"):
		GeneralInformation.NodeManagerDeMapa.height_map.texture.noise.seed = randi()
		GeneralInformation.NodeManagerDeMapa.heat_map_2.texture.noise.seed = randi()
		GeneralInformation.NodeManagerDeMapa.gerar_mapa()
	
	if event.is_action_pressed("Mudar Time"):
		TeamHandler.mudar_de_time()
	elif event.is_action_pressed("abrir mapa"):
		GeneralInformation.hud.toogle_minimapa()

	
func cuidar_da_direção_do_olhar() -> void:
	var current:float = rotation
	var diff:float = wrapf(target - current, -PI, PI)
	var final:float = current + diff
	create_tween().tween_property(self, "rotation", final, 0.25)

var tempoSemTomarDano:float
var tempoDanoMaximo:float = 1.5

func recuperar_vida() -> void:
	var VidaParaRecuperar:float = VidaMaxima/10.0
	VidaAtual += VidaParaRecuperar
	if VidaAtual > VidaMaxima:
		VidaAtual = VidaMaxima
	tempoSemTomarDano = 0

func tomar_dano(DanoTomado:int) -> void:
	tempoSemTomarDano = 0
	print("Tomei uma cacetada de:", DanoTomado)
	VidaAtual -= DanoTomado
	if VidaAtual <= 0:
		print("EU MORRI POHA")
		modulate = Color.CHARTREUSE

func _physics_process(delta: float) -> void:
	
	GeneralInformation.hud.panel_container_do_minimap.atualizar_mini_player(self)
	
	tempoSemTomarDano += delta
	if tempoSemTomarDano >= tempoDanoMaximo:
		recuperar_vida()
	var Direção:Vector2 = Input.get_vector("esquerda","direita","cima","baixo")
	if Direção != Vector2.ZERO:
		DirDaRotação = DirDaRotação.lerp(Direção,0.1)
		fricção = lerp(fricção,1.0,0.09)
	else:
		fricção = lerp(fricção,0.0,0.06)
		
	target = DirDaRotação.angle()
	if not get_viewport().is_input_handled():
		if Input.is_action_pressed("m1"):
			var VecTarget:Vector2 = (get_global_mouse_position()-global_position)
			target = VecTarget.angle()
			if ManagerEstruturas.estruturaSelecionada == null:
				if pode_atirar():
					atirar()
				tiroCooldown += delta
	cuidar_da_direção_do_olhar()
	velocity = DirDaRotação * SPEED * fricção
	if Input.is_action_just_pressed("MiddleClcik") or (Input.is_action_just_pressed("m2") and ManagerEstruturas.estruturaSelecionada != null):
		ManagerEstruturas.ItemTrocado = true
		ManagerEstruturas.estruturaSelecionada = null
	move_and_slide()

var canhãoatual:bool = false
var tiroCooldown:float = 1

func pode_atirar() -> bool:
	return tiroCooldown >= 0.2
	
@onready var bullet: Sprite2D = $Bullet



func atirar() -> void:
	tiroCooldown = 0
	var ArmaAtual:Sprite2D
	var posOgAtual:Vector2
	if canhãoatual:
		#print("Canhão direito esta atirando agora")
		ArmaAtual = ArmaDireita
		posOgAtual = PosOgArmaDireta
	else:
		#print("Canhão esquerdo esta atirando agora")
		ArmaAtual = ArmaEsquerda
		posOgAtual = PosOgArmaEsquerda
	
	var balanova:Bala = Bala.CenaDaBala.instantiate()
	
	#region criação da bala
	balanova.criar_atributos(5,200,1.3)
	
	balanova.criar_graficos(
		time.get("CorDoTime"),Bala.SpriteDeBalas.get(0),
		Vector2(0.45,0.45))
	
	balanova.criar_direção_e_posição(
		(global_position-get_global_mouse_position())*-1,
		ArmaAtual.global_position)
	
	balanova.settar_dono(self)
	
	balanova.settar_colisões(
		[Utils.CamadaDosTirosAmigos],
		[Utils.CamadaDosInimigos,Utils.CamadaDosBlocosInimigos]
	)
	
	if GeneralInformation.debug:
		var line:Line2D = Utils.criar_linha(
			ArmaAtual.global_position,get_global_mouse_position()
		)
		balanova.criar_linha(line)
#endregion
	balanova.terminar_criação()
	
	#region Criação Do Tween Da Arma
	ArmaAtual.create_tween().tween_property(
	ArmaAtual,
	"position",
	Vector2(ArmaAtual.position.x,ArmaAtual.position.y*4),
	0.2).finished.connect(
		func ():
		ArmaAtual.create_tween().tween_property(
		ArmaAtual,
		"position",
		posOgAtual,
		0.2)
		)
	canhãoatual = !canhãoatual
	#print("eu to atirando, fonte confia")
#endregion


#func _on_area_2d_area_entered(area: Area2D) -> void:
	#print("entrei")
#
#
#func _on_area_2d_area_exited(area: Area2D) -> void:
	#print("sai")
