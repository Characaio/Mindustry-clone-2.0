extends AbstractDrill

class_name MechanicalDrill
@onready var label: Label = $Label
@export var FODASTICO:int

func _init() -> void:
	super()
	tamanho = Tamanhos.get("2x2")
	rotacionavel = false
	VidaMaxima = 25

func pegar_nome_dos_itens() -> String:
	var itens:Array
	
	for item in armazenamento:
		itens.append(item.TipoDeItem)
	
	return str(itens)
	

func _process(_delta: float) -> void:
	label.text = pegar_nome_dos_itens()
	
