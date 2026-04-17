extends Node2D

class_name BlockBuild

var progresso:float
var CorDoTime:Color
var sprite_2d: Sprite2D
var EstruturaParaColocar:Bloco
signal acabou_anim(estruturaparacolocar)

func criar(Estrutura:Bloco) -> void:
	EstruturaParaColocar = Estrutura.duplicate()
	var grid:Dictionary = Estrutura.GridOcupada.duplicate(true)
	print(grid)
	ManagerEstruturas.EspaçoJaOcupado.merge(
		grid
	)

	sprite_2d = get_children().get(0) as Sprite2D
	CorDoTime = TeamHandler.TimeAtual.get("CorDoTime")
	sprite_2d.texture = Estrutura.PreviewDoBloco.texture
	position = Estrutura.position
	if Estrutura is AbstractCore:
		position += Vector2(16,16)
	rotation = Estrutura.rotation
	sprite_2d.flip_h = Estrutura.PreviewDoBloco.flip_h
	sprite_2d.flip_v = Estrutura.PreviewDoBloco.flip_v
	progresso = 1

func _physics_process(delta: float) -> void:
	sprite_2d.set_instance_shader_parameter("progresso",progresso)
	sprite_2d.set_instance_shader_parameter("CorDoTime",Vector4(
		CorDoTime.r,
		CorDoTime.g,
		CorDoTime.b,
		progresso
		))
	progresso -= delta
	if progresso <= 0.0:
		print("AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")
		emit_signal("acabou_anim",EstruturaParaColocar)
		queue_free()
