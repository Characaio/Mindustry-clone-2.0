extends CanvasLayer

class_name Hud

@onready var menu_do_nucleo: MenuDoNucleo = %"Menu Do Nucleo"
@onready var icone_do_time: Sprite2D = $"Menu Do Time Control/MenuDeTime/Icone Do Time"

@onready var coisa_do_time: Label = $"Menu Do Time Control/MenuDeTime/CoisaDeTime"
@onready var menu_do_time: PanelContainer = %MenuDeTime
@onready var menu_do_time_control: Control = %"Menu Do Time Control"

@onready var menu_de_seleção_control: Control = %"Menu De Seleção Control"
@onready var menu_de_seleção: PanelContainer = %MenuDeSeleção

@onready var mini_mapa: TextureRect = %MiniMapa
@onready var panel_container_do_minimap: MinimapaContainer = $"Panel Container Do Minimap"

var texturadomapa:ImageTexture

func _ready() -> void:
	GeneralInformation.settar_hud(self)
	TeamHandler.connect("time_mudou",atualizar_time)
	atualizar_time(TeamHandler.TimeAtual)
	panel_container_do_minimap.atualizar_minimap()
	for child in get_children():
		if child is Control and not child is FoldableContainer:
			child.connect("gui_input",acabar_com_input)


func toogle_minimapa() -> void:
	panel_container_do_minimap.toogle_minimapa()
	
func atualizar_armazenamento(armazen:int) -> void:
	menu_do_nucleo.atualizar_armazenamento(armazen)

func atualizar_time(_Time:Dictionary) -> void:
	coisa_do_time.text = _Time.get("Nome")
	icone_do_time.texture = _Time.get("Icone")
	icone_do_time.modulate = _Time.get("CorDoTime")
	menu_do_nucleo.self_modulate = _Time.get("CorDoTime")
	
	GeneralInformation.atualizar_armazem()

func _on_button_pressed() -> void:
	print("CABO")
	TeamHandler.mudar_de_time()
	atualizar_time(TeamHandler.TimeAtual)

func acabar_com_input(_event:InputEvent) -> void:
	get_viewport().set_input_as_handled()

var menuDoTimeToggle:bool = false
var menuDesSeleçãoToggle:bool = false

func _on_toggle_menu_do_time_toggled(toggled_on: bool) -> void:
	var direção:int = 1 if toggled_on else -1
	fazer_o_toggle(menu_do_time_control,menu_do_time,direção)

func _on_toggle_menu_de_seleção_toggled(toggled_on: bool) -> void:
	var direção:int = -1 if toggled_on else 1
	fazer_o_toggle(menu_de_seleção_control,menu_de_seleção,direção)

func fazer_o_toggle(NodeControl:Control, NodeParaTogglear:Control, direção:int) -> void:
	NodeControl.create_tween().tween_property(
		NodeControl,"position",
		NodeControl.position-Vector2(NodeParaTogglear.size.x*direção,0),0.6
	)
