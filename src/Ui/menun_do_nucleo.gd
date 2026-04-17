extends FoldableContainer

class_name MenuDoNucleo

var childs:Array[Node]
var brilho:bool = false
var brilhonumero:float = 1
var indo:bool = true
var tween:Tween
var TamanhoFechado:Vector2
var TamanhoAberto:Vector2

var tamanhos:Array[Vector2] = [Vector2(400,0),Vector2(400,200)]
@onready var yahul: Polygon2D = %Fade
@onready var menu_dos_materiais: MenuDosMateriais = %"Menu Dos Materiais"




func _ready() -> void:
	childs = get_children()
	yahul.visible = false
	tirar_filhos()
	folded = true
	size = Vector2(400,0)
	
func tirar_filhos() -> void:
	for child in childs:
		if child is Control:
			remove_child(child)

func colocar_filhos() -> void:
	if get_children().size() <= 1:
		for child in childs:
			if child is Control:
				add_child(child)
	
	

func atualizar_armazenamento(armazen:int) -> void:
	print("Armazen, ", armazen)
	pass

func _physics_process(delta: float) -> void:
	if brilho:
		yahul.visible = true
		if indo:
			brilhonumero -= delta*2.3
			if brilhonumero <= 0:
				indo = false	
		else:
			colocar_filhos()
			brilhonumero += delta*1.2
			if brilhonumero >= 1:
				indo = true
				brilho = false
				yahul.visible = false
				
		var cor:Color = TeamHandler.TimeAtual.get("CorDoTime")
		yahul.set_instance_shader_parameter("cor",
			Vector4(cor.r,cor.g,cor.b,1.0)*0.8
			)
		yahul.set_instance_shader_parameter("progresso", brilhonumero)


func _on_folding_changed(_is_folded: bool) -> void:
	if tween:
		tween.kill()
	folded = false
	tween = create_tween()
	
	if _is_folded:
		TamanhoFechado = tamanhos.get(0)
		TamanhoAberto = tamanhos.get(1)
	else:
		TamanhoAberto = tamanhos.get(0)
		TamanhoFechado = tamanhos.get(1)
	
	if get_children().size() > 1:
		for child in childs:
			if child is Control:
				remove_child(child)
	print("a")
	tween.tween_property(
			self,"size",TamanhoFechado,0.6)\
			.set_ease(Tween.EASE_IN_OUT)\
			.from_current().finished.connect(func ():
				folded = _is_folded
				brilho = not _is_folded)
