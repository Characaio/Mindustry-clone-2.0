extends Bloco

class_name AbstractCore

var armazemDoTime:Dictionary[String,int]

var armazenamentoDoNucleo:int
@export var HighlightDoTime:Sprite2D

func bloco_criado() -> void:
	super()
	print("aaaaaaaa ", armazenamentoDoNucleo)
	GeneralInformation.adicionar_nucleo(self)

func quebrar_bloco() -> void:
	GeneralInformation.CoresDoPlayer.remove_at(
		GeneralInformation.CoresDoPlayer.find(self))
	GeneralInformation.atualizar_armazem()
	super()

func pode_receber_item(_Item:Item) -> bool:
	return true
	
func receber_item(_Item:Item) -> void:
	print("Eu recebi uma caceta de ", _Item.TipoDeItem)
	armazemDoTime.set(_Item.TipoDeItem, armazemDoTime.get(_Item.TipoDeItem)+1)
	GeneralInformation.hud.menu_do_nucleo.menu_dos_materiais.atualizar()
	
func atualizar_cores_relacionadas_a_times(_Team:Dictionary) -> void:
	HighlightDoTime.set_instance_shader_parameter("CorHighlight",
	GeneralInformation.playerAtual.time.get("CorHighlight"))
	
	HighlightDoTime.set_instance_shader_parameter("CorBase",
	GeneralInformation.playerAtual.time.get("CorBase"))
	
	HighlightDoTime.set_instance_shader_parameter("CorSombra",
	GeneralInformation.playerAtual.time.get("CorSombra"))
	
	#HighlightDoTime.modulate = _Team.get("Cor")
