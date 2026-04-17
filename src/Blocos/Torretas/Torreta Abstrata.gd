extends Bloco

class_name AbstractTurret

@export var Corpo:Node2D
@export var bala:Sprite2D
@export var areaDeDetecção:Area2D

var podeAtirar:bool = false
var cooldown:float

enum {
	RajadaUnica = 1,
	RajadaDupla = 2,
	RajadaTripla = 3
}
var GrausDaRajada:Array[Array] = [
	[0],
	[-25,25],
	[-25,0,25]
]

var GrauDoTiro:Array
var TipoDeRajada:int 
var quantidadeDeBalasAtiradas:int
var inimigoDetectado:bool = false
var cooldownEntreBalas:float
var cooldownEntreRajadas:float
var cooldownEntreTiros:float
var Direção:Vector2
var raio:int



func bloco_criado() -> void:
	areaDeDetecção.connect("body_entered",detectar_inimigo)
	print("1", areaDeDetecção.is_connected("body_entered",detectar_inimigo))
	areaDeDetecção.connect("body_exited",inimigo_saiu)
	print("2", areaDeDetecção.is_connected("body_exited",inimigo_saiu))
	print("Nasci")
	super()


func cuidar_da_detectação() -> void:
	if areaDeDetecção.get_overlapping_bodies().is_empty():
		inimigoDetectado = false
		return
	for body:Player in areaDeDetecção.get_overlapping_bodies():
		inimigoDetectado = body.time != time
			

func detectar_inimigo(_body:Node2D) -> void:
	if _body.time == time: 
		inimigoDetectado = false   
		return
	print("Inimigo entrou")
	inimigoDetectado = true

func inimigo_saiu(_body:Node2D) -> void:
	if _body.time == time:  
		inimigoDetectado = false            
		return
	print("Inimigo saiu")
	inimigoDetectado = false


func atirar(offset:float) -> void:
	var balanova:Bala = Bala.CenaDaBala.instantiate()
	#region Criação Da Bala
	balanova.criar_atributos(2,150,2.2)
	
	balanova.criar_graficos(time.get("CorDoTime"),Bala.SpriteDeBalas.get(0),Vector2(0.5,0.5))
	
	balanova.criar_direção_e_posição(
			(calculo_da_posição_futura(
			GeneralInformation.playerAtual.global_position) -
			global_position).rotated(offset),
			global_position
			)
			
	balanova.settar_dono(self)
	
	if GeneralInformation.debug:
		var linha:Line2D = Utils.criar_linha(
			global_position,
			calculo_da_posição_futura(GeneralInformation.playerAtual.global_position).rotated(offset),)
		balanova.criar_linha(linha)
		
	balanova.settar_colisões(
		[Utils.CamadaDosTirosInimigos],
		[Utils.CamadaDoPlayer,Utils.CamadaDosBlocosAmigos]
		)
#endregion
	balanova.terminar_criação()
	balanova.visible = true
	
	
func calculo_da_posição_futura(AlvoOriginal:Vector2) -> Vector2:
	var alvoFinal:Vector2
	alvoFinal = (AlvoOriginal + (GeneralInformation.playerAtual.velocity * 0.4)
	 * (position.distance_to(AlvoOriginal)/450)) * 1.2
	#print("Distancia para:", position.distance_to(AlvoOriginal))
	return alvoFinal

func logica_do_tiro() -> void:
	for i in range(quantidadeDeBalasAtiradas):
		for j in range(TipoDeRajada):
			atirar(GrauDoTiro.get(j))
			await get_tree().create_timer(cooldownEntreBalas).timeout
		await get_tree().create_timer(cooldownEntreRajadas).timeout



func _physics_process(delta: float) -> void:
	
	if ghost:
		return
	cooldown += delta
	cuidar_da_detectação()
	if inimigoDetectado:
		Corpo.look_at(GeneralInformation.playerAtual.position)
		Corpo.rotation += deg_to_rad(90)
		bala.look_at(GeneralInformation.playerAtual.position)
		bala.rotation += deg_to_rad(90)
		if cooldown >= cooldownEntreTiros:
			cooldown = 0
			logica_do_tiro()
