extends Area2D

class_name Bala

static var CenaDaBala:PackedScene = preload("uid://48d6h138u3sd")
static var SpriteDeBalas:Dictionary[int,Resource] = {
	0:preload("res://Assets Mindustry/useful shit/Turret/duo/bullet.png")
}
var CorDeBala:Color
var DanoDaBala:int
var VelocidadeDaBala:float
var SpriteDaBala:Sprite2D
var TempoDeVidaDaBala:float
var TempoDeVidaAtual:float
var Direção:Vector2
var line:Line2D
var TimeDoDono:Dictionary
var Dono:Node2D

func _physics_process(delta: float) -> void:
	if TempoDeVidaAtual >= TempoDeVidaDaBala:
		if line:
			line.queue_free()
		queue_free()
		return
	position += Direção * VelocidadeDaBala * delta
	TempoDeVidaAtual += delta

func criar_atributos(_Dano:int, _Velocidade:int,_TempoDeVida:float) -> void:
	DanoDaBala = _Dano
	VelocidadeDaBala = _Velocidade
	TempoDeVidaDaBala = _TempoDeVida
	TempoDeVidaAtual = 0

func criar_graficos(_Cor:Color, _Textura:Texture2D, _Escala:Vector2) -> void:
	var Sprite:Sprite2D = Sprite2D.new()
	Sprite.modulate = _Cor
	Sprite.texture = _Textura
	scale = _Escala
	add_child(Sprite)

func criar_direção_e_posição(_Direção:Vector2, _PosGlobal:Vector2) -> void:
	Direção = to_local(_Direção.normalized())
	global_position = _PosGlobal
	

func settar_dono(_Dono:Node2D) -> void:
	if _Dono is Player:
		Dono = _Dono as Player
	else:
		Dono = _Dono as Bloco
	TimeDoDono = Dono.time.duplicate(true)

func settar_colisões(Layers:Array[int],Masks:Array[int]) -> void:
	for Layer:int in Layers:
		set_collision_layer_value(Layer,true)
	for Mask:int in Masks:
		set_collision_mask_value(Mask,true)

func criar_linha(linha:Line2D) -> void:
	line = linha
	GeneralInformation.NodeDoManagerDeProjeteis.add_child(line)

func terminar_criação() -> void:
	rotation = (Dono.position.angle_to_point(position+Direção)) + deg_to_rad(90)
	GeneralInformation.NodeDoManagerDeProjeteis.add_child(self)

func _on_body_entered(body: Node2D) -> void:
	var player:Player = body as Player
	if TimeDoDono == player.time:
		return
	if player.VidaAtual <= 0:
		return
	player.tomar_dano(DanoDaBala)
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	var bloqui:Bloco = area.get_parent() as Bloco
	if TimeDoDono == bloqui.time:
		return
	if bloqui.ghost:
		return
	bloqui.tomar_dano(DanoDaBala)
	if line:
		line.queue_free()
	queue_free()
	print("Caralhas, entrei em uma area")
